import os
HERE = os.path.dirname(os.path.abspath(__file__))
# GenExpr for NACHTBUS MIDI: same clock + sequencer as NACHTBUS, outputs trigger pulses + note data
funcs = open(os.path.join(HERE, "midi_funcs.txt")).read()
P = []
def p(n, d, mn=None, mx=None):
    s = "Param %s(%r" % (n, float(d))
    if mn is not None: s += ", min=%r, max=%r" % (float(mn), float(mx))
    P.append(s + ");")
import sys; sys.path.insert(0, HERE)
import seqgen
for _n, _d, _mn, _mx in seqgen.params(): p(_n, _d, _mn, _mx)
p("p_prate", 0, 0, 1)
for i in range(7): p("p_m%d" % i, 0, 0, 1)
p("p_hcol", 0); p("p_hmot", 0); p("p_hbr", 4)
p("p_sbeat", -1); p("p_spb", 22050); p("p_play", 0, 0, 1)
p("p_hum", 0, 0, 100); p("p_scale", 0, 0, 2)
p("p_swing", 58, 50, 75); p("p_root", 2, 0, 11); p("p_gate", 50, 5, 100); p("p_choct", 0, -2, 2); p("p_chlen", 1, 0, 5)
H = ["c_s16v","c_hj3","c_hj4","c_hj5","c_l2prev","c_lconf","c_pcnt","c_spbest","ch_cnt","c_beat","c_prevph","ch_lv","ch_n0","ch_n1","ch_n2","ch_n3","ch_n4","ht_semi","ht_prev","ht_flip","oh_vn","cl_vn","oh_v","cl_v"]
decl = "\n".join(P) + "\n" + "\n".join("History %s(0);" % h for h in H) + "\nHistory c_prevstep(-1);\nHistory c_lsb(-1);\nHistory cl_pend(-1);\nHistory oh_pend(-1);\n"
sel_cl = "".join("(pc_pos < %d.5) ? p_cl%d : " % (i, i) for i in range(15)) + "p_cl15"
sel_pt = "".join("(pp_pos < %d.5) ? p_pt%d : " % (i, i) for i in range(15)) + "p_pt15"
body = """
sr = samplerate;
ph = in1;
dph = ph - c_prevph;
dph = (dph < -0.5) ? dph + 1 : dph;
dinv = 1 / max(dph, 0.000001);
dok = (dph > 0.000001 && dph < 0.005) ? 1 : 0;
dfirst = (c_spbest < 1) ? 1 : 0;
c_spbest = c_spbest + dok * (dfirst * (dinv - c_spbest) + (1 - dfirst) * (dinv - c_spbest) * 0.002);
// samples per beat: measured from the beat phasor (plugsync~ tempo can be missing in Live), else plugsync~
spbfb = max(2000, p_spb);
spbok = (c_spbest > 2000) ? 1 : 0;
spb = spbok * c_spbest + (1 - spbok) * spbfb;
if (ph - c_prevph < -0.5) {
	c_beat = c_beat + 1;
}
c_beat = (ph - c_prevph > 0.5 && c_prevph > 0.000001) ? c_beat - 1 : c_beat;   // clock wobbled back over the beat edge
c_prevph = ph;
// absolute song position: in2 = phasor~ over 64 bars (locked to Live's transport). Live's plugsync~
// beat count can be missing, then c_beat only counted beats since loading and the pattern sat at the
// wrong place in the bar. When in2 agrees with the beat phasor, it decides which beat we are on.
lb = in2 * 256;
ldf = lb - floor(lb) - ph;
ldf = ldf - floor(ldf + 0.5);
lagree = (abs(ldf) < 0.02 && in2 != c_l2prev) ? 1 : 0;      // moving and in step with the beat phasor
c_l2prev = in2;
c_lconf = lagree * min(c_lconf + 1, 100000);                 // only trusted after 256 samples in a row
lbok = (p_play > 0.5 && c_lconf > 256) ? 1 : 0;
lbeat = floor(lb - ph + 0.5);
lbeat = lbeat - 256 * floor((lbeat + 0.5) / 256);
c_beat = lbok * lbeat + (1 - lbok) * c_beat;
// without that phasor: Live's song time (p_sbeat, current_song_time read by the grid script) says which beat
// it is. Only used when it is more than half a beat off, so a late value never moves the count back and forth.
sbnew = (p_sbeat != c_lsb && p_sbeat >= 0) ? 1 : 0;
sbcb = floor(p_sbeat - ph + 0.5);
sboff = abs(p_sbeat - (c_beat + ph));
sbfix = (sbnew > 0.5 && lbok < 0.5 && sboff > 0.5) ? 1 : 0;
c_beat = sbfix * sbcb + (1 - sbfix) * c_beat;
c_lsb = p_sbeat;
beats = c_beat + ph;
pos16 = beats * 4;
s16 = floor(pos16 + 0.0005);
playing = p_play > 0.5;
// a step fires only when the playhead moves FORWARD to a new 16th, or jumps back a long way (loop / relocate).
// A tiny backward wobble of the clock across a step edge must not replay the same step (= double note).
stfwd = (s16 > c_prevstep) ? 1 : 0;
stjump = (s16 < c_prevstep - 1.5) ? 1 : 0;
c_pcnt = (p_play > 0.5) ? min(c_pcnt + 1, 1000000) : 0;
lwait = (lbok < 0.5 && c_pcnt < 600) ? 1 : 0;   // after Play: wait at most 600 samples for the song position, then play anyway
stepev = (playing && lwait < 0.5 && (stfwd > 0.5 || stjump > 0.5)) ? 1 : 0;
c_prevstep = (playing) ? ((stepev > 0.5) ? s16 : c_prevstep) : -1;
samp16 = spb * 0.25;
pk_pos = lanepos(s16, p_len0, p_dir0);
ps_pos = lanepos(s16, p_len1, p_dir1);
pc_pos = lanepos(s16, p_len2, p_dir2);
pp_n = (p_prate < 0.5) ? floor((s16 + 0.5) / 16) : s16;
pp_pos = lanepos(pp_n, p_len3, p_dir3);
po_pos = lanepos(s16, p_len4, p_dir4);
ph_pos = lanepos(s16, p_len5, p_dir5);
// values (tones, chord notes, velocities) already move to the next step halfway a step: Max reads them
// with snapshot~ at the start of the audio block, which can be just BEFORE the step starts.
s16v = floor(pos16 + 0.5);
ps_posv = lanepos(s16v, p_len1, p_dir1);
pk_posv = lanepos(s16v, p_len0, p_dir0);
po_posv = lanepos(s16v, p_len4, p_dir4);
ph_posv = lanepos(s16v, p_len5, p_dir5);
pc_posv = lanepos(s16v, p_len2, p_dir2);
pp_nv = (p_prate < 0.5) ? floor((s16v + 0.5) / 16) : s16v;
pp_posv = lanepos(pp_nv, p_len3, p_dir3);
SEQSEL
deg = ((p_m3 > 0.5) ? 0 : floor(pt_now + 0.5)) + floor(cd_now + 0.5);   // PITCH lane + tone of this chord step
keyst = floor(p_root + 0.5) - 2;
keyst = (keyst > 5) ? keyst - 12 : keyst;
cbase = 50 + keyst + 12 * floor(p_choct + 0.5);
d0 = degsemi(deg, p_scale);
d1 = degsemi(deg + 2, p_scale);
d2 = degsemi(deg + 4, p_scale);
d3 = degsemi(deg + 6, p_scale);
n0 = cbase + d0;
n1 = cbase + d1;
n2 = cbase + d2;
n3 = cbase + d3;
n0 = (n0 > cbase + 14) ? n0 - 12 : n0;
n1 = (n1 > cbase + 17) ? n1 - 12 : n1;
n2 = (n2 > cbase + 19) ? n2 - 12 : n2;
n3 = (n3 > cbase + 22) ? n3 - 12 : n3;
VOICING
oddstep = s16 - 2 * floor((s16 + 0.5) / 2);
swdel = max(1, floor(samp16 * (p_swing * 0.01 - 0.5) * 2));
tk = 0;
ts = 0;
tc = 0;
to = 0;
th = 0;
rk = noise() * 50 + 50;
rs = noise() * 50 + 50;
rc = noise() * 50 + 50;
ro = noise() * 50 + 50;
rh = noise() * 50 + 50;
hj1 = noise() * 0.5 + 0.5;
hj2 = noise() * 0.5 + 0.5;
hj3 = noise() * 0.5 + 0.5;
hj4 = noise() * 0.5 + 0.5;
hj5 = noise() * 0.5 + 0.5;
humf = p_hum * 0.01;
// humanize velocities: new random values halfway each step (ready before the note starts)
vnew = (s16v != c_s16v) ? 1 : 0;
c_s16v = s16v;
c_hj3 = vnew * hj3 + (1 - vnew) * c_hj3;
c_hj4 = vnew * hj4 + (1 - vnew) * c_hj4;
c_hj5 = vnew * hj5 + (1 - vnew) * c_hj5;
jit_o = floor(humf * 0.006 * sr * hj1);
jit_c = floor(humf * 0.006 * sr * hj2);
if (stepev) {
	if (bk > 0.5 && p_m0 < 0.5 && rk < pr0) {
		tk = 1;
	}
	if (bs > 0.5 && p_m1 < 0.5 && rs < pr1) {
		ts = 1;
	}
	if (ch_lvnow > 0.001 && p_m2 < 0.5 && rc < pr2) {
		tc = 1;
	}
	if (bo > 0.5 && p_m4 < 0.5 && ro < pr4) {
		oh_pend = 1 + jit_o;
	}
	if (bh > 0.5 && p_m5 < 0.5 && rh < pr5) {
		cl_pend = ((oddstep > 0.5) ? swdel : 1) + jit_c;
	}
}
if (cl_pend > 0) {
	cl_pend = cl_pend - 1;
	if (cl_pend <= 0) {
		th = 1;
		cl_pend = -1;
	}
}
if (oh_pend > 0) {
	oh_pend = oh_pend - 1;
	if (oh_pend <= 0) {
		to = 1;
		oh_pend = -1;
	}
}
// chord notes + velocities are continuous signals (next step's values from halfway the step)
ch_lv = ch_lvnow * (1 - humf * 0.25 * c_hj3);
ch_n0 = n0;
ch_n1 = (n1on > 0.5) ? n1 : 0;
ch_n2 = (n2on > 0.5) ? n2 : 0;
ch_n3 = (n4on > 0.5) ? n3 : 0;
ch_n4 = (n5on > 0.5) ? n4 : 0;
oh_v = ov_now * (1 - humf * 0.45 * c_hj4);
cl_v = hv_now * (1 - humf * 0.45 * c_hj5);
out1 = tk;
out2 = ts;
out3 = tc;
out4 = ch_n0;
out5 = ch_n1;
out6 = ch_n2;
out7 = ch_n3;
out8 = ch_lv;
out9 = to;
out10 = th;
out11 = playing ? pos16 : -1;
out12 = samp16 / sr * 1000 * p_gate * 0.01;
out13 = oh_v;
out14 = cl_v;
out15 = ch_n4;
out21 = kv_now;   // velocity (0..1) of the kick step (already the next step's from halfway)
out22 = sv_now;   // velocity (0..1) of the sub step
// SUB: hold = 1 while the sub lane is on at the current step (SUB TIE: one long note per run of steps)
hold = (playing && bs > 0.5 && p_m1 < 0.5) ? 1 : 0;
// tone of the sub; while a tied note is held and the tone changes, ht_flip toggles (= play the new tone)
// (the tie logic uses the tone of the CURRENT step; out17 = the tone Max reads, already the next step's
// tone halfway a step, so a tied note-on / tone change at the step reads the right tone)
sdcur = degsemi(floor(sd_cur + 0.5), p_scale);
if (hold > 0.5 && sdcur != ht_semi) {
	ht_flip = (ht_prev > 0.5) ? 1 - ht_flip : ht_flip;
	ht_semi = sdcur;
}
ht_prev = hold;
out16 = hold;
out17 = sdsemi;
out18 = ht_flip;
out19 = samp16 / sr * 1000;
// CHORD length (Length menu): ch_cnt counts down from the stab; a new stab restarts it
chm = floor(p_chlen + 0.5);
chbase = (chm < 0.5) ? 1 : ((chm < 1.5) ? 2 : ((chm < 2.5) ? 4 : ((chm < 3.5) ? 8 : 16)));
chdur = (chm > 4.5) ? samp16 * 32 : samp16 * chbase * p_gate * 0.01;
chdurs = max(1, floor(chdur));
// never end a chord just before a step (a new stab could start in the same audio block): wait for the step
chguard = min(1024, samp16 * 0.45);
nearstep = ((s16 + 1 - pos16) * samp16 < chguard) ? 1 : 0;
ch_cnt = (playing < 0.5) ? 0 : ((tc > 0.5) ? chdurs : ((ch_cnt > 1.5) ? ch_cnt - 1 : ((ch_cnt > 0.5 && nearstep > 0.5) ? 1 : 0)));
out20 = (ch_cnt > 0.5) ? 1 : 0;
"""
body = body.replace("SEQSEL\n", seqgen.select_code("v")).replace("VOICING\n", seqgen.VOICING)
open(os.path.join(HERE, "nachtbus_midi.genexpr"), "w").write(funcs + "\n" + decl + body)
