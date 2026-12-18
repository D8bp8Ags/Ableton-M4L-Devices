import os
HERE = os.path.dirname(os.path.abspath(__file__))
# Generates the GenExpr code for NACHTBUS (single gen~ codebox)
decls = []
def H(name, init=0):
    decls.append("History %s(%s);" % (name, init))

def svf(n, x, g, k):
    H(n+"_a"); H(n+"_b")
    return """
%(n)s_a1 = 1/(1+%(g)s*(%(g)s+%(k)s));
%(n)s_a2 = %(g)s*%(n)s_a1;
%(n)s_a3 = %(g)s*%(n)s_a2;
%(n)s_v3 = %(x)s - %(n)s_b;
%(n)s_v1 = %(n)s_a1*%(n)s_a + %(n)s_a2*%(n)s_v3;
%(n)s_v2 = %(n)s_b + %(n)s_a2*%(n)s_a + %(n)s_a3*%(n)s_v3;
%(n)s_a = 2*%(n)s_v1 - %(n)s_a;
%(n)s_b = 2*%(n)s_v2 - %(n)s_b;
%(n)s_lp = %(n)s_v2;
%(n)s_bp = %(n)s_v1;
%(n)s_hp = %(x)s - %(k)s*%(n)s_v1 - %(n)s_v2;
""" % dict(n=n, x=x, g=g, k=k)

def bq(n, x, b0, b1, b2, a1, a2):
    H(n+"_x1"); H(n+"_x2"); H(n+"_y1"); H(n+"_y2")
    return """
%(n)s_y = %(b0)s*%(x)s + %(b1)s*%(n)s_x1 + %(b2)s*%(n)s_x2 - %(a1)s*%(n)s_y1 - %(a2)s*%(n)s_y2;
%(n)s_x2 = %(n)s_x1; %(n)s_x1 = %(x)s;
%(n)s_y2 = %(n)s_y1; %(n)s_y1 = %(n)s_y;
""" % dict(n=n, x=x, b0=b0, b1=b1, b2=b2, a1=a1, a2=a2)

params = []
def P(name, default, mn=None, mx=None):
    s = "Param %s(%s" % (name, repr(float(default)))
    if mn is not None: s += ", min=%s, max=%s" % (repr(float(mn)), repr(float(mx)))
    s += ");"
    params.append(s)

# ---------------- sequencer params (set from nb_seq.js) -------------
# default groove (INIT): kick 4otf, sub all, open offbeats, closed all
import sys; sys.path.insert(0, HERE)
import seqgen
for _n, _d, _mn, _mx in seqgen.params(): P(_n, _d, _mn, _mx)
P("p_prate", 0, 0, 1)
for i in range(7): P("p_m%d" % i, 0, 0, 1)
P("p_hcol", 0, 0, 2); P("p_hmot", 0, 0, 3); P("p_hbr", 4, 2, 4)
P("p_hum", 0, 0, 100); P("p_throw", 0, 0, 1); P("p_subdec", 2000, 20, 2000); P("p_scale", 0, 0, 2)
# host sync
P("p_sbeat", -1); P("p_spb", 22050); P("p_play", 0, 0, 1)
# ---------------- engine (live.dial) -----------------
P("p_ktune", 46, 30, 80); P("p_ksweep", 110, 60, 300); P("p_kdec", 170, 60, 600)
P("p_knock", -18, -48, -6); P("p_subnote", 38, 24, 43); P("p_drive", 1.8, 1, 4)
P("p_duck", 70, 0, 100); P("p_dtime", 120, 20, 400)
P("p_root", 2, 0, 11); P("p_detune", 7, 0, 30); P("p_sdec", 220, 50, 1000)
P("p_cutoff", 700, 100, 8000); P("p_res", 0.25, 0, 0.6); P("p_lrate", 3, 0, 5)
P("p_ldepth", 1.2, 0, 3); P("p_lshape", 0, 0, 3)
P("p_etime", 6, 0, 10); P("p_fb", 62, 0, 90); P("p_elc", 250, 20, 1000); P("p_ehc", 2000, 500, 8000)
P("p_rdec", 4.5, 0.5, 12); P("p_rlp", 3000, 800, 12000); P("p_pred", 30, 0, 120); P("p_rlc", 180, 20, 600)
P("p_odec", 110, 20, 400); P("p_cdec", 12, 4, 60); P("p_olvl", 0.85, 0, 1); P("p_clvl", 0.28, 0, 1)
P("p_swing", 58, 50, 75); P("p_hduck", 60, 0, 100); P("p_hdtime", 80, 20, 300); P("p_hiss", -46, -70, -30)
# ---------------- master ----------------
P("p_lk", -3, -70, 6); P("p_ls", -14, -70, 6); P("p_lc", 2, -70, 6); P("p_le", -1, -70, 6)
P("p_lr", -4, -70, 6); P("p_lh", -20, -70, 6); P("p_master", -1, -36, 6); P("p_ceil", -1, -24, 0)
P("p_limit", 1, 0, 1)
# ---------------- SYNTH page (deep voice settings) ----------------
from params import SYNTH
for _p in SYNTH:
    P(_p[12], _p[7], _p[5], _p[6])
P("p_stems", 0, 0, 1)
P("p_gthr", -16, -40, 0); P("p_gratio", 2, 1, 10); P("p_gatt", 10, 0.1, 100); P("p_grel", 200, 10, 1500)
P("p_gmake", 0, 0, 18); P("p_tilt", 0, -6, 6); P("p_sat", 0, 0, 100); P("p_width", 100, 0, 200)

funcs = r"""
blep(t, dt) {
	bx1 = t / dt;
	bx2 = (t - 1) / dt;
	return (t < dt) ? (bx1 + bx1 - bx1 * bx1 - 1) : ((t > 1 - dt) ? (bx2 * bx2 + bx2 + bx2 + 1) : 0);
}

lanepos(n, lnin, dr) {
	lnn = max(1, floor(lnin + 0.5));
	fw = n - floor((n + 0.5) / lnn) * lnn;   // +0.5: whole-number division must not come out as 0.9999 in gen~
	per = max(1, 2 * lnn - 2);
	pp = n - floor((n + 0.5) / per) * per;
	pg = (pp < lnn) ? pp : per - pp;
	return (dr < 0.5) ? fw : ((dr < 1.5) ? (lnn - 1 - fw) : pg);
}

bitof(m, i) {
	ba = floor(m / pow(2, i) + 0.000001);
	return ba - 2 * floor((ba + 0.5) / 2);
}

degsemi(d, sc) {
	oc = floor((floor(d + 0.5) + 0.5) / 7);   // +0.5: 7/7 can come out as 0.9999 in gen~ (gave E instead of F# an octave up)
	di = floor(d + 0.5) - 7 * oc;
	s1 = (sc > 1.5) ? 1 : 2;
	s5 = (sc > 0.5 && sc < 1.5) ? 9 : 8;
	st = (di < 0.5) ? 0 : (di < 1.5) ? s1 : (di < 2.5) ? 3 : (di < 3.5) ? 5 : (di < 4.5) ? 7 : (di < 5.5) ? s5 : 10;
	return st + 12 * oc;
}

dbgain(db) {
	return (db <= -69.9) ? 0 : dbtoa(db);
}
"""

body = []
B = body.append
# state
H("c_lsb", -1)
for n in ["c_l2prev","c_lconf","c_pcnt","c_spbest","c_beat","c_prevph","c_lfoprev","c_sh","c_lidx","kk_ph","kk_lp","su_ph","su_g","ch_lv",
          "ch_f0","ch_f1","ch_f2","ch_f3","ch_f4","ch_g4","oh_on","dk_g","hd_g","pu_g","cr_a","cr_s","ec_wow","fc_sm",
          "su_semi","su_sm","lu_bsum","lu_bcnt","lu_idx","lu_val","pk_hold","pk_cnt","gl_gr","su_tg","rm_mph"]:
    H(n, 0)
H("kk_v", 1); H("su_v", 1); H("su_vs", 1); H("c_prevstep", -1); H("oh_pend", -1); H("oh_v", 1); H("cl_v", 1); H("oh_vn", 1); H("cl_vn", 1); H("su_t", 0); H("su_e", 1); H("th_g", 0); H("kk_t", 1e9); H("ch_t", 1e9); H("oh_t", 1e9); H("cl_t", 1e9); H("cl_pend", -1)
H("oh_ck", 1); H("ch_g3", 1); H("ch_g1", 1); H("ch_g2", 1); H("oh_cks", 1); H("su_lp", 0)
H("ec_t", 12000); H("li_env", 1)
for i in range(5):
    H("co%da" % i, 0); H("co%db" % i, 0.37 + 0.11*i); H("co%dc" % i, 0.71 - 0.13*i)
for i in range(6): H("hm_ph%d" % i, 0.13*i)
for i in range(4): H("xb_e%d" % i, 0)
for n in ["ec_hl","ec_hr","ec_ll","ec_lr","rm_lc"]: H(n,0)
for i in range(8): H("rm_z%d" % i, 0)
decls.append("Delay ec_dl(400000);")
decls.append("Delay ec_dr(400000);")
decls.append("Delay rm_pre(30000);")
for i in range(8): decls.append("Delay rm_d%d(20000);" % i)
decls.append("Delay li_dl(600);")
decls.append("Delay li_dr(600);")
decls.append("Data li_buf(600, 1);")
decls.append("Data lu_ring(30, 1);")
H("hi_tl", 0); H("hi_tr", 0)

B("""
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
// ---------------------------------------------------------------- clock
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

// ---------------------------------------------------------------- sequencer
pk_pos = lanepos(s16, p_len0, p_dir0);
ps_pos = lanepos(s16, p_len1, p_dir1);
pc_pos = lanepos(s16, p_len2, p_dir2);
pp_n = (p_prate < 0.5) ? floor((s16 + 0.5) / 16) : s16;
pp_pos = lanepos(pp_n, p_len3, p_dir3);
po_pos = lanepos(s16, p_len4, p_dir4);
ph_pos = lanepos(s16, p_len5, p_dir5);
""")
B(seqgen.select_code())
B("""
lu_tot = 0;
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
""" + seqgen.VOICING + """
mf0 = mtof(n0);
mf1 = mtof(n1);
mf2 = mtof(n2);
mf3 = mtof(n3);
mf4 = mtof(n4);
oddstep = s16 - 2 * floor((s16 + 0.5) / 2);
swdel = max(1, floor(samp16 * (p_swing * 0.01 - 0.5) * 2));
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
jit_o = floor(humf * 0.006 * sr * hj1);
jit_c = floor(humf * 0.006 * sr * hj2);
if (stepev) {
	if (bk > 0.5 && p_m0 < 0.5 && rk < pr0) {
		kk_t = 0;
		kk_ph = 0;
		kk_v = kv_now;
	}
	su_tg = (bs > 0.5 && p_m1 < 0.5 && rs < pr1) ? 1 : 0;
	if (su_tg > 0.5) {
		su_t = 0;
		su_semi = sdsemi;
		su_v = sv_now;
	}
	if (ch_lvnow > 0.001 && p_m2 < 0.5 && rc < pr2) {
		ch_t = 0;
		ch_lv = ch_lvnow * (1 - humf * 0.25 * hj3);
		ch_f0 = mf0;
		ch_f1 = mf1;
		ch_f2 = mf2;
		ch_f3 = mf3;
		ch_f4 = mf4;
		ch_g1 = n1on;
		ch_g2 = n2on;
		ch_g3 = n4on;
		ch_g4 = n5on;
	}
	if (bo > 0.5 && p_m4 < 0.5 && ro < pr4) {
		oh_pend = 1 + jit_o;
		oh_vn = ov_now * (1 - humf * 0.45 * hj4);
	}
	if (bh > 0.5 && p_m5 < 0.5 && rh < pr5) {
		cl_pend = ((oddstep > 0.5) ? swdel : 1) + jit_c;
		cl_vn = hv_now * (1 - humf * 0.45 * hj5);
	}
}
if (!playing) {
	su_tg = 0;
}
if (cl_pend > 0) {
	cl_pend = cl_pend - 1;
	if (cl_pend <= 0) {
		cl_t = 0;
		cl_pend = -1;
		oh_ck = 1 - p_hchoke * 0.01;
		cl_v = cl_vn;
	}
}
if (oh_pend > 0) {
	oh_pend = oh_pend - 1;
	if (oh_pend <= 0) {
		oh_t = 0;
		oh_pend = -1;
		oh_ck = 1;
		oh_v = oh_vn;
	}
}

// ---------------------------------------------------------------- kick
kt = kk_t / sr;
// body: pitch sweep from Sweep down to Tune, plus a fast chirp for the attack
kf = p_ktune + (p_ksweep - p_ktune) * exp(-kt / max(0.001, p_kstime * 0.001)) + p_kchirp * exp(-kt / 0.0016);
kk_ph = kk_ph + kf / sr;
kk_ph = kk_ph - floor(kk_ph);
khold = p_khold * 0.001;
kenv = min(1, kt / max(0.00002, p_katt * 0.001)) * ((kt < khold) ? 1 : exp(-(kt - khold) * 4.6 / max(0.02, p_kdec * 0.001 - khold)));
kbody = sin(twopi * kk_ph);
kbody = kbody + p_kbody * 0.01 * kbody * kbody * kenv;
// knock: woody mid thump (resonant band-pass noise) + a short click
kn = noise();
kk_lp = kk_lp + (kn - kk_lp) * 0.35;
kbg = tan(pi * min(p_kntone, sr * 0.45) / sr);
""")
B(svf("kb", "kn", "kbg", "0.25"))
B("""
knockg = dbtoa(p_knock);
knock = (kb_bp * 2.2 * exp(-kt / 0.03) + (kn - kk_lp) * exp(-kt / 0.0011) * p_kclick * 0.01) * knockg;
kraw = (kbody * kenv + knock) * kk_v;   // step velocity
kdrv = max(1, p_drive);
kick = tanh(kraw * kdrv) / tanh(kdrv);
kk_t = min(kk_t + 1, 1000000000);

// ducking envelopes (kick driven)
dk_e = exp(-kt / max(0.001, p_dtime * 0.001));
hd_e = exp(-kt / max(0.001, p_hdtime * 0.001));
dslew = 1 - exp(-1 / (0.0015 * sr));
dk_g = dk_g + ((1 - p_duck * 0.01 * dk_e) - dk_g) * dslew;
hd_g = hd_g + ((1 - p_hduck * 0.01 * hd_e) - hd_g) * dslew;
pu_g = pu_g + ((1 - 0.85 * hd_e) - pu_g) * dslew;

// ---------------------------------------------------------------- sub
su_sm = su_sm + (su_semi - su_sm) * (1 - exp(-1 / (0.004 * sr)));   // 4 ms glide between tones
su_ph = su_ph + mtof(p_subnote + su_sm + p_sfine * 0.01) / sr;
su_ph = su_ph - floor(su_ph);
su_slew = (su_tg > su_g) ? max(0.001, p_satt * 0.001) : max(0.001, p_srel * 0.001);
su_g = su_g + (su_tg - su_g) * (1 - exp(-1 / (su_slew * sr)));
su_tri = abs(4 * (su_ph + 0.75 - floor(su_ph + 0.75)) - 2) - 1;
su_sh = p_sshape * 0.01;
subraw = sin(twopi * su_ph) * (1 - su_sh) + su_tri * su_sh + p_sharm * 0.01 * sin(2 * twopi * su_ph);
su_tgt = (p_subdec >= 1990) ? 1 : exp(-(su_t / sr) * 4.6 / (p_subdec * 0.001));
su_e = su_e + (su_tgt - su_e) * (1 - exp(-1 / (0.002 * sr)));
su_t = min(su_t + 1, 1000000000);
su_drv = 1 + (kdrv - 1) * p_sdrv * 0.01;
su_lp = su_lp + (tanh(subraw * su_drv) / tanh(su_drv) - su_lp) * (1 - exp(-twopi * min(p_stone, sr * 0.45) / sr));
su_vs = su_vs + (su_v - su_vs) * (1 - exp(-1 / (0.002 * sr)));   // step velocity, 2 ms glide (no clicks)
subsig = su_lp * su_g * su_e * su_vs * (1 - p_sduck * 0.01 * (1 - dk_g));

// ---------------------------------------------------------------- chord
ct = ch_t / sr;
cenv = ch_lv * exp(-ct * 4.6 / (p_sdec * 0.001)) * min(1, ct / max(0.0002, p_catt * 0.001));
ch_t = min(ch_t + 1, 1000000000);
dtr = pow(2, p_detune / 2400);
""")
osc = []
for i in range(5):
    for side, mul in (("a", "dtr"), ("b", "(1/dtr)"), ("c", "1")):
        o = "co%d%s" % (i, side)
        osc.append("""
%(o)s_dt = min(0.45, ch_f%(i)d * %(m)s / sr);
%(o)s = %(o)s + %(o)s_dt;
%(o)s = %(o)s - floor(%(o)s);
%(o)s_s = 2 * %(o)s - 1 - blep(%(o)s, %(o)s_dt);
""" % dict(o=o, i=i, m=mul))
B("".join(osc))
B("""
// voicing: voices 2-5 can be silent; fewer voices = a bit louder each (5 voices = a bit softer)
chv = pow(4 / (1 + ch_g1 + ch_g2 + ch_g3 + ch_g4), 0.6);
chC = (co0c_s + co1c_s * ch_g1 + co2c_s * ch_g2 + co3c_s * ch_g3 + co4c_s * ch_g4) * chv;
// Voices: 1 osc = centre saw only, 2 osc = left/right detuned pair, 3 osc = all
wab = (p_cvoices > 0.5) ? 1 : 0;
wc = (p_cvoices < 0.5) ? 1.7 : ((p_cvoices > 1.5) ? 0.7 : 0);
chL0 = ((co0a_s + co1a_s * ch_g1 + co2a_s * ch_g2 + co3a_s * ch_g3 + co4a_s * ch_g4) * chv * wab + chC * wc) * 0.16;
chR0 = ((co0b_s + co1b_s * ch_g1 + co2b_s * ch_g2 + co3b_s * ch_g3 + co4b_s * ch_g4) * chv * wab + chC * wc) * 0.16;
chM = (chL0 + chR0) * 0.5;
chS = (chL0 - chR0) * 0.5 * p_cwidth * 0.01;
chL = chM + chS;
chR = chM - chS;
lbars = (p_lrate < 0.5) ? 0.5 : (p_lrate < 1.5) ? 1 : (p_lrate < 2.5) ? 2 : (p_lrate < 3.5) ? 4 : (p_lrate < 4.5) ? 8 : 16;
lph = beats / (4 * lbars);
lph = lph - floor(lph);
shn = noise() * 0.5 + 0.5;
c_sh = (lph < c_lfoprev) ? shn : c_sh;
c_lfoprev = lph;
lfo = (p_lshape < 0.5) ? (1 - abs(2 * lph - 1)) : (p_lshape < 1.5) ? (0.5 - 0.5 * cos(twopi * lph)) : (p_lshape < 2.5) ? lph : c_sh;
fc_target = log2(max(20, p_cutoff)) + p_ldepth * lfo;
fc_sm = fc_sm + (fc_target - fc_sm) * (1 - exp(-1 / (0.006 * sr)));
// filter envelope: each stab opens the filter and closes faster than the amp (dub pluck)
fenv = exp(-ct * 4.6 / max(0.001, p_sdec * 0.001 * p_fdec * 0.01));
cf = clamp(pow(2, fc_sm + p_famt * fenv * (0.5 + 0.5 * ch_lv)), 20, sr * 0.45);
cg = tan(pi * cf / sr);
ck = 2 - 3.3 * p_res;
cdL = tanh(chL * p_cdrive);
cdR = tanh(chR * p_cdrive);
""")
B(svf("fl", "cdL", "cg", "1.4"))
B(svf("fr", "cdR", "cg", "1.4"))
B("glinL = (p_cslope > 0.5) ? fl_lp : cdL;\nglinR = (p_cslope > 0.5) ? fr_lp : cdR;\n")
B(svf("gl", "glinL", "cg", "ck"))
B(svf("gr", "glinR", "cg", "ck"))
B("""
chordL = tanh(gl_lp * cenv * 1.5) * dk_g * 1.6;
chordR = tanh(gr_lp * cenv * 1.5) * dk_g * 1.6;

// ---------------------------------------------------------------- hats
""")
hf = [317.0, 465.3, 571.9, 703.2, 841.7, 1077.4]
hm = []
for i, f in enumerate(hf):
    hm.append("hm_ph%d = hm_ph%d + %r * p_hpitch / sr; hm_ph%d = hm_ph%d - floor(hm_ph%d);" % (i, i, f*1.0, i, i, i))
B("\n".join(hm) + "\n")
B("metal = " + " + ".join("((hm_ph%d < 0.5) ? 1 : -1)" % i for i in range(6)) + ";\n")
B("""hsrc = metal * p_hmetal * 0.01 + noise() * 0.7;
hg = tan(pi * min(p_htone, sr * 0.45) / sr);
""")
B(svf("hh", "hsrc", "hg", "0.9"))
B("hbg = tan(pi * min(p_hsiz, sr * 0.45) / sr);\n")
B(svf("hz", "hsrc", "hbg", "0.6"))
B("""
ot = oh_t / sr;
cl_tt = cl_t / sr;
hatt = max(0.00002, p_hatt * 0.001);
oh_cks = oh_cks + (oh_ck - oh_cks) * (1 - exp(-1 / (0.003 * sr)));
ohs = (hh_hp * 0.8 + hz_bp * 0.6) * exp(-ot * 4.6 / (p_odec * 0.001)) * min(1, ot / hatt) * p_olvl * oh_v * oh_cks;
chs = (hh_hp * 0.5 + hz_bp * 0.9) * exp(-cl_tt * 4.6 / (p_cdec * 0.001)) * min(1, cl_tt / hatt) * p_clvl * cl_v;
oh_t = min(oh_t + 1, 1000000000);
cl_t = min(cl_t + 1, 1000000000);
hpre = ohs + chs;
hdm = clamp((p_hdrv - 1) / 3, 0, 1);
hats = (hpre * (1 - hdm) + tanh(hpre * p_hdrv) / sqrt(p_hdrv) * hdm) * hd_g * 2.8;

// ---------------------------------------------------------------- hiss
hcf = (p_hcol < 0.5) ? 3500 : (p_hcol < 1.5) ? 2500 : 1200;
hig = tan(pi * min(hcf, sr * 0.45) / sr);
hik = (p_hcol < 0.5) ? 1.2 : (p_hcol < 1.5) ? 1.0 : 1.2;
hnl = noise();
hnr = noise();
""")
B(svf("hl", "hnl", "hig", "hik"))
B(svf("hr", "hnr", "hig", "hik"))
B("""
hiL = (p_hcol < 0.5) ? hl_hp : (p_hcol < 1.5) ? hl_bp * 2.6 : hl_lp * 4.0;
hiR = (p_hcol < 0.5) ? hr_hp : (p_hcol < 1.5) ? hr_bp * 2.6 : hr_lp * 4.0;
hmot = (p_hmot < 0.5) ? 1 : (p_hmot < 1.5) ? dbtoa(3 * sin(twopi * beats / (4 * p_hbr))) : (p_hmot < 2.5) ? pu_g : 1;
crn1 = noise() * 0.5 + 0.5;
crn2 = noise() * 0.5 + 0.5;
crn3 = noise();
cr_trig = (p_hmot > 2.5) && (crn1 < (6 / sr));
cr_a = cr_trig ? (0.3 + 0.7 * crn2) : cr_a;
cr_s = cr_trig ? ((crn3 > 0) ? 1 : -1) : cr_s;
crk = cr_a * cr_s * 6;
cr_a = cr_a * 0.8;
hgain = dbgain(p_hiss) * (1 - p_m6);
hissL = (hiL * hmot + crk) * hgain;
hissR = (hiR * hmot - crk * 0.7) * hgain;

// ---------------------------------------------------------------- echo (tempo-synced ping-pong, filtered feedback)
eb = (p_etime < 0.5) ? (1/6) : (p_etime < 1.5) ? 0.25 : (p_etime < 2.5) ? (1/3) : (p_etime < 3.5) ? 0.375 : (p_etime < 4.5) ? 0.5 : (p_etime < 5.5) ? (2/3) : (p_etime < 6.5) ? 0.75 : (p_etime < 7.5) ? 1 : (p_etime < 8.5) ? (4/3) : (p_etime < 9.5) ? 1.5 : 2;
ec_tgt = clamp(eb * spb, 1, 390000);
ec_t = ec_t + (ec_tgt - ec_t) * (1 - exp(-1 / (0.08 * sr)));
ec_wow = ec_wow + p_ewrate / sr;
ec_wow = ec_wow - floor(ec_wow);
ec_rt = clamp(ec_t * (1 + p_ewow * 0.00006 * sin(twopi * ec_wow)), 1, 399000);
erL = ec_dl.read(ec_rt);
erR = ec_dr.read(ec_rt);
elc = 1 - exp(-twopi * p_elc / sr);
ehc = 1 - exp(-twopi * min(p_ehc, sr * 0.45) / sr);
ec_hl = ec_hl + (erL - ec_hl) * elc;
ec_hr = ec_hr + (erR - ec_hr) * elc;
ec_ll = ec_ll + ((erL - ec_hl) - ec_ll) * ehc;
ec_lr = ec_lr + ((erR - ec_hr) - ec_lr) * ehc;
th_g = th_g + (p_throw - th_g) * (1 - exp(-1 / (0.03 * sr)));
efb0 = p_fb * 0.01;
efb = efb0 + (max(efb0, 0.86) - efb0) * th_g;
ein = (chordL + chordR) * 0.5 * (1 + 1.5 * th_g) + (ohs * 0.12 + chs * 0.05) * p_ehat * 0.01 * hd_g * (1 + 8 * th_g) + kick * 0.35 * th_g;
edv = max(0.5, p_edrv);
epp = p_epp * 0.01;
ec_dl.write(tanh((ein + ec_lr * efb) * edv) / edv);
ec_dr.write(tanh((ec_ll * efb + ein * (1 - epp)) * edv) / edv);
echoL = erL;
echoR = erR;

// ---------------------------------------------------------------- room (8-line FDN)
rin = (chordL + chordR) * 0.15 + (echoL + echoR) * 0.25 + (ohs * 0.35 + chs * 0.1) * p_hroom * 0.01 + kick * p_kroom * 0.005;
rm_pre.write(rin);
rpre = rm_pre.read(max(1, p_pred * 0.001 * sr));
rm_lc = rm_lc + (rpre - rm_lc) * (1 - exp(-twopi * p_rlc / sr));
rinf0 = (rpre - rm_lc) * 0.35;
ap_s = sr / 48000;
apk = p_rdiff * 0.01;
""")
for k, (L, g) in enumerate([(142, 0.72), (107, 0.72), (379, 0.66), (277, 0.66)]):
    decls.append("Delay ap_d%d(2048);" % k)
    prev = "rinf0" if k == 0 else "ap_y%d" % (k - 1)
    B("""ap_o%(k)d = ap_d%(k)d.read(min(2000, %(L)d * ap_s));
ap_w%(k)d = %(p)s + %(g)s * apk * ap_o%(k)d;
ap_y%(k)d = ap_o%(k)d - %(g)s * apk * ap_w%(k)d;
ap_d%(k)d.write(ap_w%(k)d);
""" % dict(k=k, L=L, g=g, p=prev))
B("""rinf = ap_y3;
rm_mph = rm_mph + 0.43 / sr;
rm_mph = rm_mph - floor(rm_mph);
rmod0 = 1 + p_rmod * 0.000044 * sin(twopi * rm_mph);
rmod3 = 1 + p_rmod * 0.000044 * cos(twopi * rm_mph);

rdamp = 1 - exp(-twopi * min(p_rlp, sr * 0.45) / sr);
rsc = sr / 48000 * p_rsize;
""")
lens = [1433,1601,1867,2053,2311,2539,2803,3089]
rv = []
for i, L in enumerate(lens):
    mod = " * rmod0" if i == 0 else (" * rmod3" if i == 3 else "")
    rv.append(("""rl%(i)d = min(19000, %(L)d * rsc""" + mod + """);
ry%(i)d = rm_d%(i)d.read(rl%(i)d);
rm_z%(i)d = rm_z%(i)d + (ry%(i)d - rm_z%(i)d) * rdamp;
rv%(i)d = rm_z%(i)d * pow(10, -3 * rl%(i)d / (p_rdec * sr));
""") % dict(i=i, L=L))
B("".join(rv))
# hadamard
B("""
ha0 = rv0 + rv1; ha1 = rv0 - rv1; ha2 = rv2 + rv3; ha3 = rv2 - rv3;
ha4 = rv4 + rv5; ha5 = rv4 - rv5; ha6 = rv6 + rv7; ha7 = rv6 - rv7;
hb0 = ha0 + ha2; hb2 = ha0 - ha2; hb1 = ha1 + ha3; hb3 = ha1 - ha3;
hb4 = ha4 + ha6; hb6 = ha4 - ha6; hb5 = ha5 + ha7; hb7 = ha5 - ha7;
hc0 = (hb0 + hb4) * 0.353553; hc4 = (hb0 - hb4) * 0.353553;
hc1 = (hb1 + hb5) * 0.353553; hc5 = (hb1 - hb5) * 0.353553;
hc2 = (hb2 + hb6) * 0.353553; hc6 = (hb2 - hb6) * 0.353553;
hc3 = (hb3 + hb7) * 0.353553; hc7 = (hb3 - hb7) * 0.353553;
""")
for i in range(8):
    sign = "+" if i % 2 == 0 else "-"
    B("rm_d%d.write(hc%d %s rinf);\n" % (i, i, sign))
B("""
roomL = (ry0 + ry2 + ry4 + ry6) * 0.3;
roomR = (ry1 + ry3 + ry5 + ry7) * 0.3;

// ---------------------------------------------------------------- mix
mk = kick * dbgain(p_lk);
ms = subsig * dbgain(p_ls);
mcg = dbgain(p_lc);
meg = dbgain(p_le) * dk_g;
mrg = dbgain(p_lr) * dk_g;
mh = hats * dbgain(p_lh);
mixL = mk + ms + chordL * mcg + echoL * meg + roomL * mrg + mh + hissL;
mixR = mk + ms + chordR * mcg + echoR * meg + roomR * mrg + mh + hissR;

// ---------------------------------------------------------------- master bus
bhg = tan(pi * 25 / sr);
blg = tan(pi * min(17000, sr * 0.45) / sr);
""")
B(svf("bhl", "mixL", "bhg", "1.41421"))
B(svf("bhr", "mixR", "bhg", "1.41421"))
B(svf("bll", "bhl_hp", "blg", "1.41421"))
B(svf("blr", "bhr_hp", "blg", "1.41421"))
B("""
mg = dbtoa(p_master);
gL = bll_lp * mg;
gR = blr_lp * mg;
// glue compressor (stereo linked, dB domain)
glvl = atodb(max(abs(gL), abs(gR)) + 0.0000001);
gtgt = (glvl > p_gthr && p_gratio > 1.001) ? (glvl - p_gthr) * (1 - 1 / p_gratio) : 0;
gatt = 1 - exp(-1 / (max(0.1, p_gatt) * 0.001 * sr));
grel = 1 - exp(-1 / (max(1, p_grel) * 0.001 * sr));
gl_gr = gl_gr + (gtgt - gl_gr) * ((gtgt > gl_gr) ? gatt : grel);
gg = dbtoa(p_gmake - gl_gr);
gL = gL * gg;
gR = gR * gg;
// tilt EQ, pivot 800 Hz
tcoef = 1 - exp(-twopi * 800 / sr);
hi_tl = hi_tl + (gL - hi_tl) * tcoef;
hi_tr = hi_tr + (gR - hi_tr) * tcoef;
tlo = dbtoa(-p_tilt * 0.5);
thi = dbtoa(p_tilt * 0.5);
gL = hi_tl * tlo + (gL - hi_tl) * thi;
gR = hi_tr * tlo + (gR - hi_tr) * thi;
// saturation
sat = p_sat * 0.01;
sdrv = 1 + 2 * sat;
gL = (1 - sat) * gL + sat * tanh(gL * sdrv) / sdrv * 1.6;
gR = (1 - sat) * gR + sat * tanh(gR * sdrv) / sdrv * 1.6;
// width (M/S)
wm = (gL + gR) * 0.5;
ws = (gL - gR) * 0.5 * p_width * 0.01;
gL = wm + ws;
gR = wm - ws;
// look-ahead limiter (1.5 ms)
la = clamp(floor(0.0015 * sr), 1, 580);
ceilg = dbtoa(p_ceil);
lpk = max(abs(gL), abs(gR));
lneed = (p_limit > 0.5 && lpk > ceilg) ? ceilg / lpk : 1;
poke(li_buf, lneed, c_lidx, 0);
c_lidx = c_lidx + 1;
if (c_lidx > la) {
	c_lidx = 0;
}
lmin = 1;
for (j = 0; j <= la; j += 1) {
	lmin = min(lmin, peek(li_buf, j, 0));
}
latt = 1 - exp(-5 / la);
lrel = 1 - exp(-1 / (0.08 * sr));
li_env = li_env + (lmin - li_env) * ((lmin < li_env) ? latt : lrel);
dL = li_dl.read(la);
dR = li_dr.read(la);
li_dl.write(gL);
li_dr.write(gR);
oL = dL * li_env;
oR = dR * li_env;
if (p_limit > 0.5) {
	oL = clamp(oL, -ceilg, ceilg);
	oR = clamp(oR, -ceilg, ceilg);
}

// ---------------------------------------------------------------- meters (output taps only)
mono = (oL + oR) * 0.5;
xg1 = tan(pi * 100 / sr);
xg2 = tan(pi * 800 / sr);
xg3 = tan(pi * 5000 / sr);
""")
B(svf("xa", "mono", "xg1", "1.41421"))
B(svf("xb", "xa_lp", "xg1", "1.41421"))
B(svf("xc", "xa_hp", "xg1", "1.41421"))
B(svf("xd", "xc_hp", "xg2", "1.41421"))
B(svf("xe", "xd_lp", "xg2", "1.41421"))
B(svf("xf", "xd_hp", "xg2", "1.41421"))
B(svf("xh", "xf_hp", "xg3", "1.41421"))
B(svf("xi", "xh_lp", "xg3", "1.41421"))
B(svf("xj", "xh_hp", "xg3", "1.41421"))
B("""
xrel = exp(-1 / (0.3 * sr));
xb_e0 = max(abs(xb_lp), xb_e0 * xrel);
xb_e1 = max(abs(xe_lp), xb_e1 * xrel);
xb_e2 = max(abs(xi_lp), xb_e2 * xrel);
xb_e3 = max(abs(xj_hp), xb_e3 * xrel);
// peak with 1 s hold
lvl_pk = max(abs(oL), abs(oR));
if (lvl_pk >= pk_hold) {
	pk_hold = lvl_pk;
	pk_cnt = sr;
} else if (pk_cnt > 0) {
	pk_cnt = pk_cnt - 1;
} else {
	pk_hold = pk_hold * exp(-1 / (0.4 * sr));
}
// LUFS short-term (3 s, K-weighted, BS.1770)
kK1 = tan(pi * 1681.974450955533 / sr);
kVh = pow(10, 3.999843853973347 / 20);
kVb = pow(kVh, 0.4996667741545416);
kQ1 = 0.7071752369554196;
ka0 = 1 + kK1 / kQ1 + kK1 * kK1;
kb0 = (kVh + kVb * kK1 / kQ1 + kK1 * kK1) / ka0;
kb1 = 2 * (kK1 * kK1 - kVh) / ka0;
kb2 = (kVh - kVb * kK1 / kQ1 + kK1 * kK1) / ka0;
ka1 = 2 * (kK1 * kK1 - 1) / ka0;
ka2 = (1 - kK1 / kQ1 + kK1 * kK1) / ka0;
kK2 = tan(pi * 38.13547087602444 / sr);
kQ2 = 0.5003270373238773;
kd2 = 1 + kK2 / kQ2 + kK2 * kK2;
kc1 = 2 * (kK2 * kK2 - 1) / kd2;
kc2 = (1 - kK2 / kQ2 + kK2 * kK2) / kd2;
""")
B(bq("kwl1", "oL", "kb0", "kb1", "kb2", "ka1", "ka2"))
B(bq("kwr1", "oR", "kb0", "kb1", "kb2", "ka1", "ka2"))
B(bq("kwl2", "kwl1_y", "1", "-2", "1", "kc1", "kc2"))
B(bq("kwr2", "kwr1_y", "1", "-2", "1", "kc1", "kc2"))
B("""
lu_bsum = lu_bsum + kwl2_y * kwl2_y + kwr2_y * kwr2_y;
lu_bcnt = lu_bcnt + 1;
lu_blen = floor(sr * 0.1);
if (lu_bcnt >= lu_blen) {
	poke(lu_ring, lu_bsum / lu_blen, lu_idx, 0);
	lu_idx = lu_idx + 1;
	if (lu_idx >= 30) {
		lu_idx = 0;
	}
	lu_bsum = 0;
	lu_bcnt = 0;
	lu_tot = 0;
	for (j = 0; j < 30; j += 1) {
		lu_tot = lu_tot + peek(lu_ring, j, 0);
	}
	lu_val = max(-70, -0.691 + 10 * log10(lu_tot / 30 + 0.0000000001));
}

out1 = oL * (1 - p_stems);
out2 = oR * (1 - p_stems);
out3 = (oL - oR) * 0.7071;
out4 = (oL + oR) * 0.7071;
out5 = mono;
out6 = xb_e0;
out7 = xb_e1;
out8 = xb_e2;
out9 = xb_e3;
out10 = gl_gr - atodb(max(0.000001, li_env));
out11 = lu_val;
out12 = pk_hold;
out13 = playing ? pos16 : -1;
out14 = kenv * (kk_t < sr * 2);
// separate outputs (post level + mute, pre master bus)
out15 = mk;
out16 = mk;
out17 = ms;
out18 = ms;
out19 = chordL * mcg;
out20 = chordR * mcg;
out21 = echoL * meg + roomL * mrg;
out22 = echoR * meg + roomR * mrg;
out23 = mh;
out24 = mh;
out25 = hissL;
out26 = hissR;
""")

code = funcs + "\n" + "\n".join(params) + "\n" + "\n".join(decls) + "\n" + "".join(body)
open(os.path.join(HERE, "nachtbus.genexpr"), "w").write(code)
print(len(code.splitlines()), "lines")
