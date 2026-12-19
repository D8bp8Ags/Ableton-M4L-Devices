import os
HERE = os.path.dirname(os.path.abspath(__file__))
import json, struct, sys
from params import ENGINE, MIX, BUS, SECTIONS, LANES, SYNTH, SYNTH_MODULES, SUBDEC, SCALE, VOICING

GEN = open(os.path.join(HERE, "nachtbus.genexpr")).read()
APPV = {"major": 8, "minor": 6, "revision": 5, "architecture": "x64", "modernui": 1}

boxes, lines, paramdict = [], [], {}
_id = [0]
_pp = [0]
def nid():
    _id[0] += 1
    return "obj-%d" % _id[0]
def prect(w=120, h=22):
    i = _pp[0]; _pp[0] += 1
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

def comment(text, prect_=None, var=None, size=9.5, bold=True, color=None, hidden=0):
    b = {"maxclass": "comment", "text": text, "numinlets": 1, "numoutlets": 0,
         "patching_rect": prect(100, 18), "presentation": 1, "presentation_rect": prect_,
         "fontsize": size, "fontface": 1 if bold else 0}
    if color: b["textcolor"] = color
    if var: b["varname"] = var
    if hidden: b["hidden"] = 1
    return add(b)

def connect(a, ao, b, bi):
    lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})

TEAL = [0.953, 0.694, 0.4, 1.0]
DARK = [0.13, 0.13, 0.13, 1.0]

def dial(p, rect, var, hidden):
    v, ln, sn, sec, t, mn, mx, d, us, un, ex, roll, gp = p
    va = {"parameter_longname": ln, "parameter_shortname": sn,
          "parameter_mmin": float(mn), "parameter_mmax": float(mx),
          "parameter_initial_enable": 1, "parameter_initial": [float(d)]}
    if t == "f":
        va["parameter_type"] = 0
    elif t == "i":
        va["parameter_type"] = 1
    else:
        va["parameter_type"] = 2
        va["parameter_enum"] = un
        va["parameter_mmax"] = float(len(un) - 1)
    if t != "e":
        va["parameter_unitstyle"] = us
        if us == 9: va["parameter_units"] = un
    if ex != 1.0: va["parameter_exponent"] = ex
    b = {"maxclass": "live.dial", "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"],
         "parameter_enable": 1, "patching_rect": prect(44, 48), "presentation": 1,
         "presentation_rect": rect, "varname": var, "saved_attribute_attributes": {"valueof": va}}
    if hidden: b["hidden"] = 1
    # dial colours: none set, so they follow the Live theme
    i = add(b)
    paramdict[i] = [ln, sn, 0]
    return i

def text_btn(label, rect, var, mode=0, param=None, hidden=0, texton=None, colors=None, initial=None):
    b = {"maxclass": "live.text", "mode": mode, "text": label, "texton": texton or label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""],
         "patching_rect": prect(44, 18), "presentation": 1, "presentation_rect": rect,
         "varname": var, "parameter_enable": 1 if param else 0}
    if param:
        va = {"parameter_longname": param[0], "parameter_shortname": param[1],
              "parameter_type": 2, "parameter_enum": ["off", "on"], "parameter_mmax": 1.0}
        if initial is not None:
            va["parameter_initial_enable"] = 1
            va["parameter_initial"] = [float(initial)]
        b["saved_attribute_attributes"] = {"valueof": va}
    if colors: b.update(colors)
    if hidden: b["hidden"] = 1
    i = add(b)
    if param: paramdict[i] = [param[0], param[1], 0]
    return i

def panel(rect, var, hidden=0, accent=None):
    bx = {"maxclass": "panel", "numinlets": 1, "numoutlets": 0, "patching_rect": prect(100, 60),
          "presentation": 1, "presentation_rect": rect, "background": 1, "varname": var,
          "bgcolor": [0.15, 0.15, 0.15, 1.0], "border": 1, "rounded": 6,
          "bordercolor": [0.27, 0.27, 0.27, 1.0]}   # Live-like: neutral frames, colour only in titles
    if hidden: bx["hidden"] = 1
    return add(bx)

def pwidget(maxclass, p, rect, var, hidden, extra=None):
    """live.numbox / live.menu / live.tab carrying a parameter from a params.py tuple"""
    v, ln, sn, sec, t, mn, mx, d, us, un, ex, roll, gp = p
    va = {"parameter_longname": ln, "parameter_shortname": sn, "parameter_mmin": float(mn),
          "parameter_mmax": float(mx), "parameter_initial_enable": 1, "parameter_initial": [float(d)]}
    if t == "e":
        va["parameter_type"] = 2; va["parameter_enum"] = un; va["parameter_mmax"] = float(len(un) - 1)
    else:
        va["parameter_type"] = 0 if t == "f" else 1
        va["parameter_unitstyle"] = us
        if us == 9: va["parameter_units"] = un
    if ex != 1.0: va["parameter_exponent"] = ex
    no = {"live.numbox": 2, "live.menu": 3, "live.tab": 3}[maxclass]
    b = {"maxclass": maxclass, "numinlets": 1, "numoutlets": no, "outlettype": ["", "float", ""][:no],
         "parameter_enable": 1, "patching_rect": prect(rect[2], rect[3]), "presentation": 1,
         "presentation_rect": rect, "varname": var, "saved_attribute_attributes": {"valueof": va}}
    if extra: b.update(extra)
    if hidden: b["hidden"] = 1
    i = add(b)
    paramdict[i] = [ln, sn, 0]
    return i

def on_press(btn, target, message):
    s = obj("sel 0", 2, 2, ["bang", ""])
    m = msg(message)
    connect(btn, 0, s, 0)
    connect(s, 1, m, 0)
    connect(m, 0, target, 0)

# ------------------------------------------------------------------ gen~
gboxes = [
    {"box": {"id": "obj-1", "maxclass": "codebox", "code": GEN, "fontface": 0, "fontname": "<Monospaced>",
             "fontsize": 12.0, "numinlets": 2, "numoutlets": 26, "outlettype": [""] * 26,
             "patching_rect": [20.0, 60.0, 900.0, 700.0]}},
    {"box": {"id": "obj-2", "maxclass": "newobj", "text": "in 1", "numinlets": 0, "numoutlets": 1,
             "outlettype": [""], "patching_rect": [20.0, 20.0, 30.0, 22.0]}},
    {"box": {"id": "obj-3", "maxclass": "newobj", "text": "in 2", "numinlets": 0, "numoutlets": 1,
             "outlettype": [""], "patching_rect": [80.0, 20.0, 30.0, 22.0]}},
]
glines = [{"patchline": {"source": ["obj-2", 0], "destination": ["obj-1", 0]}},
          {"patchline": {"source": ["obj-3", 0], "destination": ["obj-1", 1]}}]
for k in range(26):
    oid = "obj-%d" % (10 + k)
    gboxes.append({"box": {"id": oid, "maxclass": "newobj", "text": "out %d" % (k + 1), "numinlets": 1,
                           "numoutlets": 0, "patching_rect": [20.0 + 60 * k, 780.0, 40.0, 22.0]}})
    glines.append({"patchline": {"source": ["obj-1", k], "destination": [oid, 0]}})
genpatch = {"fileversion": 1, "appversion": APPV, "classnamespace": "dsp.gen",
            "rect": [100.0, 100.0, 1000.0, 860.0], "bglocked": 0, "openinpresentation": 0,
            "default_fontsize": 12.0, "default_fontface": 0, "default_fontname": "Arial Bold",
            "gridonopen": 1, "gridsize": [15.0, 15.0], "gridsnaponopen": 1, "objectsnaponopen": 1,
            "statusbarvisible": 2, "toolbarvisible": 1, "boxanimatetime": 200,
            "enablehscroll": 1, "enablevscroll": 1, "devicewidth": 0.0, "description": "",
            "digest": "", "tags": "", "style": "", "subpatcher_template": "",
            "boxes": gboxes, "lines": glines}
GENID = add({"maxclass": "newobj", "text": "gen~", "numinlets": 2, "numoutlets": 26,
             "outlettype": ["signal"] * 26, "patching_rect": [600.0, 600.0, 300.0, 22.0],
             "patcher": genpatch})

# ------------------------------------------------------------------ audio + sync
# main out 1/2 + separate outputs 3/4 kick, 5/6 sub, 7/8 chord, 9/10 echo+room, 11/12 hats, 13/14 hiss
plugout = obj("plugout~ 1 2 3 4 5 6 7 8 9 10 11 12 13 14", 14, 0, [])
connect(GENID, 0, plugout, 0)
connect(GENID, 1, plugout, 1)
for k in range(12):
    connect(GENID, 14 + k, plugout, 2 + k)
phas = obj("phasor~ 4n @lock 1", 2, 1, ["signal"])
connect(phas, 0, GENID, 0)
# 64-bar phasor (480 ticks per beat x 256 beats): where we are in the song, for the bar position
phas64 = obj("phasor~ 122880 ticks @lock 1", 2, 1, ["signal"])
connect(phas64, 0, GENID, 1)

thisdev = obj("live.thisdevice", 1, 3, ["bang", "int", "int"])
tdev = obj("t b b b", 1, 3, ["bang", "bang", "bang"])
connect(thisdev, 0, tdev, 0)
# live.thisdevice bangs once the device is loaded and Live has restored its parameters (incl. the pattern):
# everything that must wait for the stored state hangs off the trigger's left outlet (fires last)
loaded = tdev
poll = obj("metro 10", 2, 1, ["bang"])   # only Play/Stop and tempo; plugsync~ outputs go through [change]
connect(tdev, 1, poll, 0)
sync = obj("plugsync~", 1, 9, ["int", "int", "int", "float", "list", "float", "float", "int", "int"])
connect(poll, 0, sync, 0)

playchg = obj("change", 1, 3, ["", "int", "int"])
connect(sync, 0, playchg, 0)
pplay = obj("prepend p_play", 1, 1)
connect(playchg, 0, pplay, 0); connect(pplay, 0, GENID, 0)
spbchg = obj("change", 1, 3, ["", "int", "int"])
connect(sync, 5, spbchg, 0)
pspb = obj("prepend p_spb", 1, 1)
connect(spbchg, 0, pspb, 0); connect(pspb, 0, GENID, 0)

# ------------------------------------------------------------------ left column (always visible)
comment("NACHTBUS", [4.0, 1.0, 70.0, 15.0], size=11.0, color=TEAL)
from params import VERSION
comment(VERSION, [4.0, 16.0, 64.0, 10.0], size=8.0, bold=False, color=[0.557, 0.557, 0.557, 1.0])
tab = add({"maxclass": "live.tab", "num_lines_patching": 7, "num_lines_presentation": 7,
           "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"], "parameter_enable": 1,
           "patching_rect": prect(64, 96), "presentation": 1, "presentation_rect": [4.0, 27.0, 64.0, 88.0],
           "varname": "pagetab",
           "saved_attribute_attributes": {"valueof": {"parameter_longname": "Page", "parameter_shortname": "Page",
               "parameter_type": 2, "parameter_enum": ["SEQ", "KICK", "SUB", "CHORD", "HATS", "FX", "MASTER"], "parameter_mmax": 6.0,
               "parameter_initial_enable": 1, "parameter_initial": [0.0], "parameter_invisible": 1}}})
paramdict[tab] = ["Page", "Page", 0]

engine = obj("js nb_engine.js", 1, 1)
ppage = obj("prepend page", 1, 1)
connect(tab, 0, ppage, 0); connect(ppage, 0, engine, 0)
mready = msg("ready")
connect(loaded, 0, mready, 0); connect(mready, 0, engine, 0)
mreadm = msg("readmutes"); connect(loaded, 0, mreadm, 0); connect(mreadm, 0, engine, 0)

# sequencer jsui
seq = add({"maxclass": "jsui", "filename": "nb_seq.js", "numinlets": 1, "numoutlets": 6,
           "outlettype": ["", "", "", "", "", ""], "parameter_enable": 0, "patching_rect": prect(640, 151),
           "presentation": 1, "presentation_rect": [160.0, 6.0, 640.0, 151.0], "varname": "pg0_seq"})
connect(seq, 0, GENID, 0)
# A pattr is a newobj: Max keeps its Parameter Mode in saved_object_attributes (not as a box attribute like
# the live.* UI objects). Without that, Max never enables Parameter Mode and Live never stores the value.
pat = obj("pattr nb_pattern", 1, 3, ["", "", ""], varname="nb_pattern",
          saved_object_attributes={"parameter_enable": 1, "type": "symbol"},
          saved_attribute_attributes={"valueof": {"parameter_longname": "Pattern Data", "parameter_shortname": "Pattern",
                                                  "parameter_type": 3, "parameter_invisible": 1,
                                                  "parameter_initial_enable": 0}})
paramdict[pat] = ["Pattern Data", "Pattern", 0]
# The grid writes the pattern (one text) into the pattr; Live stores the pattr value in the Set.
# When Live restores the device, the pattr sends the text back to the grid.
connect(seq, 5, pat, 0); connect(pat, 0, seq, 0)
mready2 = msg("ready_in")
connect(loaded, 0, mready2, 0); connect(mready2, 0, seq, 0)
connect(seq, 2, engine, 0)  # INIT -> initall
connect(tdev, 2, seq, 0)  # bang -> push full state to gen~

roll_b = text_btn("ROLL", [4.0, 119.0, 64.0, 20.0], "btn_roll", 0, ("Roll", "ROLL"))
back_b = text_btn("BACK", [4.0, 142.0, 31.0, 20.0], "btn_back", 0, ("Back", "BACK"))
init_b = text_btn("INIT", [37.0, 142.0, 31.0, 20.0], "btn_init", 0, ("Init", "INIT"))
on_press(roll_b, seq, "roll"); on_press(back_b, seq, "back"); on_press(init_b, seq, "init")

# ------------------------------------------------------------------ SEQ page
mute_ids, die_ids = [], []
MUTECOL = {"bgcolor": [0.953, 0.694, 0.4, 1.0], "activebgcolor": [0.953, 0.694, 0.4, 1.0],
           "bgoncolor": [0.16, 0.16, 0.16, 1.0], "activebgoncolor": [0.16, 0.16, 0.16, 1.0],
           "textcolor": [0.07, 0.07, 0.07, 1.0], "activetextcolor": [0.07, 0.07, 0.07, 1.0],
           "textoncolor": [0.447, 0.447, 0.447, 1.0], "activetextoncolor": [0.447, 0.447, 0.447, 1.0]}
for i, name in enumerate(LANES):
    y = 6.0 + 22 * i
    pname = name.title().replace("Cls Hat", "Closed Hat")
    m = text_btn(name, [76.0, y, 52.0, 19.0], "lane_mute%d" % i, 1, ("Mute " + pname, "M " + name.split()[0].title()),
                 colors=MUTECOL, initial=0)
    pm = obj("prepend mute %d" % i, 1, 1)
    connect(m, 0, pm, 0); connect(pm, 0, seq, 0)
    pme = obj("prepend lanemute %d" % i, 1, 1)
    connect(m, 0, pme, 0); connect(pme, 0, engine, 0)
    d = text_btn("RND", [130.0, y, 26.0, 19.0], "lane_die%d" % i, 0, ("Dice " + pname, "D " + name.split()[0].title()))
    on_press(d, seq, "die %d" % i)
    mute_ids.append(m); die_ids.append(d)

# SEQ right panel: pattern slots, export, dub throw, humanize
panel([803.0, 1.0, 98.0, 165.0], "pg0_panelpat", accent=[0.8, 0.8, 0.8, 0.8])
comment("PATTERN", [806.0, 3.0, 60.0, 15.0], var="pg0_tpat", color=[0.8, 0.8, 0.8, 1.0])
slots = pwidget("live.tab", ("slot", "Pattern Slot", "Pattern", 0, "e", 0, 7, 0, None,
                ["A", "B", "C", "D", "E", "F", "G", "H"], 1.0, None, None), [806.0, 19.0, 92.0, 36.0], "pg0_slots", 0,
                {"num_lines_patching": 2, "num_lines_presentation": 2})
pslot = obj("prepend slot", 1, 1)
connect(slots, 0, pslot, 0); connect(pslot, 0, seq, 0)
connect(seq, 3, slots, 0)   # "set n" back to the tab when the jsui switches / loads
exp_b = text_btn("> MIDI CLIP", [806.0, 59.0, 92.0, 18.0], "pg0_export", 0, None)
on_press(exp_b, seq, "exportclip")
throw = text_btn("DUB THROW", [806.0, 79.0, 92.0, 18.0], "pg0_throw", 1, ("Dub Throw", "Throw"), initial=0)
pth = obj("prepend p_throw", 1, 1)
connect(throw, 0, pth, 0); connect(pth, 0, GENID, 0)
hum = dial(("humanize", "Humanize", "Humanize", 0, "f", 0, 100, 0, 5, None, 1.0, None, "p_hum"),
           [806.0, 118.0, 44.0, 46.0], "pg0_humanize", hidden=0)
# Chord Density: how many chord stabs ROLL / RND makes per bar (read by nb_seq.js when it dices)
chdens = dial(("chdens", "Chord Density", "Density", 0, "f", 0, 100, 40, 5, None, 1.0, None, None),
              [852.0, 118.0, 44.0, 46.0], "pg0_chdens", hidden=0)
phum = obj("prepend p_hum", 1, 1)
connect(hum, 0, phum, 0); connect(phum, 0, GENID, 0)

# ------------------------------------------------------------------ instrument pages (KICK, SUB, CHORD, HATS, FX)
# every page has the same layout: SOUND knobs (left, 5x2 grid), SYNTH module (middle, same 8-slot template
# on every page: row 1 Pitch/Shape/Colour/Drive, row 2 Attack/Env/Tone/Space) and a big display (right).
from params import INSTR_TABS, TAB_BASIC, instr_var
PBYVAR = dict((p[0], p) for p in ENGINE + [SUBDEC, SCALE, VOICING])
follow = obj("js nb_follow.js %s 24 43" % instr_var("sub_note"), 1, 0, [])
mready3 = msg("ready")
connect(loaded, 0, mready3, 0); connect(mready3, 0, follow, 0)
voice_peaks = []
MODCOL = [[0.925, 0.357, 0.314, 1.0], [0.278, 0.412, 0.694, 1.0], [0.725, 0.863, 0.914, 1.0],
          [0.388, 0.843, 0.365, 1.0], [0.345, 0.753, 0.816, 1.0]]
DIM = [0.6, 0.6, 0.6, 1.0]
XB, XS, XV = 160.0, 407.0, 575.0
for t, title in enumerate(INSTR_TABS):
    pg = "pg%d_" % (t + 1)
    col = MODCOL[t]
    panel([XB - 3, 1.0, 744.0, 165.0], pg + "panel", hidden=1, accent=col[:3] + [0.8])
    comment(title, [XB, 3.0, 80.0, 15.0], var=pg + "title", size=11.0, color=col, hidden=1)
    for k, (lab, cmd) in enumerate((("RND", "die"), ("BACK", "back"), ("INIT", "init"))):
        b = text_btn(lab, [XB + 86 + k * 31, 4.0, 29.0, 15.0], pg + cmd, 0, None, hidden=1)
        on_press(b, engine, "%s %d" % (cmd, t))
    comment("SOUND", [XB, 19.0, 60.0, 13.0], var=pg + "tsound", size=8.0, color=DIM, hidden=1)
    if t < 4:
        offtxt = ["KICK", "SUB", "CHORD", "HATS"][t] + " OFF: grey knobs = internal sound only" + \
                 (" (Key, Scale, Voicing still work)" if t == 2 else (" (Swing still works)" if t == 3 else
                  (" (Sub Note, SUB=KEY, RND MELODY still work)" if t == 1 else "")))
        comment(offtxt, [XB + 186, 4.0, 420.0, 15.0], var=pg + "offnote", size=9.0,
                color=[0.8, 0.8, 0.8, 1.0], hidden=1)
    comment("SYNTH", [XS, 19.0, 60.0, 13.0], var=pg + "tsynth", size=8.0, color=DIM, hidden=1)
    vbang = obj("t b", 1, 1, ["bang"])     # any knob on this page moved: redraw the display once
    for j, v in enumerate(TAB_BASIC[t]):
        p = PBYVAR[v]
        r, c = divmod(j, 5)
        di = dial(p, [XB + c * 47, 32.0 + r * 66, 44.0, 48.0], pg + v, hidden=1)
        connect(di, 0, vbang, 0)
        pp = obj("prepend " + p[12], 1, 1)
        connect(di, 0, pp, 0); connect(pp, 0, GENID, 0)
        if v == "root":
            pk = obj("prepend keychg", 1, 1)
            connect(di, 0, pk, 0); connect(pk, 0, follow, 0)
        if v == "hiss":
            ph = obj("prepend hissdial", 1, 1)
            connect(di, 0, ph, 0); connect(ph, 0, seq, 0)
            connect(seq, 1, di, 0)
    if t == 1:
        fol = text_btn("SUB=KEY", [XB, 104.0, 60.0, 18.0], pg + "subfollow", 1, ("Sub Follows Key", "Sub=Key"),
                       hidden=1, initial=1)
        pfol = obj("prepend followmode", 1, 1)
        connect(fol, 0, pfol, 0); connect(pfol, 0, follow, 0)
        # RND MELODY: when on, RND / ROLL on the SUB lane make a bass melody (+4, -3 ...); off = root only
        text_btn("RND MELODY", [XB, 126.0, 96.0, 18.0], pg + "submel", 1, ("Sub Rnd Melody", "Sub Mel"),
                 hidden=1, initial=1)
    ps = [p for p in SYNTH if p[3] == 4 + t]
    assert len(ps) == 8, title
    for j, p in enumerate(ps):
        r, c = divmod(j, 4)
        di = dial(p, [XS + c * 39, 32.0 + r * 66, 38.0, 48.0], pg + p[0], hidden=1)
        connect(di, 0, vbang, 0)
        pp = obj("prepend " + p[12], 1, 1)
        connect(di, 0, pp, 0); connect(pp, 0, GENID, 0)
    # display: curve from the knobs + live trace of this voice (stem outlets kick/sub/chord/hats/fx)
    view = add({"maxclass": "jsui", "filename": "nb_view.js", "jsarguments": [t], "numinlets": 1, "numoutlets": 0,
                "parameter_enable": 0, "patching_rect": prect(320, 142), "presentation": 1,
                "presentation_rect": [XV, 20.0, 320.0, 142.0], "varname": pg + "view", "hidden": 1})
    pa = obj("peakamp~ 30", 2, 1, ["float"])
    connect(GENID, [14, 16, 18, 22, 20][t], pa, 0)
    connect(vbang, 0, view, 0)
    # the live trace only flows while Live plays AND this page is shown (see "display feeds" below)
    vg = obj("gate 1 0", 2, 1, [""])
    voice_peaks.append((pa, vg, t + 1))
    pl = obj("prepend lvl", 1, 1)
    connect(pa, 0, vg, 1); connect(vg, 0, pl, 0); connect(pl, 0, view, 0)

# ------------------------------------------------------------------ MASTER page
panel([73.0, 1.0, 234.0, 165.0], "pg6_panelmix", hidden=1)
panel([309.0, 1.0, 191.0, 165.0], "pg6_panelbus", hidden=1)
panel([501.0, 1.0, 312.0, 165.0], "pg6_paneldisp", hidden=1, accent=[0.6, 0.6, 0.6, 0.4])
comment("MIX", [76.0, 3.0, 60.0, 15.0], var="pg6_tmix", color=TEAL, hidden=1)
for j, p in enumerate(MIX):
    r, c = divmod(j, 4)
    di = dial(p, [76.0 + c * 47, 24.0 + r * 70, 44.0, 48.0], "pg6_" + p[0], hidden=1)
    pp = obj("prepend " + p[12], 1, 1)
    connect(di, 0, pp, 0); connect(pp, 0, GENID, 0)
lim = text_btn("LIMIT", [264.0, 40.0, 40.0, 18.0], "pg6_limit", 1, ("Limiter", "LIMIT"), hidden=1,
               initial=1)
stems = text_btn("STEMS", [264.0, 112.0, 40.0, 18.0], "pg6_stems", 1, ("Stems Only", "STEMS"), hidden=1,
                 initial=0)
pst = obj("prepend p_stems", 1, 1)
connect(stems, 0, pst, 0); connect(pst, 0, GENID, 0)
plim = obj("prepend p_limit", 1, 1)
connect(lim, 0, plim, 0); connect(plim, 0, GENID, 0)
comment("MASTER BUS", [312.0, 3.0, 120.0, 15.0], var="pg6_tbus", color=TEAL, hidden=1)
for j, p in enumerate(BUS):
    r, c = divmod(j, 4)
    di = dial(p, [312.0 + c * 47, 24.0 + r * 70, 44.0, 48.0], "pg6_" + p[0], hidden=1)
    pp = obj("prepend " + p[12], 1, 1)
    connect(di, 0, pp, 0); connect(pp, 0, GENID, 0)

spec = add({"maxclass": "spectroscope~", "numinlets": 2, "numoutlets": 1, "outlettype": [""],
            "patching_rect": prect(250, 76), "presentation": 1, "presentation_rect": [504.0, 4.0, 214.0, 76.0],
            "logfreq": 1, "logamp": 1, "domain": [20.0, 20000.0], "range": [-90.0, 0.0],
            "bgcolor": [0.068, 0.068, 0.068, 1.0], "fgcolor": TEAL, "varname": "pg6_spectrum", "hidden": 1})
connect(GENID, 4, spec, 0)
scope = add({"maxclass": "scope~", "numinlets": 2, "numoutlets": 0, "patching_rect": prect(88, 76),
             "presentation": 1, "presentation_rect": [722.0, 4.0, 88.0, 76.0], "calccount": 32,
             "range": [-0.6, 0.6], "bgcolor": [0.068, 0.068, 0.068, 1.0], "fgcolor": TEAL,
             "gridcolor": [0.2, 0.2, 0.2, 1.0], "varname": "pg6_stereo", "hidden": 1})
connect(GENID, 2, scope, 0); connect(GENID, 3, scope, 1)
meters = add({"maxclass": "jsui", "filename": "nb_meters.js", "numinlets": 1, "numoutlets": 0,
              "parameter_enable": 0, "patching_rect": prect(306, 78), "presentation": 1,
              "presentation_rect": [504.0, 84.0, 306.0, 78.0], "varname": "pg6_meters", "hidden": 1})
meter_snaps = []
for k in range(4):
    sn = obj("snapshot~ 40", 2, 1, ["float"]); meter_snaps.append(sn)
    pb = obj("prepend band %d" % k, 1, 1)
    connect(GENID, 5 + k, sn, 0); connect(sn, 0, pb, 0); connect(pb, 0, meters, 0)
for outl, name, ms in ((9, "grval", 80), (10, "lufsval", 100), (11, "peakval", 80)):
    sn = obj("snapshot~ %d" % ms, 2, 1, ["float"]); meter_snaps.append(sn)
    pv = obj("prepend " + name, 1, 1)
    connect(GENID, outl, sn, 0); connect(sn, 0, pv, 0); connect(pv, 0, meters, 0)

# ------------------------------------------------------------------ dancer + transport display feeds
dancer = add({"maxclass": "jsui", "filename": "nb_dancer.js", "numinlets": 1, "numoutlets": 0,
              "parameter_enable": 0, "patching_rect": prect(104, 158), "presentation": 1,
              "presentation_rect": [904.0, 4.0, 104.0, 158.0], "varname": "dancer"})
snpos = obj("snapshot~ 20", 2, 1, ["float"])
connect(GENID, 12, snpos, 0)
ptick = obj("prepend tick", 1, 1); ptp = obj("prepend tickpos", 1, 1)
connect(snpos, 0, ptick, 0); connect(ptick, 0, seq, 0)
connect(snpos, 0, ptp, 0); connect(ptp, 0, dancer, 0)
snk = obj("snapshot~ 20", 2, 1, ["float"])
pk = obj("prepend kickenv", 1, 1)
connect(GENID, 13, snk, 0); connect(snk, 0, pk, 0); connect(pk, 0, dancer, 0)
# dancer reacts to each voice, pattern switches, ROLL and dub throw
dgates = []
for m, (pa, vg, pgn) in enumerate(voice_peaks):
    dg = obj("gate 1 0", 2, 1, [""]); dgates.append(dg)
    pv = obj("prepend v %d" % m, 1, 1)
    connect(pa, 0, dg, 1); connect(dg, 0, pv, 0); connect(pv, 0, dancer, 0)
connect(seq, 3, dancer, 0)
on_press(roll_b, dancer, "shuffle")
pthr = obj("prepend throwon", 1, 1)
connect(throw, 0, pthr, 0); connect(pthr, 0, dancer, 0)
pps1 = obj("prepend playstate", 1, 1)
connect(playchg, 0, pps1, 0); connect(pps1, 0, seq, 0); connect(pps1, 0, dancer, 0)

# ------------------------------------------------------------------ display feeds: only while they show something
# Every message into a jsui runs on Max's main thread, which all Max for Live devices share (and which sends their
# commands to Live). So the playhead, the dancer's levels, the meters and the sound displays only get values while
# Live plays (and 2 s after Stop, so they come to rest), the meters only on MASTER and each display only on its page.
pstore = obj("i", 2, 1, ["int"]); connect(playchg, 0, pstore, 1); connect(loaded, 0, pstore, 0)
lsel = obj("sel 1", 2, 2, ["bang", ""]); connect(playchg, 0, lsel, 0); connect(pstore, 0, lsel, 0)
lon = obj("t 1 b", 1, 2, ["int", "bang"]); connect(lsel, 0, lon, 0)
dstop = msg("stop"); ldly = obj("delay 2000", 2, 1, ["bang"])
connect(lon, 1, dstop, 0); connect(dstop, 0, ldly, 0)
loffb = obj("t b", 1, 1, ["bang"]); connect(lsel, 1, loffb, 0); connect(loffb, 0, ldly, 0)
loff = msg("0"); connect(ldly, 0, loff, 0)
live = obj("t i i i", 1, 3, ["int", "int", "int"]); connect(lon, 0, live, 0); connect(loff, 0, live, 0)
# playhead + kick envelope (snapshot~ start / stop)
ssel = obj("sel 0 1", 3, 3, ["bang", "bang", ""]); connect(live, 2, ssel, 0)
mstp = msg("stop"); mstt = msg("start")
connect(ssel, 0, mstp, 0); connect(ssel, 1, mstt, 0)
for sn_ in (snpos, snk):
    connect(mstp, 0, sn_, 0); connect(mstt, 0, sn_, 0)
# dancer levels
for dg in dgates: connect(live, 1, dg, 0)
# meters (MASTER page) and the five sound displays (their own page)
pk2 = obj("pak 0 0", 2, 1, [""]); connect(live, 0, pk2, 0); connect(tab, 0, pk2, 1)
mex = obj("expr $i1 && ($i2 == 6)", 2, 1, [""]); connect(pk2, 0, mex, 0)
msel = obj("sel 0 1", 3, 3, ["bang", "bang", ""]); connect(mex, 0, msel, 0)
mstp2 = msg("stop"); mstt2 = msg("start")
connect(msel, 0, mstp2, 0); connect(msel, 1, mstt2, 0)
for sn_ in meter_snaps:
    connect(mstp2, 0, sn_, 0); connect(mstt2, 0, sn_, 0)
for (pa, vg, pgn) in voice_peaks:
    vex = obj("expr $i1 && ($i2 == %d)" % pgn, 2, 1, [""]); connect(pk2, 0, vex, 0); connect(vex, 0, vg, 0)

# ------------------------------------------------------------------ Push banks
banks = [
    ("MIX", ["Kick Level", "Sub Level", "Chord Level", "Echo Return", "Room Return", "Hats Level", "Master Level", "Limiter Ceiling"]),
    ("PERFORM", ["Filter Cutoff", "Filter LFO Depth", "Filter Resonance", "Echo Feedback", "Room Decay", "Duck Amount", "Swing", "Hiss Level"]),
    ("KICK/SUB", [p[1] for p in ENGINE if p[3] == 0]),
    ("CHORD/FILTER", [p[1] for p in ENGINE if p[3] == 1]),
    ("ECHO/ROOM", [p[1] for p in ENGINE if p[3] == 2]),
    ("HATS", [p[1] for p in ENGINE if p[3] == 3]),
    ("MASTER", [p[1] for p in BUS]),
    ("LANE DICE", ["Dice Kick", "Dice Sub", "Dice Chord", "Dice Pitch", "Dice Open Hat", "Dice Closed Hat", "Dice Hiss", "Roll"]),
    ("GROOVE", ["Pattern Slot", "Dub Throw", "Humanize", "Swing", "Chord Density", "Scale", "Key", "Chord Voicing"]),
] + [("SYN " + t.split(" ")[0], [p[1] for p in SYNTH if p[3] == 4 + m]) for m, t in enumerate(SYNTH_MODULES)] + [
    ("MUTES", ["Mute Kick", "Mute Sub", "Mute Chord", "Mute Pitch", "Mute Open Hat", "Mute Closed Hat", "Mute Hiss", "Stems Only"]),
]
allnames = set(v[0] for v in paramdict.values())
for name, plist in banks:
    for pn in plist:
        assert pn in allnames, pn
pb = {}
for i, (name, plist) in enumerate(banks):
    pb[str(i)] = {"index": i, "name": name, "parameters": plist}
params = dict(paramdict)
params["parameterbanks"] = pb
params["inherited_shortname"] = 1

# ------------------------------------------------------------------ LINK: NACHTBUS MIDI can follow this device
# Global send/receive names are shared by all Max devices in the Live Set. Every message carries this
# device's link bus (0-7 = BUS A-H) in front, so a NACHTBUS MIDI only follows the NACHTBUS on its own bus.
LINKBUSNAMES = ["BUS " + c for c in "ABCDEFGH"]
busmenu = pwidget("live.menu", ("linkbus", "Link Bus", "Bus", 0, "e", 0, 7, 0, None, LINKBUSNAMES, 1.0, None, None),
                  [806.0, 100.0, 92.0, 15.0], "pg0_linkbus", 0)
slink = obj("s nachtbus_link", 1, 0, [])
pbus = obj("prepend 0", 1, 1); connect(pbus, 0, slink, 0)
connect(seq, 4, pbus, 0)
link_dials = {}
for b in boxes:
    bx = b["box"]
    for name in ("root", "scale", "swing", "voicing", "sub_note"):
        if bx.get("varname") == instr_var(name): link_dials[name] = bx["id"]
link_dials["humanize"] = hum
for name, did in link_dials.items():
    pl_ = obj("prepend link%s" % name, 1, 1)
    connect(did, 0, pl_, 0); connect(pl_, 0, pbus, 0)
# a request from a NACHTBUS MIDI ("<bus>") is answered only when it is for this device's bus
rreq = obj("r nachtbus_linkreq", 0, 1)
reqeq = obj("==", 2, 1, ["int"]); connect(rreq, 0, reqeq, 0)
reqsel = obj("sel 1", 2, 2, ["bang", ""]); connect(reqeq, 0, reqsel, 0)
treq = obj("t b b b b b b b", 1, 7, ["bang"] * 7)
connect(reqsel, 0, treq, 0)
mdump = msg("linkdump"); connect(treq, 0, mdump, 0); connect(mdump, 0, seq, 0)
for k, did in enumerate(link_dials.values()):
    connect(treq, 1 + k, did, 0)
# bus changed (or restored at load): set the prefix and the request filter, then send everything on the new bus
tbus = obj("t b i i", 1, 3, ["bang", "int", "int"]); connect(busmenu, 0, tbus, 0)
pset = obj("prepend set", 1, 1); connect(tbus, 2, pset, 0); connect(pset, 0, pbus, 0)
connect(tbus, 1, reqeq, 1)
# OVERSTAP NEXT: "<bus> <slot>" on overstap_next = switch to that pattern slot, only for this device's bus.
# Same as clicking the slot tab: while Live plays it switches at the end of the bar.
rnext = obj("r overstap_next", 0, 1)
unext = obj("unpack 0 0", 1, 2, ["int", "int"]); connect(rnext, 0, unext, 0)
inext = obj("i", 2, 1, ["int"]); connect(unext, 1, inext, 1)          # slot first (right to left)
eqnext = obj("==", 2, 1, ["int"]); connect(unext, 0, eqnext, 0)
selnext = obj("sel 1", 2, 2, ["bang", ""]); connect(eqnext, 0, selnext, 0); connect(selnext, 0, inext, 0)
connect(tbus, 1, eqnext, 1)
tnext = obj("t i i", 1, 2, ["int", "int"]); connect(inext, 0, tnext, 0)
psetslot = obj("prepend set", 1, 1); connect(tnext, 1, psetslot, 0); connect(psetslot, 0, slots, 0)   # tab shows it, no output
connect(tnext, 0, pslot, 0)                                                                            # slot <n> to the grid
connect(tbus, 0, treq, 0)
connect(loaded, 0, busmenu, 0)

# ------------------------------------------------------------------ lane strip stays visible on every page:
# shift the MASTER page right so it starts next to it (like the SEQ grid and the instrument pages)
PAGE_SHIFT = 84.0
for b in boxes:
    bx = b["box"]
    v = bx.get("varname", "")
    if bx.get("presentation") and len(v) > 3 and v[:2] == "pg" and v[2] == "6":
        bx["presentation_rect"][0] += PAGE_SHIFT

# ------------------------------------------------------------------ patcher
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, 1012.0, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 500, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": 1012.0, "description": "NACHTBUS - dub techno groove box", "digest": "", "tags": "",
    "style": "", "subpatcher_template": "", "assistshowspatchername": 0,
    "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [
        {"name": "nb_seq.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "nb_engine.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "nb_dancer.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "nb_meters.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "nb_follow.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "nb_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1768515945, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}

data = json.dumps(patcher, indent=1).encode("utf-8") + b"\n\x00"
out = sys.argv[1]
with open(out, "wb") as f:
    f.write(b"ampf" + struct.pack("<I", 4) + b"iiii")
    f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
    f.write(b"ptch" + struct.pack("<I", len(data)))
    f.write(data)
with open(os.path.join(HERE, os.path.basename(out).replace(".amxd", ".maxpat")), "wb") as f:
    f.write(json.dumps(patcher, indent=1).encode("utf-8"))
print("boxes", len(boxes), "lines", len(lines), "params", len(paramdict))
