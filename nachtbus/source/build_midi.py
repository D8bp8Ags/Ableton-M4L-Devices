import os
HERE = os.path.dirname(os.path.abspath(__file__))
import json, struct, sys
src = open(os.path.join(HERE, "build_amxd.py")).read()
helpers = src[:src.find("# ------------------------------------------------------------------ gen~")]
helpers = helpers.replace('GEN = open(os.path.join(HERE, "nachtbus.genexpr")).read()',
                          'GEN = open(os.path.join(HERE, "nachtbus_midi.genexpr")).read()')
exec(helpers)
NOUT = 22

# gen~
gboxes = [
    {"box": {"id": "obj-1", "maxclass": "codebox", "code": GEN, "fontface": 0, "fontname": "<Monospaced>",
             "fontsize": 12.0, "numinlets": 2, "numoutlets": NOUT, "outlettype": [""] * NOUT,
             "patching_rect": [20.0, 60.0, 900.0, 700.0]}},
    {"box": {"id": "obj-2", "maxclass": "newobj", "text": "in 1", "numinlets": 0, "numoutlets": 1,
             "outlettype": [""], "patching_rect": [20.0, 20.0, 30.0, 22.0]}},
    {"box": {"id": "obj-3", "maxclass": "newobj", "text": "in 2", "numinlets": 0, "numoutlets": 1,
             "outlettype": [""], "patching_rect": [80.0, 20.0, 30.0, 22.0]}}]
glines = [{"patchline": {"source": ["obj-2", 0], "destination": ["obj-1", 0]}},
          {"patchline": {"source": ["obj-3", 0], "destination": ["obj-1", 1]}}]
for k in range(NOUT):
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
GENID = add({"maxclass": "newobj", "text": "gen~", "numinlets": 2, "numoutlets": NOUT,
             "outlettype": ["signal"] * NOUT, "patching_rect": [600.0, 600.0, 300.0, 22.0], "patcher": genpatch})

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
pplay = obj("prepend p_play", 1, 1); connect(playchg, 0, pplay, 0); connect(pplay, 0, GENID, 0)
spbchg = obj("change", 1, 3, ["", "int", "int"]); connect(sync, 5, spbchg, 0)
pspb = obj("prepend p_spb", 1, 1); connect(spbchg, 0, pspb, 0); connect(pspb, 0, GENID, 0)

# MIDI thru + out
midiin = obj("midiin", 1, 1, ["int"])
midiout = obj("midiout", 1, 0, [])
connect(midiin, 0, midiout, 0)

comment("NB MIDI", [4.0, 1.0, 70.0, 15.0], size=11.0, color=TEAL)
from params import VERSION
comment(VERSION, [4.0, 16.0, 64.0, 10.0], size=8.0, bold=False, color=[0.557, 0.557, 0.557, 1.0])
seq = add({"maxclass": "jsui", "filename": "nb_seq.js", "jsarguments": ["midi"], "numinlets": 1, "numoutlets": 6,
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
mready2 = msg("ready_in"); connect(loaded, 0, mready2, 0); connect(mready2, 0, seq, 0)
connect(tdev, 2, seq, 0)

die_btns = []
roll_b = text_btn("ROLL", [4.0, 27.0, 64.0, 37.0], "btn_roll", 0, ("Roll", "ROLL"))
back_b = text_btn("BACK", [4.0, 70.0, 64.0, 40.0], "btn_back", 0, ("Back", "BACK"))
init_b = text_btn("INIT", [4.0, 116.0, 64.0, 40.0], "btn_init", 0, ("Init", "INIT"))
on_press(roll_b, seq, "roll"); on_press(back_b, seq, "back"); on_press(init_b, seq, "init")

MUTECOL = {"bgcolor": [0.953, 0.694, 0.4, 1.0], "activebgcolor": [0.953, 0.694, 0.4, 1.0],
           "bgoncolor": [0.16, 0.16, 0.16, 1.0], "activebgoncolor": [0.16, 0.16, 0.16, 1.0],
           "textcolor": [0.07, 0.07, 0.07, 1.0], "activetextcolor": [0.07, 0.07, 0.07, 1.0],
           "textoncolor": [0.447, 0.447, 0.447, 1.0], "activetextoncolor": [0.447, 0.447, 0.447, 1.0]}
LANES6 = ["KICK", "SUB", "CHORD", "PITCH", "OPEN HAT", "CLS HAT"]
CHLAB = ["ch1", "ch2", "ch3", "", "ch4", "ch5"]
for i, name in enumerate(LANES6):
    y = 6.0 + 22 * i
    pname = name.title().replace("Cls Hat", "Closed Hat")
    m = text_btn(name, [76.0, y, 52.0, 19.0], "pg0_mute%d" % i, 1, ("Mute " + pname, "M " + name.split()[0].title()),
                 colors=MUTECOL, initial=0)
    pm = obj("prepend mute %d" % i, 1, 1); connect(m, 0, pm, 0); connect(pm, 0, seq, 0)
    d = text_btn("RND", [130.0, y, 26.0, 19.0], "pg0_die%d" % i, 0, ("Dice " + pname, "D " + name.split()[0].title()))
    on_press(d, seq, "die %d" % i)
    die_btns.append(d)

# pattern panel: slots, export, humanize
panel([803.0, 1.0, 98.0, 165.0], "pg0_panelpat", accent=[0.8, 0.8, 0.8, 0.8])
comment("PATTERN", [806.0, 3.0, 60.0, 15.0], var="pg0_tpat", color=[0.8, 0.8, 0.8, 1.0])
slots = pwidget("live.tab", ("slot", "Pattern Slot", "Pattern", 0, "e", 0, 7, 0, None,
                ["A", "B", "C", "D", "E", "F", "G", "H"], 1.0, None, None), [806.0, 19.0, 92.0, 36.0], "pg0_slots", 0,
                {"num_lines_patching": 2, "num_lines_presentation": 2})
pslot = obj("prepend slot", 1, 1)
connect(slots, 0, pslot, 0); connect(pslot, 0, seq, 0)
connect(seq, 3, slots, 0)
exp_b = text_btn("> MIDI CLIP", [806.0, 59.0, 92.0, 18.0], "pg0_export", 0, None)
on_press(exp_b, seq, "exportclip")
hum = dial(("humanize", "Humanize", "Humanize", 0, "f", 0, 100, 0, 5, None, 1.0, None, "p_hum"),
           [806.0, 119.0, 44.0, 46.0], "pg0_humanize", hidden=0)
# Chord Density: how many chord stabs ROLL / RND makes per bar (read by nb_seq.js when it dices)
chdens = dial(("chdens", "Chord Density", "Density", 0, "f", 0, 100, 40, 5, None, 1.0, None, None),
              [852.0, 119.0, 44.0, 46.0], "pg0_chdens", hidden=0)
phum = obj("prepend p_hum", 1, 1)
connect(hum, 0, phum, 0); connect(phum, 0, GENID, 0)

# settings dials
# (var, long, short, type, min, max, default, unitstyle, units, gen param or None)
SET = [
    ("swing", "Swing", "Swing", "f", 50, 75, 58, 5, None, "p_swing"),
    ("gate", "Gate Length", "Gate", "f", 5, 100, 50, 5, None, "p_gate"),
    ("vel", "Drum Velocity", "Velocity", "i", 1, 127, 100, 0, None, None),
    ("root", "Key", "Key", "e", 0, 11, 2, None, ["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"], "p_root"),
    ("choct", "Chord Octave", "Chord Oct", "i", -2, 2, 0, 0, None, "p_choct"),
    ("kicknote", "Kick Note", "Kick Note", "i", 0, 127, 36, 8, None, None),
    ("subnote", "Sub Note", "Sub Note", "i", 0, 127, 38, 8, None, None),
    ("opennote", "Open Hat Note", "Open Note", "i", 0, 127, 46, 8, None, None),
    ("closednote", "Closed Hat Note", "Closed Note", "i", 0, 127, 42, 8, None, None),
]
# settings, grouped by what they belong to (colours = lane colours of the grid)
GROUPS = [  # title, x, width, accent colour
    ("GROOVE", 904.0, 52.0, [0.557, 0.557, 0.557]),
    ("KEY", 959.0, 62.0, [0.557, 0.557, 0.557]),
    ("DRUMS", 1024.0, 100.0, [0.925, 0.357, 0.314]),
    ("SUB", 1127.0, 100.0, [0.278, 0.412, 0.694]),
    ("CHORD", 1230.0, 62.0, [0.725, 0.863, 0.914]),
]
for title, gx, gw, gc in GROUPS:
    panel([gx, 1.0, gw, 165.0], "pg0_grp" + title.lower(), accent=gc + [0.8])
    comment(title, [gx + 3, 3.0, gw - 4, 14.0], var="pg0_tgrp" + title.lower(), size=9.0, color=gc + [1.0])
SETPOS = {"swing": [908, 20], "gate": [908, 92], "root": [968, 20],
          "kicknote": [1028, 20], "vel": [1076, 20], "opennote": [1028, 92], "closednote": [1076, 92],
          "subnote": [1131, 20], "choct": [1239, 20]}
def small_label(text, rect, var):
    comment(text, rect, var=var, size=8.5, bold=False, color=[0.6, 0.6, 0.6, 1.0])
small_label("Scale", [962.0, 92.0, 56.0, 13.0], "pg0_lscale")
small_label("Length", [1233.0, 68.0, 56.0, 13.0], "pg0_lchlen")
small_label("Voicing", [1233.0, 97.0, 56.0, 13.0], "pg0_lvoicing")
small_label("Octave (LINK)", [1131.0, 92.0, 92.0, 13.0], "pg0_lsuboct")
small_label("Velocity", [1131.0, 125.0, 44.0, 13.0], "pg0_lsubvel")
small_label("TIE = long notes, MEL = melody", [1131.0, 145.0, 94.0, 13.0], "pg0_lsubtie")

dials = {}
for j, (v, ln, sn, t, mn, mx, d, us, un, gp) in enumerate(SET):
    rect = [float(SETPOS[v][0]), float(SETPOS[v][1]), 44.0, 48.0]
    di = dial((v, ln, sn, 0, t, mn, mx, d, us, un, 1.0, None, gp), rect, "pg0_" + v, hidden=0)
    dials[v] = di
    if gp:
        pp = obj("prepend " + gp, 1, 1); connect(di, 0, pp, 0); connect(pp, 0, GENID, 0)

dials["subvel"] = pwidget("live.numbox", ("subvel", "Sub Velocity", "Sub Vel", 0, "i", 1, 127, 100, 0, None, 1.0, None, None),
                         [1177.0, 124.0, 46.0, 15.0], "pg0_subvel", 0)
follow = obj("js nb_follow.js pg0_subnote 0 127", 1, 0, [])
mready3 = msg("ready"); connect(loaded, 0, mready3, 0); connect(mready3, 0, follow, 0)
pkc2 = obj("prepend keychg", 1, 1); connect(dials["root"], 0, pkc2, 0)
fol = text_btn("SUB=KEY", [1177.0, 26.0, 46.0, 15.0], "pg0_subfollow", 1, ("Sub Follows Key", "Sub=Key"), initial=1)
smenu = pwidget("live.menu", SCALE, [962.0, 106.0, 56.0, 15.0], "pg0_scale", 0)
psc = obj("prepend p_scale", 1, 1)
connect(smenu, 0, psc, 0); connect(psc, 0, GENID, 0)
vmenu = pwidget("live.menu", VOICING, [1233.0, 110.0, 56.0, 15.0], "pg0_voicing", 0)
pvo = obj("prepend p_voicing", 1, 1)
connect(vmenu, 0, pvo, 0); connect(pvo, 0, GENID, 0)
pfol = obj("prepend followmode", 1, 1); connect(fol, 0, pfol, 0); connect(pfol, 0, follow, 0)

# gate length -> all makenotes
gsn = obj("snapshot~ 50", 2, 1, ["float"]); connect(GENID, 11, gsn, 0)

# OUT menu: which lane(s) this instance sends (one NACHTBUS MIDI per instrument track, LINK on)
OUTNAMES = ["OUT ALL", "OUT KICK", "OUT SUB", "OUT CHORD", "OUT OPEN HAT", "OUT CLS HAT", "OUT DRUMS"]
outmenu = pwidget("live.menu", ("outlane", "Output Lane", "Out", 0, "e", 0, 6, 0, None, OUTNAMES, 1.0, None, None),
                  [806.0, 103.0, 92.0, 15.0], "pg0_outlane", 0)
pol = obj("prepend outlane", 1, 1); connect(outmenu, 0, pol, 0); connect(pol, 0, seq, 0)
outsel = obj("i", 2, 1, ["int"]); connect(outmenu, 0, outsel, 0); connect(loaded, 0, outsel, 0)
def lane_gate(src, lane):
    """passes triggers of a lane (1 kick 2 sub 3 chord 4 open 5 closed) only when OUT allows it.
    Gating the trigger (not the note) means a note that is playing always gets its note-off."""
    allow = "($i1==0)||($i1==%d)" % lane + ("||($i1==6)" if lane in (1, 4, 5) else "")
    ex = obj("expr " + allow, 2, 1); connect(outmenu, 0, ex, 0)
    g = obj("gate 1 1", 2, 1); connect(ex, 0, g, 0); connect(src, 0, g, 1)
    return g

def chan_follow(mf, ch):
    """midiformat channel: OUT ALL keeps the lane channel (ch), any other OUT setting sends on channel 1"""
    ex = obj("expr ($i1==0)*%d + ($i1!=0)*1" % ch, 2, 1); connect(outsel, 0, ex, 0); connect(ex, 0, mf, 6)

def lane_out(outlet, note_dial, ch, use_vel=True, vel_out=None, lane=1, step_gate=None, semi_out=None, vel_dial="vel"):
    e0 = obj("edge~", 1, 2, ["bang", "bang"]); connect(GENID, outlet, e0, 0)
    if step_gate is not None:   # extra on/off gate in front (SUB TIE off = normal steps)
        sg = obj("gate 1 0", 2, 1); connect(step_gate, 0, sg, 0); connect(e0, 0, sg, 1); e0 = sg
    e = lane_gate(e0, lane)
    i = obj("i", 2, 1, ["int"]); connect(dials[note_dial], 0, i, 1)
    mk = obj("makenote 100 60", 3, 2, ["float", "float"])
    if semi_out is None:
        connect(i, 0, mk, 0)
    else:
        # the note = note dial + the tone of this step (from gen~), read first
        tse = obj("t b b", 1, 2, ["bang", "bang"]); connect(e, 0, tse, 0)
        ssn = obj("snapshot~", 2, 1, ["float"]); connect(GENID, semi_out, ssn, 0); connect(tse, 1, ssn, 0)
        add_ = obj("+ 0", 2, 1, ["int"]); connect(ssn, 0, add_, 1); connect(i, 0, add_, 0); connect(add_, 0, mk, 0)
        e = tse
    if vel_out is None:
        connect(e, 0, i, 0)
        if use_vel: connect(dials[vel_dial], 0, mk, 1)
    else:
        # humanized velocity from gen~ (0..1) x Velocity dial, then the note
        t2 = obj("t b b", 1, 2, ["bang", "bang"]); connect(e, 0, t2, 0)
        sv = obj("snapshot~", 2, 1, ["float"]); connect(GENID, vel_out, sv, 0); connect(t2, 1, sv, 0)
        mul = obj("* 100.", 2, 1); connect(sv, 0, mul, 0); connect(dials[vel_dial], 0, mul, 1)
        cl = obj("clip 1. 127.", 3, 1); connect(mul, 0, cl, 0); connect(cl, 0, mk, 1)
        connect(t2, 0, i, 0)
    connect(gsn, 0, mk, 2)
    pk = obj("pack 0 0", 2, 1); connect(mk, 0, pk, 0); connect(mk, 1, pk, 1)
    mf = obj("midiformat %d" % ch, 7, 1, ["int"]); connect(pk, 0, mf, 0); connect(mf, 0, midiout, 0)
    chan_follow(mf, ch)
    return e
ek = lane_out(0, "kicknote", 1, vel_out=20, lane=1)   # velocity = step velocity x Velocity
# SUB: STEP = a short note per step (Gate), TIE = steps that follow each other become one long note
subtie = text_btn("SUB TIE", [1177.0, 46.0, 46.0, 15.0], "pg0_subtie", 1, ("Sub Tie", "Sub Tie"), initial=1)
tnot = obj("== 0", 2, 1, ["int"]); connect(subtie, 0, tnot, 0)
es_raw = lane_out(1, "subnote", 2, vel_out=21, lane=2, step_gate=tnot, semi_out=16, vel_dial="subvel")
# TIE path: note-on when the lane switches on, note-off when it switches off (the off is never gated)
eh0 = obj("edge~", 1, 2, ["bang", "bang"]); connect(GENID, 15, eh0, 0)
gt = obj("gate 1 1", 2, 1); connect(subtie, 0, gt, 0); connect(eh0, 0, gt, 1)
es_tie = lane_gate(gt, 2)
tson = obj("t b b b", 1, 3, ["bang", "bang", "bang"]); connect(es_tie, 0, tson, 0)
sni = obj("i", 2, 1, ["int"]); connect(dials["subnote"], 0, sni, 1); connect(tson, 0, sni, 0)
ssn2 = obj("snapshot~", 2, 1, ["float"]); connect(GENID, 16, ssn2, 0); connect(tson, 1, ssn2, 0)
add2 = obj("+ 0", 2, 1, ["int"]); connect(ssn2, 0, add2, 1); connect(sni, 0, add2, 0)
lastn = obj("i", 2, 1, ["int"]); connect(add2, 0, lastn, 1)
# tied note velocity = step velocity (gen~) x Sub Velocity
tsv = obj("snapshot~", 2, 1, ["float"]); connect(GENID, 21, tsv, 0); connect(tson, 2, tsv, 0)
tsm = obj("* 100.", 2, 1); connect(tsv, 0, tsm, 0); connect(dials["subvel"], 0, tsm, 1)
tvel = obj("clip 1 127", 3, 1, ["int"]); connect(tsm, 0, tvel, 0)
pkon = obj("pack 0 0", 2, 1); connect(tvel, 0, pkon, 1); connect(add2, 0, pkon, 0)
# tone change while a tied note is held: note-off of the old tone, then note-on of the new one
efl = obj("edge~", 1, 2, ["bang", "bang"]); connect(GENID, 17, efl, 0)
gfl = obj("gate 1 1", 2, 1); connect(subtie, 0, gfl, 0); connect(efl, 0, gfl, 1); connect(efl, 1, gfl, 1)
efl2 = lane_gate(gfl, 2)
tfl = obj("t b b", 1, 2, ["bang", "bang"]); connect(efl2, 0, tfl, 0)
connect(tfl, 1, lastn, 0); connect(tfl, 0, tson, 0)
mfon = obj("midiformat 2", 7, 1, ["int"]); connect(pkon, 0, mfon, 0); connect(mfon, 0, midiout, 0); chan_follow(mfon, 2)
pkoff = obj("pack 0 0", 2, 1); connect(eh0, 1, lastn, 0); connect(lastn, 0, pkoff, 0)
mfoff = obj("midiformat 2", 7, 1, ["int"]); connect(pkoff, 0, mfoff, 0); connect(mfoff, 0, midiout, 0); chan_follow(mfoff, 2)
es = obj("t b", 1, 1, ["bang"]); connect(es_raw, 0, es, 0); connect(es_tie, 0, es, 0)
tst = obj("i", 2, 1, ["int"]); connect(subtie, 0, tst, 1); connect(loaded, 0, tst, 0)   # repeat stored state after load
connect(tst, 0, tnot, 0); connect(tst, 0, gt, 0); connect(tst, 0, gfl, 0)
eo = lane_out(8, "opennote", 4, vel_out=12, lane=4)
eh = lane_out(9, "closednote", 5, vel_out=13, lane=5)

# chord: 4 notes, velocity from step level
ec0 = obj("edge~", 1, 2, ["bang", "bang"]); connect(GENID, 2, ec0, 0)
ec = lane_gate(ec0, 3)
# chord note length (per device), times Gate %: 1/16 / 1/8 / 1/4 / 1/2 / 1 bar / to next stab.
# Own note handling instead of makenote: each new stab first ends the old one (flush), so long notes never overlap.
CHLEN = ["1/16", "1/8", "1/4", "1/2", "1 bar", "To next"]   # x Gate % (not "To next")
chlen = pwidget("live.menu", ("chlen", "Chord Length", "Chord Len", 0, "e", 0, 5, 1, None, CHLEN, 1.0, None, None),
                [1233.0, 81.0, 56.0, 15.0], "pg0_chlen", 0)
fl = obj("flush", 2, 2, ["", ""])
tca = obj("t b b", 1, 2, ["bang"] * 2); connect(ec, 0, tca, 0)
connect(tca, 1, fl, 0)                     # 1. old chord off
tc = obj("t b b b b b b", 1, 6, ["bang"] * 6); connect(tca, 0, tc, 0)   # 2. new chord on
# 3. note-off: gen~ counts the length sample-accurately (out20 = 1 while the chord sounds); its fall ends the notes
pchl = obj("prepend p_chlen", 1, 1); connect(chlen, 0, pchl, 0); connect(pchl, 0, GENID, 0)
ecl = obj("edge~", 1, 2, ["bang", "bang"]); connect(GENID, 19, ecl, 0); connect(ecl, 1, fl, 0)
# transport stop -> chord off
sel0 = obj("sel 0", 2, 2, ["bang", ""]); connect(playchg, 0, sel0, 0); connect(sel0, 0, fl, 0)
# OUT menu change -> chord off
tout = obj("t b", 1, 1, ["bang"]); connect(outmenu, 0, tout, 0); connect(tout, 0, fl, 0)
mkc = obj("pack 0 0", 2, 1)
slv = obj("snapshot~", 2, 1, ["float"]); connect(GENID, 7, slv, 0); connect(tc, 5, slv, 0)
sc = obj("* 127.", 2, 1); scl = obj("clip 1. 127.", 3, 1)
connect(slv, 0, sc, 0); connect(sc, 0, scl, 0); connect(scl, 0, mkc, 1)
for k in range(5):
    # chord notes 1-5 (gen outs 4-7 and 15); a note is 0 when the Voicing leaves it out: drop it
    sn = obj("snapshot~", 2, 1, ["float"]); connect(GENID, 3 + k if k < 4 else 14, sn, 0); connect(tc, 4 - k, sn, 0)
    ii = obj("i", 2, 1, ["int"]); connect(sn, 0, ii, 0)
    if k > 0:
        spk = obj("split 1 127", 3, 2, ["", ""]); connect(ii, 0, spk, 0); connect(spk, 0, mkc, 0)
    else:
        connect(ii, 0, mkc, 0)
connect(mkc, 0, fl, 0)
pkc = obj("pack 0 0", 2, 1); connect(fl, 0, pkc, 0); connect(fl, 1, pkc, 1)
mfc = obj("midiformat 3", 7, 1, ["int"]); connect(pkc, 0, mfc, 0); connect(mfc, 0, midiout, 0); chan_follow(mfc, 3)

# LINK: follow the pattern, slot content, Key, Scale, Swing and Humanize of NACHTBUS in the same Set
linkb = text_btn("LINK", [806.0, 81.0, 44.0, 18.0], "pg0_link", 1, ("Link To NACHTBUS", "Link"), initial=0)
# which NACHTBUS to follow: every NACHTBUS sends with its link bus (0-7 = BUS A-H) in front
LINKBUSNAMES = ["BUS " + c for c in "ABCDEFGH"]
busmenu = pwidget("live.menu", ("linkbus", "Link Bus", "Bus", 0, "e", 0, 7, 0, None, LINKBUSNAMES, 1.0, None, None),
                  [852.0, 82.0, 46.0, 16.0], "pg0_linkbus", 0)
rlink = obj("r nachtbus_link", 0, 1)
rbus = obj("route 0 1 2 3 4 5 6 7", 1, 9); connect(rlink, 0, rbus, 0)
swbus = obj("switch 8 1", 9, 1)
for k in range(8):
    connect(rbus, k, swbus, 1 + k)
glink = obj("gate 1", 2, 1)
# order matters: open the gate FIRST, then ask NACHTBUS to resend (its answer arrives immediately)
tlink = obj("t i i", 1, 2, ["int", "int"]); connect(linkb, 0, tlink, 0)
connect(tlink, 1, glink, 0); connect(swbus, 0, glink, 1)
rt = obj("route linkpat linkroot linkscale linkswing linkhumanize linkvoicing linksub_note", 1, 8)
connect(glink, 0, rt, 0)
plp = obj("prepend linkpat", 1, 1); connect(rt, 0, plp, 0); connect(plp, 0, seq, 0)
connect(rt, 1, dials["root"], 0); connect(rt, 2, smenu, 0); connect(rt, 3, dials["swing"], 0); connect(rt, 4, hum, 0); connect(rt, 5, vmenu, 0)
# LINK: the sub root comes from NACHTBUS (its Sub Note); here you only pick the octave (Sub Oct), like Chord Oct
suboct = pwidget("live.menu", ("suboct", "Sub Octave", "Sub Oct", 0, "e", 0, 4, 2, None,
                 ["SUB OCT -2", "SUB OCT -1", "SUB OCT 0", "SUB OCT +1", "SUB OCT +2"], 1.0, None, None),
                 [1131.0, 106.0, 92.0, 15.0], "pg0_suboct", 0)
msn = obj("i 38", 2, 1, ["int"]); connect(rt, 6, msn, 0)
tso = obj("t b i", 1, 2, ["bang", "int"]); connect(suboct, 0, tso, 0)
sxp = obj("expr $i1 + ($i2 - 2) * 12", 2, 1); connect(tso, 1, sxp, 1); connect(tso, 0, msn, 0); connect(msn, 0, sxp, 0)
gsx = obj("gate 1 0", 2, 1); connect(sxp, 0, gsx, 1); connect(gsx, 0, dials["subnote"], 0)
selon = obj("sel 1", 2, 2, ["bang", ""]); connect(tlink, 0, selon, 0)
# LINK on: grey out (active 0) every control that NACHTBUS takes over, so it is clear they do nothing here.
# Lane-dependent settings are greyed by nb_seq.js regrey().
lnot = obj("== 0", 2, 1, ["int"]); connect(tlink, 1, lnot, 0)
pact = obj("prepend active", 1, 1); connect(lnot, 0, pact, 0)
submel = text_btn("RND MEL", [1177.0, 66.0, 46.0, 15.0], "pg0_submel", 1, ("Sub Rnd Melody", "Sub Mel"), initial=1)
for w in [roll_b, back_b, init_b, slots, hum, chdens, submel] + die_btns:
    connect(pact, 0, w, 0)
# Settings that also depend on the lanes (Swing, Key, Scale, Voicing, Sub Note, SUB=KEY, SUB OCT, notes, Gate...)
# are greyed by nb_seq.js regrey(): it knows LINK, mutes and OUT. SUB TIE and Length change what Gate does.
rgy = msg("regrey"); connect(rgy, 0, seq, 0)
connect(subtie, 0, rgy, 0); connect(chlen, 0, rgy, 0); connect(loaded, 0, rgy, 0)
connect(tlink, 1, gsx, 0)
# LINK on: SUB=KEY must not move Sub Note (NACHTBUS sends it)
gkey = obj("gate 1 1", 2, 1); connect(lnot, 0, gkey, 0)
plm = obj("prepend linkmode", 1, 1); connect(linkb, 0, plm, 0); connect(plm, 0, seq, 0)
# after loading, repeat the stored LINK state (no bang into LINK itself: that would toggle it)
lst = obj("i", 2, 1, ["int"]); connect(linkb, 0, lst, 1); connect(loaded, 0, lst, 0)
connect(pkc2, 0, gkey, 1); connect(gkey, 0, follow, 0)
connect(lst, 0, gsx, 0)
connect(lst, 0, lnot, 0); connect(lst, 0, plm, 0)
# ask the NACHTBUS on our bus to send everything: when LINK goes on, and when the bus changes while LINK is on
sreq = obj("s nachtbus_linkreq", 1, 0, [])
busval = obj("i", 2, 1, ["int"]); connect(busval, 0, sreq, 0)
connect(selon, 0, busval, 0)
tbus = obj("t b i i", 1, 3, ["bang", "int", "int"]); connect(busmenu, 0, tbus, 0)
bus1 = obj("+ 1", 2, 1, ["int"]); connect(tbus, 2, bus1, 0); connect(bus1, 0, swbus, 0)
connect(tbus, 1, busval, 1)
gbreq = obj("gate 1", 2, 1); connect(tlink, 1, gbreq, 0); connect(lst, 0, gbreq, 0)
connect(tbus, 0, gbreq, 1); connect(gbreq, 0, busval, 0)
# after loading: first the LINK state (opens/closes the request gate), then the bus (asks if LINK is on)
tload = obj("t b b", 1, 2, ["bang", "bang"]); connect(loaded, 0, tload, 0)
connect(tload, 1, lst, 0); connect(tload, 0, busmenu, 0)

# dancer + playhead
dancer = add({"maxclass": "jsui", "filename": "nb_dancer.js", "numinlets": 1, "numoutlets": 0,
              "parameter_enable": 0, "patching_rect": prect(104, 158), "presentation": 1,
              "presentation_rect": [1296.0, 4.0, 104.0, 158.0], "varname": "dancer"})
snpos = obj("snapshot~ 20", 2, 1, ["float"]); connect(GENID, 10, snpos, 0)
ptick = obj("prepend tick", 1, 1); ptp = obj("prepend tickpos", 1, 1)
connect(snpos, 0, ptick, 0); connect(ptick, 0, seq, 0); connect(snpos, 0, ptp, 0); connect(ptp, 0, dancer, 0)
tk = obj("t b b", 1, 2, ["bang", "bang"]); connect(ek, 0, tk, 0)
k1 = msg("kickenv 1"); dk = obj("delay 40", 2, 1, ["bang"]); k0 = msg("kickenv 0")
connect(tk, 1, k1, 0); connect(k1, 0, dancer, 0); connect(tk, 0, dk, 0); connect(dk, 0, k0, 0); connect(k0, 0, dancer, 0)
for src, vi in ((ek, 0), (es, 1), (ec, 2), (eo, 3), (eh, 3)):
    hm = msg("hit %d" % vi); connect(src, 0, hm, 0); connect(hm, 0, dancer, 0)
connect(seq, 3, dancer, 0)
on_press(roll_b, dancer, "shuffle")
pps1 = obj("prepend playstate", 1, 1)
connect(playchg, 0, pps1, 0); connect(pps1, 0, seq, 0); connect(pps1, 0, dancer, 0)
# the playhead only flows while Live plays (and 2 s after Stop): every message into a jsui runs on Max's
# main thread, which all Max for Live devices share
pstore = obj("i", 2, 1, ["int"]); connect(playchg, 0, pstore, 1); connect(loaded, 0, pstore, 0)
lsel = obj("sel 1", 2, 2, ["bang", ""]); connect(playchg, 0, lsel, 0); connect(pstore, 0, lsel, 0)
lon = obj("t b b", 1, 2, ["bang", "bang"]); connect(lsel, 0, lon, 0)
dstop = msg("stop"); ldly = obj("delay 2000", 2, 1, ["bang"])
connect(lon, 1, dstop, 0); connect(dstop, 0, ldly, 0)
loffb = obj("t b", 1, 1, ["bang"]); connect(lsel, 1, loffb, 0); connect(loffb, 0, ldly, 0)
mstt = msg("start"); mstp = msg("stop")
connect(lon, 0, mstt, 0); connect(ldly, 0, mstp, 0)
connect(mstt, 0, snpos, 0); connect(mstp, 0, snpos, 0)

banks = [
    ("GROOVE", ["Link To NACHTBUS", "Link Bus", "Output Lane", "Pattern Slot", "Humanize", "Swing", "Scale", "Chord Voicing"]),
    ("SETTINGS", ["Swing", "Gate Length", "Drum Velocity", "Key", "Chord Octave", "Kick Note", "Sub Note", "Open Hat Note"]),
    ("LANE DICE", ["Dice Kick", "Dice Sub", "Dice Chord", "Dice Pitch", "Dice Open Hat", "Dice Closed Hat", "Roll", "Back"]),
    ("MUTES", ["Mute Kick", "Mute Sub", "Mute Chord", "Mute Pitch", "Mute Open Hat", "Mute Closed Hat", "Init", "Closed Hat Note"]),
]
allnames = set(v[0] for v in paramdict.values())
for name, plist in banks:
    for pn in plist: assert pn in allnames, pn
params = dict(paramdict)
params["parameterbanks"] = {str(i): {"index": i, "name": n, "parameters": pl} for i, (n, pl) in enumerate(banks)}
params["inherited_shortname"] = 1
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, 1256.0, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "boxanimatetime": 500,
    "enablehscroll": 1, "enablevscroll": 1, "devicewidth": 1404.0,
    "description": "NACHTBUS MIDI - dub techno sequencer, one MIDI channel per lane", "digest": "", "tags": "",
    "style": "", "subpatcher_template": "", "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [{"name": "nb_seq.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
                         {"name": "nb_dancer.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
                         {"name": "nb_follow.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1835887981, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}
data = json.dumps(patcher, indent=1).encode("utf-8") + b"\n\x00"
out = sys.argv[1]
with open(out, "wb") as f:
    f.write(b"ampf" + struct.pack("<I", 4) + b"mmmm")
    f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
    f.write(b"ptch" + struct.pack("<I", len(data)))
    f.write(data)
open(os.path.join(HERE, os.path.basename(out).replace(".amxd", ".maxpat")), "w").write(json.dumps(patcher, indent=1))
print("boxes", len(boxes), "lines", len(lines))
