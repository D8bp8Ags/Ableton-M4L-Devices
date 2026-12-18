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
VERSION = "v1.0.8"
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
    return add({"maxclass": "jsui", "filename": "kj_view.js", "jsarguments": [role], "numinlets": 1,
                "numoutlets": 1, "outlettype": [""], "parameter_enable": 0, "patching_rect": prect(rect[2], rect[3]),
                "presentation": 1, "presentation_rect": rect, "varname": "view_" + role})



# ------------------------------------------------------------------ MIDI passes straight through
mi = obj("midiin", 1, 1, ["int"])
mo = obj("midiout", 1, 0, [])
connect(mi, 0, mo, 0)

# ------------------------------------------------------------------ core
core = obj("js kj_core.js", 1, 6)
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
comment(VERSION, [4.0, 16.0, 60.0, 10.0], size=8.0, bold=False, color=DIM)
comment("1. SAMPLES", [4.0, 30.0, 90.0, 12.0], var="samples_head", size=8.5, color=DIM)
pfold = obj("prepend folder_in", 1, 1)
connect(pfold, 0, core, 0)
choose_b = button("FOLDER", [4.0, 43.0, 66.0, 17.0], "btn_choose",
                  info="Choose a folder with samples (wav, aif, flac, mp3, ogg). Folders inside it are searched too.")
dlg = obj("opendialog fold", 1, 2, ["", "bang"])
on_press(choose_b, dlg, "bang")
connect(dlg, 0, pfold, 0)
# live.drop only works in Live as a parameter (type 4 = file), like in Ableton's own devices
drop = add({"maxclass": "live.drop", "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""],
            "parameter_enable": 1, "decodemode": 1,
            "saved_attribute_attributes": {"valueof": {"parameter_longname": "Sample Drop", "parameter_shortname": "Drop",
                                                       "parameter_type": 4, "parameter_invisible": 1, "parameter_modmode": 0}}, "patching_rect": prect(90, 34), "presentation": 1,
            "presentation_rect": [4.0, 63.0, 90.0, 30.0], "varname": "drop",
            "legend": "or drop ONE sample", "fontsize": 8.0,
            "annotation": "Drop one sample from Live's browser or Finder here: KISTJE uses all samples in the folder it is in. "
                          "(Live does not let devices take a dropped folder.) Then press UP to use the folder above it.",
            "annotation_name": "Drop samples"})
paramdict[drop] = ["Sample Drop", "Drop", 0]
dconf = obj("conformpath max boot", 1, 2, ["", "int"])     # the dropped path, in the form Max's Folder reads
connect(drop, 0, dconf, 0)
connect(dconf, 0, pfold, 0)
froute = obj("route name count", 1, 3)
connect(core, 3, froute, 0)
fname = comment("drop a folder", [6.0, 99.0, 86.0, 13.0], var="folder_name", size=9.0, bold=True, color=TXT)
fcount = comment("from Finder here", [6.0, 113.0, 86.0, 13.0], var="folder_count", size=8.5, bold=False, color=DIM)
connect(froute, 0, fname, 0)
connect(froute, 1, fcount, 0)
# a folder from Finder (Live's browser only drags files): Max's dropfile lies on top of the folder name
fdrop = add({"maxclass": "dropfile", "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""],
             "patching_rect": prect(66, 34), "presentation": 1, "presentation_rect": [4.0, 95.0, 90.0, 36.0],
             "varname": "folder_drop",
             "annotation": "Drop a whole folder from Finder (or Explorer) here. From Live's browser, drop one sample on the box above instead.",
             "annotation_name": "Drop a folder"})
connect(fdrop, 0, pfold, 0)
up_b = button("UP", [72.0, 43.0, 22.0, 17.0], "btn_up",
              info="Use the folder one level higher, with all folders inside it. Handy after dropping a sample: drop a kick "
                   "from the Kicks folder, press UP, and the whole sample pack is used.")
on_press(up_b, core, "up")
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
panel([98.0, 1.0, 480.0, 165.0], "panel_pads")
pads = view("pads", [102.0, 5.0, 472.0, 140.0])
connect(core, 0, pads, 0)
connect(pads, 0, core, 0)
stat = comment("", [102.0, 148.0, 472.0, 14.0], var="status", size=8.5, bold=False, color=DIM)
connect(core, 1, stat, 0)

# ------------------------------------------------------------------ right column: actions
make_b = button("2. MAKE KIT", [582.0, 5.0, 76.0, 60.0], "btn_make",
                info="Gives every pad that is not locked a random sample from your folder that fits it. The first time, a "
                     "Drum Rack is added right after KISTJE. Press again for a new kit; locked pads stay.")
# MAKE KIT looks like the main button (orange) and lights up white when pressed; the work starts a moment
# later, so you see the button light up before Live gets busy
for bx in boxes:
    if bx["box"]["id"] == make_b:
        bx["box"].update({"fontsize": 11.0, "bgcolor": ORANGE, "activebgcolor": ORANGE, "textcolor": [0.07, 0.07, 0.07, 1.0],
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
back_b = button("BACK", [582.0, 70.0, 76.0, 17.0], "btn_back",
                info="Undoes the last MAKE KIT or RND (up to 20 steps). After the very first MAKE KIT it removes the Drum Rack again.")
on_press(back_b, core, "goback")
for n_, line_ in enumerate(["3. Click a pad to", "hear it. RND = an-", "other sample for", "that pad. LOCK =", "keep it."]):
    comment(line_, [582.0, 96.0 + n_ * 10.5, 78.0, 12.0], var="hint_%d" % n_, size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ parameters + patcher
params = {}
for i, (ln, sn, _) in paramdict.items():
    params[i] = [ln, sn, 0]
params["parameterbanks"] = {"0": {"index": 0, "name": "", "parameters": ["Btn Make Kit", "Btn Back", "Pick", "-", "-", "-", "-", "-"]}}
params["inherited_shortname"] = 1

WIDTH = 662.0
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
        {"name": "kj_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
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
