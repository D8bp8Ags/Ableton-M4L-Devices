"""Builds KISTJE.amxd (Max for Live MIDI effect) from code.

Usage (from this folder):  python3 build_kistje.py ../device/KISTJE.amxd
Also writes KISTJE.maxpat (the same patcher as plain JSON) next to this script, for reading and diffing.
"""
import json
import re
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
VERSION = "v1.25.4"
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
    plain = re.sub(r"^(\d+\.\s*|[^A-Za-z0-9]+)", "", label)   # "2. MAKE KIT" -> "Btn Make Kit", "> WAV" -> "Btn Wav"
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


def view(role, rect, info=None):
    b = {"maxclass": "jsui", "filename": "kj_view.js", "jsarguments": [role], "numinlets": 1,
         "numoutlets": 1, "outlettype": [""], "parameter_enable": 0, "patching_rect": prect(rect[2], rect[3]),
         "presentation": 1, "presentation_rect": rect, "varname": "view_" + role}
    if info:
        b["annotation"] = info
        b["annotation_name"] = "Pads"
    return add(b)



# ------------------------------------------------------------------ MIDI passes through
mi = obj("midiin", 1, 1, ["int"])
mo = obj("midiout", 1, 0, [])
connect(mi, 0, mo, 0)

# ------------------------------------------------------------------ core
core = obj("js kj_core.js", 1, 16)
thisdev = obj("live.thisdevice", 1, 3, ["bang", "int", "int"])
tdev = obj("t b b b", 1, 3, ["bang", "bang", "bang"])
connect(thisdev, 0, tdev, 0)
mready = msg("ready_in")
connect(tdev, 0, mready, 0)
connect(mready, 0, core, 0)

# The folder, the pads and the locks are one hidden Live parameter, stored in the Set.
pat = obj("pattr kj_data", 1, 3, ["", "", ""], varname="kj_data",
          saved_object_attributes={"parameter_enable": 1, "type": "symbol"},
          saved_attribute_attributes={"valueof": {"parameter_longname": "Kistje Data", "parameter_shortname": "Data",
                                                  "parameter_type": 3, "parameter_invisible": 1,
                                                  "parameter_initial_enable": 0}})
paramdict[pat] = ["Kistje Data", "Data", 0]
pdata = obj("prepend data", 1, 1)
connect(core, 2, pat, 0)
connect(pat, 0, pdata, 0)
connect(pdata, 0, core, 0)

# folder path -> the path Live understands (/Users/... on a Mac, C:\... on Windows)
conf = obj("conformpath native boot", 1, 2, ["", "int"])
pnat = obj("prepend nativeroot", 1, 1)
connect(core, 4, conf, 0)
connect(conf, 0, pnat, 0)
connect(pnat, 0, core, 0)

# click on a pad = play its note to the Drum Rack
# (as raw MIDI through the same midiout as the incoming notes: that always reaches the Drum Rack)
mk = obj("makenote 110 400", 3, 2, ["float", "float"])
pk = obj("pack 0 0", 2, 1, [""])
mf = obj("midiformat", 7, 1, ["int"])
connect(core, 5, mk, 0)
connect(mk, 0, pk, 0)
connect(mk, 1, pk, 1)
connect(pk, 0, mf, 0)
connect(mf, 0, mo, 0)

# ------------------------------------------------------------------ left column: the samples
comment("KISTJE", [4.0, 1.0, 90.0, 15.0], size=11.0, color=ORANGE)
# the version is a link: a click opens the KISTJE page on GitHub (in the blue of Live's theme)
LINK = [0.345, 0.753, 0.824, 1.0]
comment(VERSION + " \u00b7 GitHub", [4.0, 16.0, 90.0, 10.0], var="version", size=8.0, bold=False, color=LINK)
about = add({"maxclass": "ubutton", "numinlets": 1, "numoutlets": 4, "outlettype": ["bang", "bang", "", "int"],
             "patching_rect": prect(60, 10), "presentation": 1, "presentation_rect": [4.0, 15.0, 60.0, 12.0],
             "varname": "about", "annotation_name": "KISTJE " + VERSION,
             "annotation": "KISTJE " + VERSION + ". Click for the KISTJE page on GitHub: how it works, what is new and "
                           "new versions (github.com/D8bp8Ags/Ableton-M4L-Devices)."})
connect(about, 0, msg("; max launchbrowser https://github.com/D8bp8Ags/Ableton-M4L-Devices/tree/main/kistje"), 0)
comment("1. SAMPLES", [4.0, 30.0, 90.0, 12.0], var="samples_head", size=8.5, color=DIM)
pfold = obj("prepend folder_in", 1, 1)
connect(pfold, 0, core, 0)
# the list of sample folders: your User Library samples, Ableton's packs, and every folder you ADD (remembered
# for all Sets). Pick one and KISTJE uses it, with all folders inside it.
places = add({"maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "outlettype": ["int", "", ""],
              "patching_rect": prect(90, 17), "presentation": 1, "presentation_rect": [4.0, 43.0, 90.0, 17.0],
              "varname": "places", "items": ["choose samples"], "fontsize": 9.0, "fontname": "Arial Bold",
              "arrow": 1, "parameter_enable": 0,
              "bgcolor": [0.30, 0.30, 0.30, 1.0], "bgfillcolor_type": "color",
              "bgfillcolor_color": [0.30, 0.30, 0.30, 1.0], "textcolor": [0.88, 0.88, 0.88, 1.0],
              "color": [0.88, 0.88, 0.88, 1.0], "elementcolor": [0.30, 0.30, 0.30, 1.0],
              "annotation": "Your sample folders: the folders in Places in Live's browser, the samples in your User Library, "
                            "Ableton's packs, and folders you added with ADD FOLDER (also with the folders inside them). "
                            "Pick one and press MAKE KIT.",
              "annotation_name": "Samples"})
pplace = obj("prepend place", 1, 1)
connect(places, 0, pplace, 0)
connect(pplace, 0, core, 0)
connect(core, 6, places, 0)
add_b = button("ADD FOLDER", [4.0, 63.0, 90.0, 15.0], "btn_add",
               info="Add any folder with samples to the list (a sample pack, your own sample folder ...). KISTJE remembers it in every Set.")
dlg = obj("opendialog fold", 1, 2, ["", "bang"])
on_press(add_b, dlg, "bang")
connect(dlg, 0, pfold, 0)
froute = obj("route name count", 1, 3)
connect(core, 3, froute, 0)
fname = comment("", [6.0, 86.0, 86.0, 26.0], var="folder_name", size=9.0, bold=True, color=TXT)
fcount = comment("", [6.0, 114.0, 86.0, 13.0], var="folder_count", size=8.5, bold=False, color=DIM)
connect(froute, 0, fname, 0)
connect(froute, 1, fcount, 0)
# how pads pick: two choices side by side, so you always see which one is on
bn = add({"maxclass": "live.tab", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
          "parameter_enable": 1, "patching_rect": prect(90, 16), "presentation": 1,
          "presentation_rect": [4.0, 134.0, 90.0, 16.0], "varname": "pick_mode", "num_lines_presentation": 1,
          "num_lines_patching": 1, "fontsize": 8.0,
          "annotation": "BY NAME (normal): a pad only gets samples whose name or folder says what it is (kick on KICK, "
                        "clap on CLAP, hats on the hat pads ...). MIX: any sample can land on any pad, for surprises.",
          "annotation_name": "Pick",
          "saved_attribute_attributes": {"valueof": {
              "parameter_longname": "Pick", "parameter_shortname": "Pick", "parameter_type": 2,
              "parameter_enum": ["BY NAME", "MIX"], "parameter_mmax": 1.0,
              "parameter_initial_enable": 1, "parameter_initial": [0.0]}}})
paramdict[bn] = ["Pick", "Pick", 0]
pbn = obj("prepend anysample", 1, 1)
connect(bn, 0, pbn, 0)
connect(pbn, 0, core, 0)
connect(tdev, 1, bn, 0)

# ------------------------------------------------------------------ the pads
# twelve pads in two rows of six; everything right of the pads moves PADX to the right
PADX = 220.0
panel([98.0, 1.0, 480.0 + PADX, 165.0], "panel_pads")
pads = view("pads", [102.0, 5.0, 472.0 + PADX, 140.0],
             "The twelve pads of the kit, each with its sample, the folder it came from and its note. Click a pad to "
             "hear it. RND: another sample on this pad (RND GIVES says which kind). LOCK: MAKE KIT and RND leave this "
             "pad alone. MUTE: the pad is silent (Live's mute of that pad in the Drum Rack). Heart: a favourite, for "
             "SAMPLES FROM HEARTS. Hearts are kept for all Sets.")
connect(core, 0, pads, 0)
connect(pads, 0, core, 0)
stat = comment("", [102.0, 148.0, 472.0 + PADX, 14.0], var="status", size=8.5, bold=False, color=DIM)
connect(core, 1, stat, 0)

# ------------------------------------------------------------------ right column: actions
make_b = button("2. MAKE KIT", [582.0, 5.0, 76.0, 60.0], "btn_make",
                info="Gives every pad that is not locked a random sample from your folder that fits it and suits the "
                     "GENRE. The first time, a kit rack (KISTJE KITS, a Drum Rack per kit) is added right after KISTJE "
                     "and a starter beat is made. Press again for a new kit; locked pads stay. Grey while KISTJE "
                     "listens to new samples.")
# MAKE KIT looks like the main button (orange) and lights up white when pressed; the work starts a moment
# later, so you see the button light up before Live gets busy
for bx in boxes:
    if bx["box"]["id"] == make_b:
        bx["box"].update({"fontsize": 11.0, "bgcolor": [0.3, 0.3, 0.3, 1.0], "activebgcolor": ORANGE, "textcolor": [0.6, 0.6, 0.6, 1.0],
                          "activetextcolor": [0.07, 0.07, 0.07, 1.0], "bgoncolor": [1.0, 1.0, 1.0, 1.0],
                          "activebgoncolor": [1.0, 1.0, 1.0, 1.0], "textoncolor": [0.07, 0.07, 0.07, 1.0],
                          "activetextoncolor": [0.07, 0.07, 0.07, 1.0]})
mk_sel = obj("sel 0", 2, 2, ["bang", ""])
mk_del = obj("delay 40", 2, 1, ["bang"])
mk_msg = msg("make")
connect(make_b, 0, mk_sel, 0)
connect(mk_sel, 1, mk_del, 0)
connect(mk_del, 0, mk_msg, 0)
connect(mk_msg, 0, core, 0)
# greyed while KISTJE listens to samples (core outlet 9: 0 = wait, 1 = ready)
mk_act = obj("prepend active", 1, 1)
connect(core, 9, mk_act, 0)
connect(mk_act, 0, make_b, 0)
back_b = button("BACK", [582.0, 70.0, 76.0, 17.0], "btn_back",
                info="Undoes the last MAKE KIT or RND (up to 20 steps), so the pads get their old samples back. After "
                     "the very first MAKE KIT it removes the kit rack again.")
on_press(back_b, core, "goback")
for n_, line_ in enumerate(["3. Click a pad to", "hear it. RND = an-", "other sample. LOCK", "= keep it. MUTE =", "silent. Heart =", "favourite."]):
    comment(line_, [582.0, 96.0 + n_ * 10.5, 78.0, 12.0], var="hint_%d" % n_, size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ right panel: the kit and how it is made
panel([662.0, 1.0, 150.0, 165.0], "panel_kit")


def tab(key, label, items, rect, initial, info, target):
    t_ = add({"maxclass": "live.tab", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
              "parameter_enable": 1, "patching_rect": prect(rect[2], rect[3]), "presentation": 1,
              "presentation_rect": rect, "varname": key, "num_lines_presentation": 1, "num_lines_patching": 1,
              "fontsize": 8.0, "annotation": info, "annotation_name": label,
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": label, "parameter_shortname": label, "parameter_type": 2,
                  "parameter_enum": items, "parameter_mmax": float(len(items) - 1),
                  "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[t_] = [label, label, 0]
    pr = obj("prepend " + target, 1, 1)
    connect(t_, 0, pr, 0)
    connect(pr, 0, core, 0)
    connect(tdev, 1, t_, 0)
    return t_


comment("KIT", [666.0, 4.0, 30.0, 12.0], var="kit_head", size=8.5, color=DIM)
# when a change happens: NOW, or on the next BEAT while Live plays
tab("kit_when", "When", ["NOW", "BEAT"], [728.0, 3.0, 80.0, 13.0], 0,
    "When a change is heard (MAKE KIT, RND, BACK, a kit switch). NOW: right away. BEAT: while Live plays, on the next "
    "beat, so the groove keeps going. When Live is stopped it is always right away.", "kitwhen")
tab("kit_abc", "Kit", ["A", "B", "C"], [666.0, 17.0, 142.0, 18.0], 0,
    "Three kits to switch between. A kit you open for the first time is a copy of the kit you came from and loads "
    "nothing; the moment you change it (MAKE KIT, RND ...) it gets its own Drum Rack in KISTJE KITS. Switching plays "
    "that kit's Drum Rack and mutes the others. Delete a kit's chain by hand and that kit starts over as a copy.", "kit")
comment("RND GIVES", [666.0, 44.0, 100.0, 12.0], var="rnd_head", size=8.5, color=DIM)
tab("rnd_mode", "Rnd Gives", ["ANY", "SIMILAR", "OTHER"], [666.0, 57.0, 142.0, 18.0], 0,
    "What RND (and MAKE KIT) gives a pad. ANY: a random sample that fits. SIMILAR: one that sounds close to the "
    "sample on the pad now. OTHER: one that sounds clearly different. KISTJE listens to the samples to know.", "rndmode")
comment("SAMPLES FROM", [666.0, 84.0, 100.0, 12.0], var="from_head", size=8.5, color=DIM)
tab("from_src", "Samples From", ["FOLDER", "HEARTS"], [666.0, 97.0, 142.0, 18.0], 0,
    "FOLDER: the samples in the folder you picked in the list. HEARTS: only your favourites (the heart on a pad), "
    "from all folders and packs together.", "source")
comment("SOUND", [666.0, 124.0, 100.0, 12.0], var="sound_head", size=8.5, color=DIM)
tab("sound_mode", "Sound", ["AS IS", "MIX READY"], [666.0, 137.0, 142.0, 18.0], 1,
    "MIX READY: mixed like a drum kit: kick loudest, the rest balanced below it; low end cut on all but the kick; "
    "tails cut to the GENRE's length in beats at your tempo; the kick tuned to the key of your Set; closed and open "
    "hat choke each other (HAT CHOKE). AS IS: the samples as they are, no choke.", "sound")

# ------------------------------------------------------------------ style panel: genre and the finish on the kit
panel([816.0, 1.0, 128.0, 165.0], "panel_style")


def menu(key, label, items, rect, initial, info, target):
    m_ = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
              "parameter_enable": 1, "patching_rect": prect(rect[2], 15), "presentation": 1,
              "presentation_rect": rect, "varname": key, "annotation": info, "annotation_name": label,
              "saved_attribute_attributes": {"valueof": {
                  "parameter_longname": label, "parameter_shortname": label,
                  "parameter_type": 2, "parameter_enum": items, "parameter_mmax": float(len(items) - 1),
                  "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[m_] = [label, label, 0]
    pr = obj("prepend " + target, 1, 1)
    connect(m_, 0, pr, 0)
    connect(pr, 0, core, 0)
    connect(tdev, 1, m_, 0)
    return m_


comment("GENRE", [820.0, 3.0, 100.0, 12.0], var="genre_head", size=8.5, color=DIM)
menu("genre", "Genre", ["Any", "Techno", "House", "Hip hop", "Trap", "Dub techno", "Drum & bass", "Lo-fi",
      "Tech house", "Melodic techno", "Melodic house", "Deep house", "Afro house", "Trance", "Indie dance", "Breaks"],
     [820.0, 16.0, 120.0, 15.0], 0,
     "What the kit is for. MAKE KIT and RND listen to the samples and pick the ones that suit it (the kind of kick, "
     "bright or dark hats). With MIX READY each pad rings for a set number of beats at your tempo and loses the low "
     "end it does not need. New clips get the genre's groove and swing (see SWING). Choosing a genre also picks a KIT "
     "SOUND.",
     "genre_in")
comment("KIT SOUND", [820.0, 35.0, 100.0, 12.0], var="ks_head", size=8.5, color=DIM)
ksm = menu("kitsound", "Kit Sound", ["Off", "Clean", "Punchy", "Dusty", "Wide"], [820.0, 48.0, 120.0, 15.0], 1,
           "A finish on the whole kit, with Live's own devices in a rack right after the Drum Rack (KISTJE KIT SOUND). "
           "Clean: Glue Compressor. Punchy: Compressor and a Saturator as a clipper. Dusty: Drum Buss (soft drive, half wet), Glue and a warm Saturator. Wide: Glue and "
           "Utility (wider, bass in the middle). Each keeps the volume of the kit. The devices stay on the kit; a KIT SOUND "
           "only switches them on or off. Off: all off.", "kitsound")
connect(core, 7, ksm, 0)
comment("KIT SOUND AMOUNT", [820.0, 72.0, 120.0, 12.0], var="amount_head", size=8.5, color=DIM)
am = add({"maxclass": "live.dial", "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"],
          "parameter_enable": 1, "patching_rect": prect(44, 48), "presentation": 1, "showname": 0,
          "presentation_rect": [820.0, 86.0, 44.0, 36.0], "varname": "amount",
          "annotation": "How strong the KIT SOUND is. Low = just a touch, high = clearly heard: the compressors take about 1 "
                        "to 4 dB off (and give it back), the clippers cut about 1 to 5 dB of the loudest peaks.",
          "annotation_name": "Amount",
          "saved_attribute_attributes": {"valueof": {
              "parameter_longname": "Amount", "parameter_shortname": "Amount", "parameter_type": 0,
              "parameter_mmin": 0.0, "parameter_mmax": 100.0, "parameter_unitstyle": 5,
              "parameter_initial_enable": 1, "parameter_initial": [50.0]}}})
paramdict[am] = ["Amount", "Amount", 0]
pam = obj("prepend amount_in", 1, 1)
connect(am, 0, pam, 0)
connect(pam, 0, core, 0)
connect(tdev, 1, am, 0)
# CLIPS. NEW: the menu says what + NEW CLIP makes (a starter beat or a top / hat / perc / ride / clap loop); the new
# clip plays and is selected. CLICKED CLIP: SPLIT BEAT and > WAV work on the clip you clicked on this track.
panel([948.0, 1.0, 128.0, 165.0], "panel_clip")
comment("NEW", [952.0, 3.0, 100.0, 12.0], var="clip_head", size=8.5, color=DIM)
menu("clipkind", "Clip", ["Beat", "Top", "Hats", "Perc", "Ride", "Claps"], [952.0, 16.0, 120.0, 15.0], 0,
     "What + NEW CLIP makes. Beat: a four-bar beat for the whole kit in the genre's groove. A loop kind: a four-bar "
     "loop of only those pads with the genre's groove. Top: closed hat, shaker, percussion, top hat. Hats: closed, top "
     "and open hat, shaker. Perc: percussion, conga or bongo, tom, rim. Ride: cymbal and shaker. Claps: clap, snare, rim.",
     "clipkind_in")
clip_b = button("+ NEW CLIP", [952.0, 34.0, 120.0, 18.0], "btn_newclip",
                info="Makes a new MIDI clip of what the menu above says, with SWING as set, in the next empty clip slot "
                     "on this track. It plays and is selected, so > WAV right after makes audio of the same clip. Each "
                     "press makes a different one.")
on_press(clip_b, core, "newclip")
comment("SWING", [952.0, 58.0, 40.0, 12.0], var="swing_head", size=8.5, color=DIM)
menu("swing", "Swing", ["Auto", "Off", "On"], [1012.0, 56.0, 60.0, 15.0], 0,
     "Swing for NEW clips: every second 16th note is moved a little later, in the notes themselves (the genre says "
     "how much). Clips that are already there do not change. Auto: some new clips swing, as often as the genre "
     "usually does (house often, techno almost never). Off: always straight. On: always. A clip that swings has "
     "\"swing\" in its name. Swing on a clip that already plays: use Live's own Groove (Groove in the clip view, "
     "Global Amount at the top of Live), with SWING here on Off.", "swing_in")
comment("HAT CHOKE", [952.0, 77.0, 60.0, 12.0], var="choke_head", size=8.5, color=DIM)
tab("hat_choke", "Hat Choke", ["ON", "OFF"], [1012.0, 76.0, 60.0, 14.0], 0,
    "Sets Live's own Choke of the closed and open hat in the Drum Rack of every kit (you see it in the Drum Rack's "
    "pad list under I-O). ON: the closed hat stops the open hat, as on a real hi-hat, also when they play at the same "
    "moment. OFF: they play together and the open hat rings out. Works with MIX READY. > WAV follows the Choke that "
    "is set in the Drum Rack.", "openhat")
comment("CLICKED CLIP", [952.0, 96.0, 110.0, 12.0], var="clicked_head", size=8.5, color=DIM)
src_c = comment("click a clip", [952.0, 108.0, 120.0, 12.0], var="clip_src", size=8.0, bold=False, color=DIM)
connect(core, 12, src_c, 0)
split_b = button("SPLIT BEAT", [952.0, 125.0, 120.0, 17.0], "btn_split",
                 info="Splits the beat clip you clicked (one with a kick) into loops: one MIDI clip each for top, "
                      "hats, perc, ride and claps (only the parts the beat has), with the same notes, in the next empty "
                      "clip slots. Click one and > WAV for audio of it. Grey when no beat on this track is clicked.")
on_press(split_b, core, "split")
# grey with no usable clip clicked (core outlet 14: 0 = grey, 1 = on)
sp_act = obj("prepend active", 1, 1)
connect(core, 14, sp_act, 0)
connect(sp_act, 0, split_b, 0)
wav_b = button("> WAV", [952.0, 145.0, 120.0, 17.0], "btn_wav",
               info="Makes a WAV file of the clip you clicked on this track, as it is: KISTJE mixes the pads itself, "
                    "the way they play now (MIX READY or AS IS, HAT CHOKE, muted pads left out). The file goes to User "
                    "Library > Samples (a new name each time) and onto an audio track per genre (\"KISTJE house "
                    "loops\"). The KIT SOUND devices are not in the file. Grey when no clip of this track is clicked.")
on_press(wav_b, core, "wav")
# grey with no usable clip clicked (core outlet 15)
wv_act = obj("prepend active", 1, 1)
connect(core, 15, wv_act, 0)
connect(wv_act, 0, wav_b, 0)

# where the beat is: a light tick on every beat, so changes while Live plays land on the next beat; the core turns it
# on only while a change waits for the beat
bmet = obj("metro 4n @quantize 4n @active 0", 2, 1, ["bang"])
connect(core, 8, bmet, 0)
bmsg = msg("beat")
connect(bmet, 0, bmsg, 0)
connect(bmsg, 0, core, 0)
# The helper: kj_helper.js runs in its own process next to Live (Node for Max). It listens to samples (several at
# once), looks through folders and mixes the WAV; KISTJE talks to it with messages (outlet 10 in, h_... back).
helper = obj("node.script kj_helper.js @autostart 1 @watch 0", 1, 2)
connect(core, 10, helper, 0)
connect(helper, 0, core, 0)
# KISTJE listens to samples in this buffer when the helper cannot (SIMILAR / OTHER / MIX READY); it says when it
# has read the file
ana = obj("buffer~ kistje_ana", 1, 2, ["float", "bang"])
anad = msg("anadone")
connect(ana, 1, anad, 0)
connect(anad, 0, core, 0)
# WAV without the helper: a sample is read into kistje_src, the loop is mixed into kistje_mix (stereo) and written
src = obj("buffer~ kistje_src", 1, 2, ["float", "bang"])
srcd = msg("srcdone")
connect(src, 1, srcd, 0)
connect(srcd, 0, core, 0)
obj("buffer~ kistje_mix 1000 2", 1, 2, ["float", "bang"])

# the right-hand columns sit right of the (wider) pads
for bx in boxes:
    r = bx["box"].get("presentation_rect")
    if r and r[0] >= 578.0:
        r[0] += PADX

# ------------------------------------------------------------------ parameters + patcher
params = {}
for i, (ln, sn, _) in paramdict.items():
    params[i] = [ln, sn, 0]
params["parameterbanks"] = {"0": {"index": 0, "name": "", "parameters": ["Btn Make Kit", "Btn Back", "Kit", "Rnd Gives", "Samples From", "Sound", "Pick", "Btn + Clip"]}, "1": {"index": 1, "name": "Style", "parameters": ["Genre", "Kit Sound", "Amount", "Swing", "Clip"]}}
params["inherited_shortname"] = 1

WIDTH = 1080.0 + PADX
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, WIDTH, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 500, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": WIDTH, "description": "KISTJE - a drum kit from a folder of samples",
    "digest": "", "tags": "", "style": "", "subpatcher_template": "", "assistshowspatchername": 0,
    "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [
        {"name": "kj_core.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "kj_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "kj_helper.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1835887981, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "device", "KISTJE.amxd")
    text = json.dumps(patcher, indent=1)
    data = text.encode("utf-8") + b"\n\x00"
    with open(out, "wb") as f:
        f.write(b"ampf" + struct.pack("<I", 4) + b"mmmm")     # mmmm = MIDI effect
        f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
        f.write(b"ptch" + struct.pack("<I", len(data)))
        f.write(data)
    with open(os.path.join(HERE, "KISTJE.maxpat"), "w") as f:
        f.write(text)
    print("KISTJE", VERSION, "boxes", len(boxes), "lines", len(lines), "params", len(paramdict))
