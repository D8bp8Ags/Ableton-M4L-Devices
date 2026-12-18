"""Builds OVERSTAP.amxd (Max for Live audio effect) from code.

Usage (from this folder):  python3 build_overstap.py ../device/OVERSTAP.amxd
Also writes OVERSTAP.maxpat (the same patcher as plain JSON) next to this script, for reading and diffing.
The sound engine is overstap.genexpr (gen~ codebox); tools/test_dsp.js tests it.
"""
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
VERSION = "v1.2.1"
APPV = {"major": 8, "minor": 6, "revision": 5, "architecture": "x64", "modernui": 1}
GEN = open(os.path.join(HERE, "overstap.genexpr")).read()

# colours: only Live's own colours, the same set the other devices use; live.* objects get no colours
ORANGE = [0.953, 0.694, 0.4, 1.0]
DIM = [0.557, 0.557, 0.557, 1.0]
TXT = [0.88, 0.88, 0.88, 1.0]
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


def toggle(label, rect, var, longname, initial, info, invisible=1, fontsize=8.5):
    """on/off live.text that is a Live parameter. invisible 0 = automatable and MIDI-mappable, 1 = stored only."""
    b = {"maxclass": "live.text", "mode": 1, "text": label, "texton": label,
         "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "patching_rect": prect(44, 18),
         "presentation": 1, "presentation_rect": rect, "varname": var, "parameter_enable": 1,
         "annotation": info, "annotation_name": longname, "fontsize": fontsize,
         "saved_attribute_attributes": {"valueof": {
             "parameter_longname": longname, "parameter_shortname": label, "parameter_type": 2,
             "parameter_enum": ["off", "on"], "parameter_mmax": 1.0, "parameter_invisible": invisible,
             "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}}
    i = add(b)
    paramdict[i] = [longname, label, 0]
    return i


def dial(longname, short, rect, var, initial, info, lo=0.0, hi=100.0, unit=5):
    d = add({"maxclass": "live.dial", "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"],
             "parameter_enable": 1, "patching_rect": prect(44, 48), "presentation": 1,
             "presentation_rect": rect, "varname": var, "annotation": info, "annotation_name": longname,
             "saved_attribute_attributes": {"valueof": {
                 "parameter_longname": longname, "parameter_shortname": short, "parameter_type": 0,
                 "parameter_mmin": lo, "parameter_mmax": hi, "parameter_unitstyle": unit,
                 "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[d] = [longname, short, 0]
    return d


def menu(longname, short, items, rect, var, initial, info):
    m = add({"maxclass": "live.menu", "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", "float"],
             "parameter_enable": 1, "patching_rect": prect(rect[2], 15), "presentation": 1,
             "presentation_rect": rect, "varname": var, "annotation": info, "annotation_name": longname,
             "saved_attribute_attributes": {"valueof": {
                 "parameter_longname": longname, "parameter_shortname": short,
                 "parameter_type": 2, "parameter_enum": items, "parameter_mmax": float(len(items) - 1),
                 "parameter_initial_enable": 1, "parameter_initial": [float(initial)]}}})
    paramdict[m] = [longname, short, 0]
    return m


# ------------------------------------------------------------------ gen~ (the sound engine)
NOUT = 9
gboxes = [{"box": {"id": "obj-1", "maxclass": "codebox", "code": GEN, "fontface": 0, "fontname": "<Monospaced>",
                   "fontsize": 12.0, "numinlets": 4, "numoutlets": NOUT, "outlettype": [""] * NOUT,
                   "patching_rect": [20.0, 60.0, 900.0, 700.0]}}]
glines = []
for k in range(4):
    oid = "obj-%d" % (2 + k)
    gboxes.append({"box": {"id": oid, "maxclass": "newobj", "text": "in %d" % (k + 1), "numinlets": 0, "numoutlets": 1,
                           "outlettype": [""], "patching_rect": [20.0 + 60 * k, 20.0, 30.0, 22.0]}})
    glines.append({"patchline": {"source": [oid, 0], "destination": ["obj-1", k]}})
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
gen = add({"maxclass": "newobj", "text": "gen~", "numinlets": 4, "numoutlets": NOUT,
           "outlettype": ["signal"] * NOUT, "patching_rect": [600.0, 600.0, 300.0, 22.0], "patcher": genpatch})

pin = obj("plugin~ 1 2", 2, 2, ["signal", "signal"])
pout = obj("plugout~ 1 2", 2, 0, [])
connect(pin, 0, gen, 0)
connect(pin, 1, gen, 1)
connect(gen, 0, pout, 0)
connect(gen, 1, pout, 1)
# song position (64 bars of 480 ticks per beat) and the beat, both locked to Live's transport
ph64 = obj("phasor~ 122880 ticks @lock 1", 2, 1, ["signal"])
connect(ph64, 0, gen, 2)
phb = obj("phasor~ 4n @lock 1", 2, 1, ["signal"])
connect(phb, 0, gen, 3)

thisdev = obj("live.thisdevice", 1, 3, ["bang", "int", "int"])
tdev = obj("t b b b", 1, 3, ["bang", "bang", "bang"])
connect(thisdev, 0, tdev, 0)
mone = msg("1")
connect(tdev, 2, mone, 0)

# ------------------------------------------------------------------ core script
core = obj("js ov_core.js", 2, 8)
connect(core, 0, gen, 0)
mready = msg("ready_in")
connect(tdev, 0, mready, 0)
connect(mready, 0, core, 0)
rlink = obj("r nachtbus_link", 0, 1)
connect(rlink, 0, core, 1)
sreq = obj("s nachtbus_linkreq", 1, 0, [])
connect(core, 5, sreq, 0)
snext = obj("s overstap_next", 1, 0, [])
connect(core, 6, snext, 0)

# what the engine reports, 15 times a second: tension (last, it updates the display), ride left, state,
# drop count, tail, song position, ride length
meter = obj("metro 66", 2, 1, ["bang"])
connect(mone, 0, meter, 0)
NS = 7
trig = obj("t " + " ".join(["b"] * NS), 1, NS, ["bang"] * NS)
connect(meter, 0, trig, 0)
for k in range(NS):
    sn = obj("snapshot~", 2, 1, ["float"])
    connect(gen, 2 + k, sn, 0)
    connect(trig, k, sn, 0)
    pv = obj("prepend sv %d" % k, 1, 1)
    connect(sn, 0, pv, 0)
    connect(pv, 0, core, 0)


def wire(ctrl, genname, optname):
    """a control goes to the engine (gen~ param) and to the core (for the display); it is banged at load"""
    if genname:
        pg = obj("prepend " + genname, 1, 1)
        connect(ctrl, 0, pg, 0)
        connect(pg, 0, gen, 0)
    if optname:
        po = obj("prepend opt " + optname, 1, 1)
        connect(ctrl, 0, po, 0)
        connect(po, 0, core, 0)
    connect(tdev, 1, ctrl, 0)


# ------------------------------------------------------------------ left column: RIDE
comment("OVERSTAP", [4.0, 1.0, 88.0, 15.0], size=11.0, color=ORANGE)
comment(VERSION, [4.0, 16.0, 60.0, 10.0], size=8.0, bold=False, color=DIM)
comment("LENGTH", [4.0, 29.0, 88.0, 12.0], var="len_head", size=8.5, color=DIM)
lenm = menu("Length", "Length", ["1 bar", "2 bars", "4 bars", "8 bars", "16 bars", "Hold"], [4.0, 42.0, 88.0, 15.0],
            "ride_len", 2,
            "How long RIDE builds up. It always ends on a bar line of that size in your song: a 4-bar RIDE "
            "ends on bar 5, 9, 13 and so on, an 8-bar RIDE on bar 9, 17, 25. Hold = builds up for 4 bars and stays "
            "at the top until you press DROP.")
wire(lenm, "p_lenidx", "len")
rideb = toggle("RIDE", [4.0, 61.0, 88.0, 28.0], "btn_ride", "Ride", 0,
               "Starts a build-up: TENSION climbs to 100% until the end of LENGTH, then drops on the bar line. "
               "The button stays lit while it rides. Press Play in Live first: the ride waits for the transport. "
               "You can map it to a key or a pad.", invisible=0, fontsize=13.0)
prd = obj("prepend ride", 1, 1)
connect(rideb, 0, prd, 0)
connect(prd, 0, core, 0)
connect(core, 2, rideb, 0)
dropb = toggle("DROP", [4.0, 93.0, 88.0, 20.0], "btn_drop", "Drop", 0,
               "Drops on the next bar line: TENSION goes straight back to 0 (the knob too). Press again while it "
               "is lit to drop right now. Pressed just after a bar line, it drops right away.", invisible=0, fontsize=10.0)
pdr = obj("prepend drop", 1, 1)
connect(dropb, 0, pdr, 0)
connect(pdr, 0, core, 0)
connect(core, 3, dropb, 0)
tailt = toggle("TAILS", [4.0, 117.0, 88.0, 15.0], "tails", "Tails", 1,
               "On: after the drop the echo and the space ring on for a moment (a throw). Off: they stop at the drop too.")
wire(tailt, "p_tails", "tails")
linkt = toggle("LINK", [4.0, 136.0, 42.0, 15.0], "link", "Link", 0,
               "Listens to NACHTBUS on the chosen bus. When NACHTBUS switches to another pattern (A-H), OVERSTAP "
               "drops on that same bar line. Queue the next pattern in NACHTBUS during a RIDE or HOLD and the drop "
               "lands exactly where the new part starts.")
wire(linkt, None, None)
plk = obj("prepend linkon", 1, 1)
connect(linkt, 0, plk, 0)
connect(plk, 0, core, 0)
busm = menu("Link Bus", "Bus", ["BUS " + c for c in "ABCDEFGH"], [50.0, 136.0, 42.0, 15.0], "link_bus", 0,
            "Which NACHTBUS to listen to: the one set to the same Link Bus.")
wire(busm, None, None)
pbs = obj("prepend linkbus", 1, 1)
connect(busm, 0, pbs, 0)
connect(pbs, 0, core, 0)
nextm = menu("Next Pattern", "Next", ["Next: keep"] + ["Next: " + c for c in "ABCDEFGH"], [4.0, 153.0, 88.0, 13.0],
             "next_pat", 0,
             "With LINK on: the NACHTBUS pattern that starts at the drop. OVERSTAP tells NACHTBUS in the last bar of "
             "a RIDE (or when DROP waits for the bar line), so the new pattern starts exactly where OVERSTAP drops. "
             "keep = OVERSTAP does not choose. Needs NACHTBUS v2.10.4 or later.")
wire(nextm, None, "next")
# BUS and Next only do something with LINK on: greyed out (not clickable) while LINK is off
pact = obj("prepend active", 1, 1)
connect(linkt, 0, pact, 0)
connect(pact, 0, nextm, 0)
connect(pact, 0, busm, 0)

# ------------------------------------------------------------------ TENSION
tens = dial("Tension", "TENSION", [98.0, 6.0, 82.0, 96.0], "tension", 0,
            "The one knob. Turn it up and everything that builds tension comes in together: the filter closes, "
            "noise rises, echo and space grow, the sound opens up. How much of each comes in is set on the right. "
            "RIDE turns it up for you, in time; DROP brings it back to 0 on the bar line.")
wire(tens, "p_tens", "tens")
connect(core, 4, tens, 0)
for n_, line_ in enumerate(["Turn it by hand,", "or press RIDE: it", "builds up and drops", "on the bar line."]):
    comment(line_, [98.0, 108.0 + n_ * 11.0, 84.0, 12.0], var="tens_hint_%d" % n_, size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ display
panel([184.0, 1.0, 214.0, 165.0], "panel_view")
view = add({"maxclass": "jsui", "filename": "ov_view.js", "numinlets": 1, "numoutlets": 1, "outlettype": [""],
            "parameter_enable": 0, "patching_rect": prect(206, 157), "presentation": 1,
            "presentation_rect": [188.0, 5.0, 206.0, 157.0], "varname": "view"})
connect(core, 1, view, 0)

# ------------------------------------------------------------------ effects: how much of each TENSION brings in
panel([402.0, 1.0, 260.0, 165.0], "panel_fx")
FX = [
    ("Filter", "a_fil", "fil", 70, "The filter. High-pass: bass and body are taken away from the bottom up (the classic build-up). "
                                   "Low-pass: the sound gets darker and muffled. 0 = no filter."),
    ("Noise", "a_noi", "noi", 40, "A rising noise wash, like wind that gets brighter. 0 = no noise."),
    ("Echo", "a_ech", "ech", 50, "Echoes in time with the song, bouncing left and right. They get longer as TENSION rises. 0 = no echo."),
    ("Riser", "a_ris", "ris", 0, "A tone that sweeps up from low to high. 0 = no riser."),
    ("Space", "a_spa", "spa", 40, "A big room that grows around the sound. 0 = no space."),
    ("Chop", "a_chp", "chp", 0, "Above half TENSION the sound is cut up in 8ths, then 16ths, then 32nds: a roll into the drop. 0 = off."),
    ("Wide", "a_wid", "wid", 30, "The sound gets wider in stereo. 0 = no change."),
]
DX = [406.0, 470.0, 534.0, 598.0]
ctl = {}
for k, (name, gname, oname, init, info) in enumerate(FX):
    x = DX[k] if k < 4 else DX[k - 4]
    y = 4.0 if k < 4 else 76.0
    d = dial(name, name, [x, y, 60.0, 48.0], "fx_" + oname, init,
             "How much " + name.upper() + " comes in when TENSION goes up. " + info)
    wire(d, gname, oname)
    ctl[oname] = d
ft = menu("Filter Type", "Type", ["High-pass", "Low-pass"], [406.0, 54.0, 60.0, 15.0], "filter_type", 0,
          "High-pass: thins the sound from the bottom up. Low-pass: makes it darker from the top down.")
wire(ft, "p_ftype", "ftype")
ctl["ftype"] = ft
et = menu("Echo Time", "Time", ["1/16", "1/8", "1/8 dot", "1/4"], [534.0, 54.0, 60.0, 15.0], "echo_time", 2,
          "Time between echoes, in time with the song. 1/8 dot = dotted eighth, the classic dub echo.")
wire(et, "p_etime", "etime")
ctl["etime"] = et
for n_, line_ in enumerate(["How much of", "each effect", "comes in with", "TENSION."]):
    comment(line_, [598.0, 110.0 + n_ * 11.0, 64.0, 12.0], var="fx_hint_%d" % n_, size=8.0, bold=False, color=DIM)

# ------------------------------------------------------------------ SHAPE: preset, curve, direction, what happens before the drop
panel([666.0, 1.0, 130.0, 165.0], "panel_shape")
comment("PRESET", [670.0, 3.0, 120.0, 12.0], var="preset_head", size=8.5, color=DIM)
pre = menu("Preset", "Preset", ["Custom", "Dub", "Rave", "Subtle", "Dark"], [670.0, 16.0, 122.0, 15.0], "preset", 0,
           "Fills in the effect knobs, the filter type, echo time, curve and what happens before the drop. "
           "Dub: lots of echo and space. Rave: noise, riser, chop and a beat of silence. Subtle: a little of everything. "
           "Dark: low-pass, big space and a tape stop. Custom: leaves your knobs alone. Change anything afterwards.")
ppre = obj("prepend preset", 1, 1)
connect(pre, 0, ppre, 0)
connect(ppre, 0, core, 0)
comment("CURVE", [670.0, 35.0, 120.0, 12.0], var="curve_head", size=8.5, color=DIM)
cur = menu("Curve", "Curve", ["Even", "Late (steep end)", "Early (fast start)"], [670.0, 48.0, 122.0, 15.0], "curve", 0,
           "How RIDE climbs. Even: the same speed all the way. Late: slow at first, steep at the end. "
           "Early: fast at first, then it levels off.")
wire(cur, "p_curve", "curve")
ctl["curve"] = cur
comment("DIRECTION", [670.0, 67.0, 120.0, 12.0], var="dir_head", size=8.5, color=DIM)
dirm = menu("Direction", "Dir", ["Up (build-up)", "Down (fade out)"], [670.0, 80.0, 122.0, 15.0], "direction", 0,
            "Up: RIDE builds up from nothing to full and drops. Down: RIDE starts at full and goes back to nothing "
            "over LENGTH, for a break or an outro (Hold = 4 bars).")
wire(dirm, "p_dir", "dir")
comment("BEFORE THE DROP", [670.0, 99.0, 120.0, 12.0], var="end_head", size=8.5, color=DIM)
endm = menu("Before Drop", "Before", ["Nothing", "Silence 1/2 beat", "Silence 1 beat", "Tape stop 1/2 beat", "Tape stop 1 beat"],
            [670.0, 112.0, 122.0, 15.0], "before_drop", 0,
            "What happens just before the drop of a RIDE (or a waiting DROP). Silence: everything goes quiet, then the "
            "drop hits. Tape stop: the sound slows down to a halt, like a record player switched off.")
wire(endm, "p_end", "end")
ctl["end"] = endm
comment("AUTO RIDE", [670.0, 131.0, 120.0, 12.0], var="auto_head", size=8.5, color=DIM)
autom = menu("Auto Ride", "Auto", ["Off", "Every 8 bars", "Every 16 bars", "Every 32 bars"], [670.0, 144.0, 122.0, 15.0],
             "auto_ride", 0,
             "RIDE starts by itself, so the drop lands on every 8th, 16th or 32nd bar line of your song, also in a loop. "
             "It starts LENGTH bars before that line (Hold counts as 4 bars). Is LENGTH as long as the AUTO distance or "
             "longer, it rides the second half (4 bars when every 8). You can still press RIDE and DROP yourself.")
wire(autom, "p_auto", "auto")
# a preset sets the controls (which then tell the engine and the core)
PKEYS = ["fil", "noi", "ech", "ris", "spa", "chp", "wid", "ftype", "etime", "end", "curve"]
proute = obj("route " + " ".join(PKEYS), 1, len(PKEYS) + 1)
connect(core, 7, proute, 0)
for k, key in enumerate(PKEYS):
    connect(proute, k, ctl[key], 0)
connect(tdev, 1, pre, 0)

# ------------------------------------------------------------------ parameters + patcher
params = {}
for i, (ln, sn, _) in paramdict.items():
    params[i] = [ln, sn, 0]
params["parameterbanks"] = {"0": {"index": 0, "name": "", "parameters":
                                  ["Tension", "Ride", "Drop", "Length", "Filter", "Noise", "Echo", "Riser"]}}
params["inherited_shortname"] = 1

WIDTH = 800.0
patcher = {"patcher": {
    "fileversion": 1, "appversion": APPV, "classnamespace": "box",
    "rect": [60.0, 80.0, 1400.0, 900.0], "openrect": [0.0, 0.0, WIDTH, 169.0],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0,
    "default_fontname": "Arial Bold", "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
    "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
    "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
    "tallnewobj": 0, "boxanimatetime": 500, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": WIDTH, "description": "OVERSTAP - one TENSION knob for transitions",
    "digest": "", "tags": "", "style": "", "subpatcher_template": "", "assistshowspatchername": 0,
    "boxes": boxes, "lines": lines, "parameters": params,
    "dependency_cache": [
        {"name": "ov_core.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1},
        {"name": "ov_view.js", "bootpath": "", "patcherrelativepath": ".", "type": "TEXT", "implicit": 1}],
    "project": {"version": 1, "creationdate": 3590052493, "modificationdate": 3590052493,
                "viewrect": [0.0, 0.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
                "showdependencies": 1, "autolocalize": 0, "contents": {"patchers": {}}, "layout": {},
                "searchpath": {}, "detailsvisible": 0, "amxdtype": 1633771873, "readonly": 0, "devpathtype": 0,
                "devpath": ".", "sortmode": 0, "viewmode": 0, "includepackages": 0},
    "latency": 0, "is_mpe": 0, "minimum_live_version": "", "minimum_max_version": "",
    "platform_compatibility": 0, "autosave": 0}}

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "device", "OVERSTAP.amxd")
    text = json.dumps(patcher, indent=1)
    data = text.encode("utf-8") + b"\n\x00"
    with open(out, "wb") as f:
        f.write(b"ampf" + struct.pack("<I", 4) + b"aaaa")     # aaaa = audio effect
        f.write(b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0))
        f.write(b"ptch" + struct.pack("<I", len(data)))
        f.write(data)
    with open(os.path.join(HERE, "OVERSTAP.maxpat"), "w") as f:
        f.write(text)
    print("OVERSTAP", VERSION, "boxes", len(boxes), "lines", len(lines), "params", len(paramdict))
