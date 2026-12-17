# Shared sequencer code for both gen~ patches (NACHTBUS and NACHTBUS MIDI).
# v2.0: lanes up to 64 steps (4 bars). Per-step values are gen~ params, selected with a balanced
# binary tree of ternaries (6 comparisons per lane per sample, no function calls).
NSTEP = 64
BIN = {0: "p_k", 1: "p_s", 4: "p_o", 5: "p_h"}     # on/off lanes: 4 masks of 16 steps each
INIT_ON = {0: [0, 4, 8, 12], 1: list(range(16)), 4: [2, 6, 10, 14], 5: list(range(16))}
CHORD_INIT = {3: 0.85, 10: 0.6, 14: 0.45}
PROB_LANES = (0, 1, 2, 4, 5)
VEL = {0: "p_kv", 1: "p_sv", 4: "p_ov", 5: "p_hv"}    # v2.8: velocity (0..1) of each step of the on/off lanes
POSV = {0: "pk_pos", 1: "ps_pos", 2: "pc_pos", 3: "pp_pos", 4: "po_pos", 5: "ph_pos"}

def mask16(steps): return sum(1 << s for s in steps)

def params():
    """list of (name, default, min, max) for the sequencer"""
    out = []
    for l, base in BIN.items():
        for q in range(4): out.append((base + str(q), mask16(INIT_ON[l]), None, None))   # every bar the same
    for i in range(NSTEP): out.append(("p_cl%d" % i, CHORD_INIT.get(i % 16, 0), None, None))
    for i in range(NSTEP): out.append(("p_pt%d" % i, 0, None, None))
    for i in range(NSTEP): out.append(("p_sd%d" % i, 0, None, None))     # v2.3: tone of each sub step
    for i in range(NSTEP): out.append(("p_cd%d" % i, 0, None, None))     # v2.4: tone of each chord step
    for l, base in VEL.items():
        for i in range(NSTEP): out.append(("%s%d" % (base, i), 1, None, None))
    for i in range(6): out.append(("p_len%d" % i, 16, 1, NSTEP))
    for i in range(6): out.append(("p_dir%d" % i, 0, 0, 2))
    for l in PROB_LANES:
        for i in range(NSTEP): out.append(("p_pr%d_%d" % (l, i), 100, 0, 100))
    out.append(("p_voicing", 0, 0, 8))
    return out

def tree(pos, names, lo=0, hi=None):
    if hi is None: hi = len(names)
    if hi - lo == 1: return names[lo]
    mid = (lo + hi) // 2
    return "((%s < %d.5) ? %s : %s)" % (pos, mid - 1, tree(pos, names, lo, mid), tree(pos, names, mid, hi))

def select_code(vsuf=""):
    """GenExpr lines: ch_lvnow, pt_now, pr<l>, bk/bs/bo/bh (needs *_pos computed before, bitof() defined).
    vsuf: suffix of the position variables used for the VALUES (chord level, pitch, tones). NACHTBUS MIDI
    uses "v" = positions that already switch to the next step halfway a step, so Max reads the right
    value at the moment the note starts (snapshot~ reads the start of the audio block)."""
    L = []
    L.append("ch_lvnow = %s;" % tree("pc_pos" + vsuf, ["p_cl%d" % i for i in range(NSTEP)]))
    L.append("pt_now = %s;" % tree("pp_pos" + vsuf, ["p_pt%d" % i for i in range(NSTEP)]))
    L.append("sd_now = %s;" % tree("ps_pos" + vsuf, ["p_sd%d" % i for i in range(NSTEP)]))
    L.append("cd_now = %s;" % tree("pc_pos" + vsuf, ["p_cd%d" % i for i in range(NSTEP)]))
    for l, var in ((0, "kv_now"), (1, "sv_now"), (4, "ov_now"), (5, "hv_now")):
        L.append("%s = %s;" % (var, tree(POSV[l] + vsuf, ["%s%d" % (VEL[l], i) for i in range(NSTEP)])))
    if vsuf: L.append("sd_cur = %s;" % tree("ps_pos", ["p_sd%d" % i for i in range(NSTEP)]))
    for l in PROB_LANES:
        L.append("pr%d = %s;" % (l, tree(POSV[l], ["p_pr%d_%d" % (l, i) for i in range(NSTEP)])))
    for l, var in ((0, "bk"), (1, "bs"), (4, "bo"), (5, "bh")):
        pv = POSV[l]
        L.append("%s_m = %s;" % (var, tree(pv + "_q", [BIN[l] + str(q) for q in range(4)])))
        L.append("%s_q = floor(%s / 16);" % (pv, pv)) if False else None
    # bar index of each binary lane position (computed first)
    pre = ["%s_q = floor(%s / 16);" % (POSV[l], POSV[l]) for l in (0, 1, 4, 5)]
    post = ["%s = bitof(%s_m, %s - 16 * %s_q);" % (var, var, POSV[l], POSV[l]) for l, var in ((0, "bk"), (1, "bs"), (4, "bo"), (5, "bh"))]
    return "\n".join(pre + [x for x in L if x] + post) + "\n"

VOICING = """// voicing: 0-2 = 4 notes (root / 1st / 2nd inversion), 3-5 = 3 notes (same inversions),
// 6 = 2 notes (root + 5th), 7 = 1 note (root), 8 = 5 notes (4 notes + the 9th on top)
vo = floor(p_voicing + 0.5);
vinv = (vo < 5.5) ? vo - 3 * floor((vo + 0.5) / 3) : 0;
n1on = (vo < 5.5 || vo > 7.5) ? 1 : 0;
n2on = (vo < 6.5 || vo > 7.5) ? 1 : 0;
n4on = (vo < 2.5 || vo > 7.5) ? 1 : 0;
n5on = (vo > 7.5) ? 1 : 0;
n4 = cbase + degsemi(deg + 8, p_scale);
n4 = (n4 > cbase + 26) ? n4 - 12 : n4;
n0 = (vinv > 0.5 && vinv < 1.5) ? n0 + 12 : n0;
n2 = (vinv > 1.5) ? n2 - 12 : n2;
// tone of the current sub step (semitones above Sub Note, in the scale)
sdsemi = degsemi(floor(sd_now + 0.5), p_scale);
"""
