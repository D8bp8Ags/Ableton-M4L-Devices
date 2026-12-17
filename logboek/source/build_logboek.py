"""Builds LOGBOEK.amxd (Max for Live audio effect) from code.

Usage (from this folder):  python3 build_logboek.py ../device/LOGBOEK.amxd
Also writes LOGBOEK.maxpat (the same patcher as plain JSON) next to this script, for reading and diffing.
"""
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
VERSION = "v1.6.0"
APPV = {"major": 8, "minor": 6, "revision": 5, "architecture": "x64", "modernui": 1}

# colours: only Live's own colours, the same set NACHTBUS uses; live.* objects get no colours (they follow the Live theme)
ORANGE = [0.953, 0.694, 0.4, 1.0]
DIM = [0.557, 0.557, 0.557, 1.0]
TXT = [0.88, 0.88, 0.88, 1.0]
FIELD = [0.094, 0.094, 0.094, 1.0]
FRAME = [0.27, 0.27, 0.27, 1.0]

boxes, lines, paramdict = [], [], {}
_id = [0]
_pp = [0]


def nid():
    _id[0] += 1
    return "obj-%d" % _id[0]


def prect(w=120, h=22):
    i = _pp[0]
    _pp[0] += 1
    return [20 + (i % 8) * 170, 20 + (i // 8) * 40, w, h]


def add(box):
    box.setdefault("id", nid())
    boxes.append({"box": box})
    return box["id"]


def obj(text, ni, no, otypes=None, **kw):
    b = {"maxclass": "newobj", "text": text, "numinlets": ni, "numoutlets": no,
         "outlettype": otypes if otypes is not None else [""] * no, "patching_rect": prect()}
    b.update(kw)
    return add(b)


def msg(text):
    return add({"maxclass": "message", "text": text, "numinlets": 2, "numoutlets": 1,
                "outlettype": [""], "patching_rect": prect(80)})


def connect(a, ao, b, bi):
    lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})


def comment(text, rect, var=None, size=9.5, bold=True, color=None):
    b = {"maxclass": "comment", "text": text, "numinlets": 1, "numoutlets": 0,
         "patching_rect": prect(100, 18), "presentation": 1, "presentation_rect": rect,
         "fontsize": size, "fontface": 1 if bold else 0}
    if color:
        b["textcolor"] = color
    if var:
        b["varname"] = var
    return add(b)


def panel(rect, var):
    return add({"maxclass": "panel", "numinlets": 1, "numoutlets": 0, "patching_rect": prect(100, 60),
                "presentation": 1, "presentation_rect": rect, "background": 1, "varname": var,
                "bgcolor": [0.15, 0.15, 0.15, 1.0], "border": 1, "rounded": 6, "bordercolor": FRAME})


def button(label, rect, var, mode=0, texton=None, info=None):
    """live.text for an action. It is a Live parameter set to Hidden (not stored, not automatable): a live.text
    without a parameter never shows its 'on' look in Live, so the button would not light up.
    info = text shown in Live's Info View when the mouse is over it."""
    b = {"maxclass": "live.text", "mode": mode, "text": label, "texton": texton or label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
         "presentation": 1, "presentation_rect": rect, "varname": var, "parameter_enable": 1,
         "saved_attribute_attributes": {"valueof": {
             "parameter_longname": "Btn " + label.title(), "parameter_shortname": label, "parameter_type": 2,
             "parameter_enum": ["off", "on"], "parameter_mmax": 1.0, "parameter_invisible": 2,
             "parameter_initial_enable": 1, "parameter_initial": [0.0]}}}
    if info:
        b["annotation"] = info
        b["annotation_name"] = label
    i = add(b)
    paramdict[i] = ["Btn " + label.title(), label, 0]
    if mode == 0:
        b["mode"] = 1
        flash_back(i)
    return i


def flash_back(btn):
    """Action buttons are toggles that switch themselves off again after 250 ms, so a click lights the
    button up long enough to see. (A plain live.text button is only lit while the mouse is held down.)"""
    s = obj("sel 1", 2, 2, ["bang", ""])
    d = obj("delay 250", 2, 1, ["bang"])
    m = msg("set 0")
    connect(btn, 0, s, 0)
    connect(s, 0, d, 0)
    connect(d, 0, m, 0)
    connect(m, 0, btn, 0)


def switch(label, rect, var, longname, initial, info):
    """on/off live.text that is a Live parameter (saved with the Set)"""
    b = {"maxclass": "live.text", "mode": 1, "text": label, "texton": label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
         "presentation": 1, "presentation_rect": rect, "varname": var, "parameter_enable": 1,
         "annotation": info, "annotation_name": longname, "fontsize": 8.0,
         "saved_attribute_attributes": {"valueof": {
             "parameter_longname": longname, "parameter_shortname": label, "parameter_type": 2,
             "parameter_enum": ["off", "on"], "parameter_mmax": 1.0,
             "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}}
    i = add(b)
    paramdict[i] = [longname, label, 0]
    return i


def on_press(btn, target, message):
    s = obj("sel 0", 2, 2, ["bang", ""])
    m = msg(message)
    connect(btn, 0, s, 0)
    connect(s, 1, m, 0)
    connect(m, 0, target, 0)
    return s


def textfield(rect, var, lines_):
    """textedit: Return sends the text (one symbol). lb_core.js puts stored text back with 'set'."""
    return add({"maxclass": "textedit", "numinlets": 1, "numoutlets": 4, "outlettype": ["", "int", "", ""],
                "patching_rect": prect(rect[2], rect[3]), "presentation": 1, "presentation_rect": rect,
                "varname": var, "parameter_enable": 0, "keymode": 0, "lines": lines_, "wordwrap": 1,
                "outputmode": 1, "nosymquotes": 1, "tabmode": 0, "fontname": "Arial", "fontsize": 10.0,
                "bgcolor": FIELD, "textcolor": TXT, "bordercolor": FRAME, "border": 1.0, "rounded": 3.0})


def view(role, rect):
    return add({"maxclass": "jsui", "filename": "lb_view.js", "jsarguments": [role], "numinlets": 1,
                "numoutlets": 1, "outlettype": [""], "parameter_enable": 0, "patching_rect": prect(rect[2], rect[3]),
                "presentation": 1, "presentation_rect": rect, "varname": "view_" + role})


# ------------------------------------------------------------------ audio passes straight through
pin = obj("plugin~ 1 2", 2, 2, ["signal", "signal"])
pout = obj("plugout~ 1 2", 2, 0, [])
connect(pin, 0, pout, 0)
connect(pin, 1, pout, 1)

# ------------------------------------------------------------------ core
core = obj("js lb_core.js", 4, 13)

thisdev = obj("live.thisdevice", 1, 3, ["bang", "int", "int"])
tdev = obj("t b b b", 1, 3, ["bang", "bang", "bang"])
connect(thisdev, 0, tdev, 0)
mready = msg("ready_in")
connect(tdev, 0, mready, 0)
connect(mready, 0, core, 0)
metro = obj("metro 250", 2, 1, ["bang"])
mone = msg("1")
connect(tdev, 2, mone, 0)
connect(mone, 0, metro, 0)
mtick = msg("tick")
connect(metro, 0, mtick, 0)
connect(mtick, 0, core, 0)

# The whole log book is one hidden Live parameter. A pattr is a newobj, so its Parameter Mode lives in
# saved_object_attributes; Live then stores the value in the Set and gives it back when the Set opens.
pat = obj("pattr lb_data", 1, 3, ["", "", ""], varname="lb_data",
          saved_object_attributes={"parameter_enable": 1, "type": "symbol"},
          saved_attribute_attributes={"valueof": {"parameter_longname": "Logbook Data", "parameter_shortname": "Logbook",
                                                  "parameter_type": 3, "parameter_invisible": 1,
                                                  "parameter_initial_enable": 0}})
paramdict[pat] = ["Logbook Data", "Logbook", 0]
connect(core, 3, pat, 0)
connect(pat, 0, core, 0)

# ------------------------------------------------------------------ title column
comment("LOGBOEK", [4.0, 1.0, 70.0, 15.0], size=11.0, color=ORANGE)
comment(VERSION, [4.0, 16.0, 64.0, 10.0], size=8.0, bold=False, color=DIM)
# track status (saved with the Set, also in the text file)
comment("STATUS", [4.0, 31.0, 64.0, 12.0], var="status_head", size=8.5, color=DIM)
STATUSES = ["Idea", "Arrange", "Mix", "Done"]
statmenu = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
                "parameter_enable": 1, "patching_rect": prect(64, 15), "presentation": 1,
                "presentation_rect": [4.0, 44.0, 64.0, 15.0], "varname": "track_status",
                "annotation": "Where this track is: Idea, Arrange, Mix or Done. Changes go into the log and the text file.",
                "annotation_name": "Track Status",
                "saved_attribute_attributes": {"valueof": {
                    "parameter_longname": "Track Status", "parameter_shortname": "Status",
                    "parameter_type": 2, "parameter_enum": STATUSES, "parameter_mmax": float(len(STATUSES) - 1),
                    "parameter_initial_enable": 1, "parameter_initial": [0.0]}}})
paramdict[statmenu] = ["Track Status", "Status", 0]
pstat = obj("prepend trackstatus", 1, 1)
connect(statmenu, 0, pstat, 0)
connect(pstat, 0, core, 0)
connect(tdev, 1, statmenu, 0)

# IDEA: a visible Live parameter, so it can be MIDI- or key-mapped
idea_b = add({"maxclass": "live.text", "mode": 1, "text": "IDEA", "texton": "IDEA",
              "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
              "presentation": 1, "presentation_rect": [4.0, 68.0, 64.0, 40.0], "varname": "btn_idea",
              "parameter_enable": 1, "fontsize": 11.0,
              "annotation": "Writes 'idea' in the log with the time and the bar, without typing. "
                            "Map it to a key or a controller button (MIDI Map mode) to use it while you play.",
              "annotation_name": "Idea",
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": "Idea", "parameter_shortname": "Idea", "parameter_type": 2,
                  "parameter_enum": ["off", "on"], "parameter_mmax": 1.0,
                  "parameter_initial_enable": 1, "parameter_initial": [0.0]}}})
paramdict[idea_b] = ["Idea", "Idea", 0]
flash_back(idea_b)
on_press(idea_b, core, "idea")
sum_b = button("SUMMARY", [4.0, 112.0, 64.0, 16.0], "btn_summary",
               info="Writes a summary of this session in the log: focus time, blocks, tasks done, markers, ideas. "
                    "The next time you open the Set, LOGBOEK also writes a summary of the session before.")
on_press(sum_b, core, "summary")

# ------------------------------------------------------------------ NOTE + LOG
panel([72.0, 1.0, 282.0, 165.0], "panel_note")
head = comment("NEXT TIME", [76.0, 3.0, 274.0, 14.0], var="note_head", size=9.0, color=DIM)
note = textfield([76.0, 18.0, 274.0, 44.0], "note_text", 0)
comment("Type, then press Enter (or SAVE).", [76.0, 64.0, 170.0, 13.0], var="note_hint", size=8.5, bold=False, color=DIM)
txt_b = button("TXT FILE", [246.0, 64.0, 52.0, 14.0], "btn_txt",
                info="Choose where LOGBOEK also saves the log book as a plain text file (for example next to your Set). It is updated after every change.")
save_b = button("SAVE", [302.0, 64.0, 48.0, 14.0], "btn_save",
                 info="Saves the note (the same as pressing Enter in the field).")
logv = view("log", [76.0, 81.0, 274.0, 82.0])
connect(note, 0, core, 1)
connect(core, 4, note, 0)
connect(core, 5, head, 0)
on_press(save_b, note, "bang")
# TXT FILE: choose where the readable copy goes; lb_core.js rewrites it after every change
on_press(txt_b, core, "txtfile")
sdlg = obj("savedialog TEXT", 1, 3, ["", "", "bang"])
connect(core, 9, sdlg, 0)
ptxt = obj("prepend txtpath", 1, 1)
connect(sdlg, 0, ptxt, 0)
connect(ptxt, 0, core, 0)
connect(core, 1, logv, 0)

# ------------------------------------------------------------------ FOCUS BLOCK
panel([358.0, 1.0, 150.0, 165.0], "panel_timer")
comment("FOCUS BLOCK", [362.0, 3.0, 140.0, 14.0], var="timer_head", size=9.0, color=DIM)
timerv = view("timer", [362.0, 18.0, 142.0, 86.0])
RESTS = ["No break reminder", "Break after 2 blocks", "Break after 3 blocks", "Break after 4 blocks"]
restmenu = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
                "parameter_enable": 1, "patching_rect": prect(80, 15), "presentation": 1,
                "presentation_rect": [362.0, 107.0, 142.0, 15.0], "varname": "rest_after",
                "annotation": "After this many focus blocks in a row, LOGBOEK suggests a real break (about 15 minutes). "
                              "A pause of 10 minutes or more starts a new row.",
                "annotation_name": "Break Reminder",
                "saved_attribute_attributes": {"valueof": {
                    "parameter_longname": "Break Reminder", "parameter_shortname": "Break",
                    "parameter_type": 2, "parameter_enum": RESTS, "parameter_mmax": float(len(RESTS) - 1),
                    "parameter_initial_enable": 1, "parameter_initial": [2.0]}}})
paramdict[restmenu] = ["Break Reminder", "Break", 0]
start_b = button("START", [362.0, 126.0, 69.0, 16.0], "btn_start", mode=1, texton="PAUSE",
                 info="Starts or pauses the focus block.")
reset_b = button("RESET", [435.0, 126.0, 69.0, 16.0], "btn_reset",
                 info="Stops the block and sets the time back to the full block length.")
BLOCKS = ["1 min", "10 min", "15 min", "20 min", "25 min", "30 min", "45 min", "60 min"]
blockmenu = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
                 "parameter_enable": 1, "patching_rect": prect(80, 15), "presentation": 1,
                 "presentation_rect": [362.0, 146.0, 96.0, 15.0], "varname": "block_len",
                 "saved_attribute_attributes": {"valueof": {
                     "parameter_longname": "Block Length", "parameter_shortname": "Block",
                     "parameter_type": 2, "parameter_enum": BLOCKS, "parameter_mmax": float(len(BLOCKS) - 1),
                     "parameter_initial_enable": 1, "parameter_initial": [3.0]}}})
paramdict[blockmenu] = ["Block Length", "Block", 0]
connect(core, 0, timerv, 0)
pstart = obj("prepend start", 1, 1)
connect(start_b, 0, pstart, 0)
connect(pstart, 0, core, 0)
on_press(reset_b, core, "reset")
connect(core, 8, start_b, 0)
pblock = obj("prepend blocklen", 1, 1)
connect(blockmenu, 0, pblock, 0)
connect(pblock, 0, core, 0)
connect(tdev, 1, blockmenu, 0)
prest = obj("prepend restafter", 1, 1)
connect(restmenu, 0, prest, 0)
connect(prest, 0, core, 0)
connect(tdev, 1, restmenu, 0)
connect(timerv, 0, core, 0)   # click on the display = stop the flashing

# BELL: a soft bell through this track when a block is done. Off by default, so nothing ever sounds
# in your mix unless you switch it on.
bell = switch("BELL", [462.0, 146.0, 42.0, 15.0], "timer_bell", "Timer Bell", 0,
              "When a focus block is done, play a soft bell through this track (three short chimes). Switching it on plays one chime to try. Off = silent.")
pbell = obj("prepend bell", 1, 1)
connect(bell, 0, pbell, 0)
connect(pbell, 0, core, 0)
connect(tdev, 1, bell, 0)
# lb_core.js sends 1 (one chime, when you switch BELL on) or 3 (three chimes, block done; only when BELL is on)
bsel = obj("sel 1 3", 3, 3, ["bang", "bang", ""])
connect(core, 10, bsel, 0)
chimes = obj("t b b b", 1, 3, ["bang", "bang", "bang"])
connect(bsel, 1, chimes, 0)
d1 = obj("delay 700", 2, 1, ["bang"])
d2 = obj("delay 1400", 2, 1, ["bang"])
connect(chimes, 1, d1, 0)
connect(chimes, 2, d2, 0)
# line~ takes target/time pairs in one list: rise to 0.12 in 4 ms, then fade to 0 in 1.6 s
strike = msg("0.12 4 0 1600")
connect(bsel, 0, strike, 0)
for src_ in (chimes, d1, d2):
    connect(src_, 0, strike, 0)
env = obj("line~", 2, 2, ["signal", "bang"])
connect(strike, 0, env, 0)
osc1 = obj("cycle~ 880", 2, 1, ["signal"])
osc2 = obj("cycle~ 1318.5", 2, 1, ["signal"])
half = obj("*~ 0.5", 2, 1, ["signal"])
connect(osc2, 0, half, 0)
mix_ = obj("+~", 2, 1, ["signal"])
connect(osc1, 0, mix_, 0)
connect(half, 0, mix_, 1)
amp = obj("*~", 2, 1, ["signal"])
connect(mix_, 0, amp, 0)
connect(env, 0, amp, 1)
connect(amp, 0, pout, 0)
connect(amp, 0, pout, 1)

# ------------------------------------------------------------------ MIXER SNAPSHOTS
panel([512.0, 1.0, 262.0, 165.0], "panel_snaps")
comment("MIXER SNAPSHOTS", [516.0, 3.0, 254.0, 14.0], var="snaps_head", size=9.0, color=DIM)
snapv = view("snaps", [516.0, 18.0, 254.0, 62.0])
# what STORE saves / RECALL puts back (one switch per part)
CATS = [  # key, label, long name, default, info text
    ("mix", "MIX", "Snap Mix", 1, "Volume, pan, sends and mute (track on/off) of every track, plus volume and pan of the Main track."),
    ("solo", "SOLO", "Snap Solo", 1, "Solo of every track."),
    ("dev", "DEV", "Snap Devices", 1, "Which devices are switched on or off on every track (not devices inside racks)."),
    ("knobs", "KNOBS", "Snap Knobs", 0, "Every control of the devices on every track. Can be a lot of data, so it is off by default."),
    ("tempo", "TEMPO", "Snap Tempo", 0, "The song tempo."),
    ("xfade", "XFADE", "Snap Crossfader", 0, "The crossfader and the A/B assignment of every track."),
    ("clips", "CLIPS", "Snap Clips", 0, "Which Session clip plays on every track, or that the track is stopped. RECALL launches them again (with Live's launch quantization). Group tracks are skipped."),
]
cw = (254.0 - (len(CATS) - 1) * 2.0) / len(CATS)
for k, (key, label, ln, d, info) in enumerate(CATS):
    sw = switch(label, [516.0 + k * (cw + 2.0), 84.0, cw, 15.0], "snap_" + key, ln, d,
                "STORE saves this part, RECALL puts it back. " + info)
    pc = obj("prepend cat " + key, 1, 1)
    connect(sw, 0, pc, 0)
    connect(pc, 0, core, 0)
    connect(tdev, 1, sw, 0)
name = textfield([516.0, 103.0, 254.0, 16.0], "snap_name", 1)
store_b = button("STORE", [516.0, 123.0, 61.0, 17.0], "btn_store",
                 info="Saves the parts that are switched on (MIX ... CLIPS) in the selected slot, with the name typed above.")
recall_b = button("RECALL", [580.0, 123.0, 61.0, 17.0], "btn_recall",
                  info="Puts the selected snapshot back: only the parts it holds that are switched on now.")
ab_b = button("A/B", [644.0, 123.0, 61.0, 17.0], "btn_ab",
              info="Switches between the last two snapshots you recalled, so you can hear two mixes one after the other.")
back_b = button("BACK", [708.0, 123.0, 62.0, 17.0], "btn_back",
                info="Undoes the last RECALL.")
stat = comment("", [516.0, 145.0, 254.0, 14.0], var="status", size=8.5, bold=False, color=DIM)
connect(snapv, 0, core, 0)
connect(core, 2, snapv, 0)
connect(name, 0, core, 2)
connect(core, 6, name, 0)
connect(core, 7, stat, 0)
# STORE: first ask the name field for its text (also when Enter was not pressed), then store
s_store = obj("sel 0", 2, 2, ["bang", ""])
t_store = obj("t b b", 1, 2, ["bang", "bang"])
m_nbang = msg("bang")
m_store = msg("storesnap")
connect(store_b, 0, s_store, 0)
connect(s_store, 1, t_store, 0)
connect(t_store, 1, m_nbang, 0)
connect(m_nbang, 0, name, 0)
connect(t_store, 0, m_store, 0)
connect(m_store, 0, core, 0)
on_press(recall_b, core, "recall")
on_press(back_b, core, "goback")
on_press(ab_b, core, "abswap")

# ------------------------------------------------------------------ TO DO + MARK
panel([778.0, 1.0, 230.0, 165.0], "panel_todo")
comment("TO DO", [782.0, 3.0, 222.0, 14.0], var="todo_head", size=9.0, color=DIM)
todov = view("tasks", [782.0, 18.0, 222.0, 104.0])
todo = textfield([782.0, 126.0, 222.0, 16.0], "todo_text", 1)
add_b = button("+ TASK", [782.0, 146.0, 70.0, 15.0], "btn_addtask",
               info="Adds the text above to the to-do list (the same as pressing Enter in the field).")
mark_b = button("MARK", [856.0, 146.0, 70.0, 15.0], "btn_mark",
                info="Puts a locator in the Arrangement at the play position, named with the text above, and writes it in the log.")
clr_b = button("CLEAR", [930.0, 146.0, 74.0, 15.0], "btn_cleardone",
               info="Removes the ticked (done) tasks from the list.")
connect(core, 11, todov, 0)
connect(todov, 0, core, 0)
connect(todo, 0, core, 3)
connect(core, 12, todo, 0)
# + TASK and MARK: tell lb_core.js what the text is for, then ask the field for its text
for btn_, what in ((add_b, "task"), (mark_b, "mark")):
    s_ = obj("sel 0", 2, 2, ["bang", ""])
    t_ = obj("t b b", 1, 2, ["bang", "bang"])
    mw = msg("want " + what)
    mb = msg("bang")
    connect(btn_, 0, s_, 0)
    connect(s_, 1, t_, 0)
    connect(t_, 1, mw, 0)
    connect(mw, 0, core, 0)
    connect(t_, 0, mb, 0)
    connect(mb, 0, todo, 0)
on_press(clr_b, core, "cleardone")

# ------------------------------------------------------------------ parameters + patcher
params = {}
for i, (ln, sn, _) in paramdict.items():
    params[i] = [ln, sn, 0]
params["parameterbanks"] = {"0": {"index": 0, "name": "", "parameters": ["-", "-", "-", "-", "-", "-", "-", "-"]}}
params["inherited_shortname"] = 1

WIDTH = 1012.0
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, WIDTH, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 500, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": WIDTH, "description": "LOGBOEK - session notes, focus timer and mixer snapshots",
    "digest": "", "tags": "", "style": "", "subpatcher_template": "", "assistshowspatchername": 0,
    "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [
        {"name": "lb_core.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "lb_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1633771873, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "device", "LOGBOEK.amxd")
    text = json.dumps(patcher, indent=1)
    data = text.encode("utf-8") + b"\n\x00"
    with open(out, "wb") as f:
        f.write(b"ampf" + struct.pack("<I", 4) + b"aaaa")     # aaaa = audio effect
        f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
        f.write(b"ptch" + struct.pack("<I", len(data)))
        f.write(data)
    with open(os.path.join(HERE, "LOGBOEK.maxpat"), "w") as f:
        f.write(text)
    print("LOGBOEK", VERSION, "boxes", len(boxes), "lines", len(lines), "params", len(paramdict))
