"""Builds ZIJSPOOR.amxd (Max for Live MIDI effect) from code.

Usage (from this folder):  python3 build_zijspoor.py ../device/ZIJSPOOR.amxd
Also writes ZIJSPOOR.maxpat (the same patcher as plain JSON) next to this script, for reading and diffing.
"""
import json
import re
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
    plain = re.sub(r"^\d+\. ", "", label)     # "2. GET CLIP" -> parameter name "Btn Get Clip"
    b = {"maxclass": "live.text", "mode": mode, "text": label, "texton": texton or label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
         "presentation": 1, "presentation_rect": rect, "varname": var, "parameter_enable": 1,
         "saved_attribute_attributes": {"valueof": {
             "parameter_longname": "Btn " + plain.title(), "parameter_shortname": plain, "parameter_type": 2,
             "parameter_enum": ["off", "on"], "parameter_mmax": 1.0, "parameter_invisible": 2,
             "parameter_initial_enable": 1, "parameter_initial": [0.0]}}}
    if info:
        b["annotation"] = info
        b["annotation_name"] = label
    i = add(b)
    paramdict[i] = ["Btn " + plain.title(), plain, 0]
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
    """on/off live.text that is a Live parameter, saved with the Set but not shown in Live's automation lists"""
    b = {"maxclass": "live.text", "mode": 1, "text": label, "texton": label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
         "presentation": 1, "presentation_rect": rect, "varname": var, "parameter_enable": 1,
         "annotation": info, "annotation_name": longname, "fontsize": 8.0,
         "saved_attribute_attributes": {"valueof": {
             "parameter_longname": longname, "parameter_shortname": label, "parameter_type": 2,
             "parameter_enum": ["off", "on"], "parameter_mmax": 1.0,
             "parameter_invisible": 1,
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


def view(role, rect):
    return add({"maxclass": "jsui", "filename": "zs_view.js", "jsarguments": [role], "numinlets": 1,
                "numoutlets": 1, "outlettype": [""], "parameter_enable": 0, "patching_rect": prect(rect[2], rect[3]),
                "presentation": 1, "presentation_rect": rect, "varname": "view_" + role})



# ------------------------------------------------------------------ MIDI passes straight through
mi = obj("midiin", 1, 1, ["int"])
mo = obj("midiout", 1, 0, [])
connect(mi, 0, mo, 0)

# ------------------------------------------------------------------ core
core = obj("js zs_core.js", 1, 5)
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

# The source clip (track, scene, name) is one hidden Live parameter, stored in the Set.
pat = obj("pattr zs_data", 1, 3, ["", "", ""], varname="zs_data",
          saved_object_attributes={"parameter_enable": 1, "type": "symbol"},
          saved_attribute_attributes={"valueof": {"parameter_longname": "Zijspoor Data", "parameter_shortname": "Data",
                                                  "parameter_type": 3, "parameter_invisible": 1,
                                                  "parameter_initial_enable": 0}})
paramdict[pat] = ["Zijspoor Data", "Data", 0]
pdata = obj("prepend data", 1, 1)
connect(core, 2, pat, 0)
connect(pat, 0, pdata, 0)
connect(pdata, 0, core, 0)

# ------------------------------------------------------------------ left column: source + settings
comment("ZIJSPOOR", [4.0, 1.0, 90.0, 15.0], size=11.0, color=ORANGE)
comment(VERSION, [4.0, 16.0, 60.0, 10.0], size=8.0, bold=False, color=DIM)
comment("1. CLICK A CLIP", [4.0, 30.0, 90.0, 12.0], var="src_head", size=8.5, color=DIM)
grab_b = button("2. GET CLIP", [4.0, 43.0, 90.0, 17.0], "btn_grab",
                info="Takes the MIDI clip you selected in Session view as the source. The source itself is never changed.")
on_press(grab_b, core, "grab")
srcname = comment("no clip yet", [4.0, 62.0, 90.0, 24.0], var="src_name", size=8.5, bold=False, color=TXT)
connect(core, 3, srcname, 0)

comment("STYLE", [4.0, 88.0, 90.0, 12.0], var="style_head", size=8.5, color=DIM)
STYLES = ["Free", "Dub techno", "House", "Techno", "Hip hop"]
stmenu = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
              "parameter_enable": 1, "patching_rect": prect(90, 15), "presentation": 1,
              "presentation_rect": [4.0, 101.0, 90.0, 15.0], "varname": "style_kind",
              "annotation": "A starting point for the STYLE SETTINGS on the right: choosing a style fills them in, "
                            "then you can change them yourself. Free: plain changes. "
                            "Dub techno: offbeat, short stabs or long notes, root and fifth. "
                            "House: offbeat, a little swing, short notes. Techno: straight, accents on the beat, very short notes. "
                            "Hip hop: lazy swing, longer notes, a played feel. Works with any MIDI clip.",
              "annotation_name": "Style",
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": "Style", "parameter_shortname": "Style",
                  "parameter_type": 2, "parameter_enum": STYLES, "parameter_mmax": float(len(STYLES) - 1),
                  "parameter_initial_enable": 1, "parameter_initial": [0.0]}}})
paramdict[stmenu] = ["Style", "Style", 0]
pst = obj("prepend stylekind", 1, 1)
connect(stmenu, 0, pst, 0)
connect(pst, 0, core, 0)
connect(tdev, 1, stmenu, 0)

dial = add({"maxclass": "live.dial", "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"],
            "parameter_enable": 1, "patching_rect": prect(44, 48), "presentation": 1,
            "presentation_rect": [4.0, 119.0, 44.0, 48.0], "varname": "amount",
            "annotation": "How many of the notes change in each variant. Low = a small change, high = a big one.",
            "annotation_name": "Amount",
            "saved_attribute_attributes": {"valueof": {
                "parameter_longname": "Amount", "parameter_shortname": "Amount", "parameter_type": 0,
                "parameter_mmin": 5.0, "parameter_mmax": 100.0, "parameter_unitstyle": 5,
                "parameter_initial_enable": 1, "parameter_initial": [25.0]}}})
paramdict[dial] = ["Amount", "Amount", 0]
pam = obj("prepend amt", 1, 1)
connect(dial, 0, pam, 0)
connect(pam, 0, core, 0)
connect(tdev, 1, dial, 0)
comment("of the notes", [50.0, 150.0, 46.0, 12.0], var="amount_hint", size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ the five cells
panel([98.0, 1.0, 470.0, 165.0], "panel_cells")
cells = view("cells", [102.0, 5.0, 462.0, 104.0])
connect(core, 0, cells, 0)
connect(cells, 0, core, 0)
CW = (462.0 - 4 * 4.0) / 5
stop_b = button("STOP", [102.0, 130.0, CW, 15.0], "btn_stop",
                info="Stops the clips on the source track.")
on_press(stop_b, core, "stop")
comment("Each variant changes:", [102.0, 113.0, CW, 12.0], var="vchange_hint", size=8.0, bold=False, color=DIM)
VKINDS = ["Other notes", "Octave", "Timing", "Note length", "Velocity", "Gaps", "Extra hits"]
VDEFAULT = [0, 2, 3, 5]
for k, L in enumerate("ABCD"):
    vm = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
              "parameter_enable": 1, "patching_rect": prect(CW, 15), "presentation": 1,
              "presentation_rect": [102.0 + (k + 1) * (CW + 4.0), 112.0, CW, 15.0], "varname": "change_" + L.lower(),
              "annotation": "What variant " + L + " changes. Other notes = notes move to a neighbour note that is already "
                            "in your clip (stays in key). Octave = notes jump an octave. Timing = notes move a 16th or two. "
                            "Note length = longer or shorter. Velocity = louder or softer. Gaps = notes are taken out. "
                            "Extra hits = softer copies of notes on free 16ths close by. On a drum track, Other notes and "
                            "Octave add extra hits instead (another note would be another drum sound).",
              "annotation_name": "Change " + L,
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": "Change " + L, "parameter_shortname": "Chg " + L,
                  "parameter_type": 2, "parameter_enum": VKINDS, "parameter_mmax": float(len(VKINDS) - 1),
                  "parameter_initial_enable": 1, "parameter_initial": [float(VDEFAULT[k])]}}})
    paramdict[vm] = ["Change " + L, "Chg " + L, 0]
    pvm = obj("prepend vchange %d" % k, 1, 1)
    connect(vm, 0, pvm, 0)
    connect(pvm, 0, core, 0)
    connect(tdev, 1, vm, 0)
    lk = switch("LOCK", [102.0 + (k + 1) * (CW + 4.0), 130.0, CW, 15.0], "lock_" + L.lower(), "Lock " + L, 0,
                "Locked: MAKE keeps variant " + L + " as it is and CLEAR does not delete it. Lock the ones you like, "
                "then press MAKE again for new tries of the others.")
    plk = obj("prepend lock %d" % k, 1, 1)
    connect(lk, 0, plk, 0)
    connect(plk, 0, core, 0)
    connect(tdev, 1, lk, 0)
stat = comment("", [102.0, 148.0, 462.0, 14.0], var="status", size=8.5, bold=False, color=DIM)
connect(core, 1, stat, 0)

# ------------------------------------------------------------------ right column: actions
make_b = button("3. MAKE", [572.0, 5.0, 76.0, 60.0], "btn_make",
                info="Makes variants A-D of the source clip in the empty clip slots below it (new scenes are added "
                     "at the end when there is no room). Press again for new tries; locked variants stay. Ctrl/Cmd+Z undoes.")
for bx in boxes:
    if bx["box"]["id"] == make_b:
        bx["box"]["fontsize"] = 13.0
on_press(make_b, core, "make")
back_b = button("BACK", [572.0, 70.0, 76.0, 17.0], "btn_back",
                info="Puts the variants back as they were before the last MAKE, in one click (instead of pressing Ctrl/Cmd+Z many times). Works once after each MAKE.")
on_press(back_b, core, "goback")
clr_b = button("CLEAR", [572.0, 91.0, 76.0, 17.0], "btn_clear",
               info="Deletes variants A-D that are not locked. The source clip stays.")
on_press(clr_b, core, "clear")
# short hint lines (one comment per line, so they look the same everywhere)
for n_, line_ in enumerate(["4. Click a picture", "to listen. LOCK the", "ones you like, then", "MAKE again."]):
    comment(line_, [572.0, 120.0 + n_ * 10.5, 78.0, 12.0], var="hint_%d" % n_, size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ STYLE SETTINGS: the rules a style uses, yours to change
panel([652.0, 1.0, 156.0, 165.0], "panel_settings")
comment("STYLE SETTINGS", [656.0, 3.0, 148.0, 13.0], var="settings_head", size=9.0, color=DIM)
route = obj("route " + " ".join(["swing", "offbeat", "human", "lens", "accent", "fifth"]), 1, 7)
connect(core, 4, route, 0)


def setting_dial(key, label, rect, initial, info):
    d_ = add({"maxclass": "live.dial", "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"],
              "parameter_enable": 1, "patching_rect": prect(44, 48), "presentation": 1,
              "presentation_rect": rect, "varname": "set_" + key, "annotation": info, "annotation_name": label,
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": label, "parameter_shortname": label, "parameter_type": 1,
                  "parameter_mmin": 0.0, "parameter_mmax": 100.0, "parameter_unitstyle": 5,
                  "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[d_] = [label, label, 0]
    return d_


def setting_menu(key, label, items, rect, initial, info):
    m_ = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
              "parameter_enable": 1, "patching_rect": prect(rect[2], 15), "presentation": 1,
              "presentation_rect": rect, "varname": "set_" + key, "annotation": info, "annotation_name": label,
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": label, "parameter_shortname": label,
                  "parameter_type": 2, "parameter_enum": items, "parameter_mmax": float(len(items) - 1),
                  "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[m_] = [label, label, 0]
    return m_


ctrls = [
    ("swing", setting_dial("swing", "Swing", [656.0, 17.0, 44.0, 48.0], 0,
                           "Timing: how late the in-between 16ths are played. 0 = straight, 100 = very lazy. Used by Timing.")),
    ("offbeat", setting_dial("offbeat", "Offbeat", [708.0, 17.0, 44.0, 48.0], 50,
                             "Timing: where moved notes like to land. 0 = on the beat, 50 = anywhere, 100 = on the offbeat (the 'and'). Used by Timing.")),
    ("human", setting_dial("human", "Human", [760.0, 17.0, 44.0, 48.0], 0,
                           "Velocity: random softer and louder, for a played feel. 0 = none. Used by Velocity.")),
]
comment("Lengths", [656.0, 69.0, 60.0, 12.0], var="lens_head", size=8.5, color=DIM)
ctrls.append(("lens", setting_menu("lens", "Lengths", ["Free (x2 / half)", "Very short", "Short", "Medium", "Long", "Short + long"],
                                   [656.0, 82.0, 148.0, 15.0], 0,
                                   "Note length: which lengths the notes get. Free = twice as long or half as long. Short + long = short stabs or long held notes.")))
comment("Accent", [656.0, 100.0, 60.0, 12.0], var="accent_head", size=8.5, color=DIM)
ctrls.append(("accent", setting_menu("accent", "Accent", ["None", "On the beat", "Offbeat"], [656.0, 113.0, 148.0, 15.0], 0,
                                     "Which notes get louder (Velocity) and which notes Gaps keeps: the ones on the beat, or the ones on the offbeat.")))
fifth = add({"maxclass": "live.text", "mode": 1, "text": "ROOT + FIFTH", "texton": "ROOT + FIFTH",
             "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(80, 16),
             "presentation": 1, "presentation_rect": [656.0, 134.0, 148.0, 16.0], "varname": "set_fifth",
             "parameter_enable": 1, "fontsize": 8.5,
             "annotation": "Other notes: prefer the root, fifth and octave of the lowest note in your clip. Off = any neighbour note that is in your clip.",
             "annotation_name": "Root + Fifth",
             "saved_attribute_attributes": {"valueof": {
                 "parameter_longname": "Root + Fifth", "parameter_shortname": "Root5", "parameter_type": 2,
                 "parameter_enum": ["off", "on"], "parameter_mmax": 1.0,
                 "parameter_initial_enable": 1, "parameter_initial": [0.0]}}})
paramdict[fifth] = ["Root + Fifth", "Root5", 0]
ctrls.append(("fifth", fifth))
comment("STYLE fills these in.", [656.0, 152.0, 148.0, 12.0], var="settings_hint", size=8.0, bold=False, color=DIM)
for n_, (key, c_) in enumerate(ctrls):
    po = obj("prepend opt " + key, 1, 1)
    connect(c_, 0, po, 0)
    connect(po, 0, core, 0)
    connect(tdev, 1, c_, 0)
    connect(route, n_, c_, 0)       # a chosen STYLE sets the control (which then tells the core)

# ------------------------------------------------------------------ parameters + patcher
params = {}
for i, (ln, sn, _) in paramdict.items():
    params[i] = [ln, sn, 0]
params["parameterbanks"] = {"0": {"index": 0, "name": "", "parameters": ["Amount", "Style", "Change A", "Change B", "Change C", "Change D", "Swing", "Offbeat"]}}
params["inherited_shortname"] = 1

WIDTH = 812.0
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, WIDTH, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 500, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": WIDTH, "description": "ZIJSPOOR - four variants of a MIDI clip, one change each",
    "digest": "", "tags": "", "style": "", "subpatcher_template": "", "assistshowspatchername": 0,
    "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [
        {"name": "zs_core.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "zs_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1835887981, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "device", "ZIJSPOOR.amxd")
    text = json.dumps(patcher, indent=1)
    data = text.encode("utf-8") + b"\n\x00"
    with open(out, "wb") as f:
        f.write(b"ampf" + struct.pack("<I", 4) + b"mmmm")     # mmmm = MIDI effect
        f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
        f.write(b"ptch" + struct.pack("<I", len(data)))
        f.write(data)
    with open(os.path.join(HERE, "ZIJSPOOR.maxpat"), "w") as f:
        f.write(text)
    print("ZIJSPOOR", VERSION, "boxes", len(boxes), "lines", len(lines), "params", len(paramdict))
