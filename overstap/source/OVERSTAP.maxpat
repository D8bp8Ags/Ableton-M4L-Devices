{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 6,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60.0,
   80.0,
   1400.0,
   900.0
  ],
  "openrect": [
   0.0,
   0.0,
   800.0,
   169.0
  ],
  "bglocked": 0,
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial Bold",
  "gridonopen": 1,
  "gridsize": [
   8.0,
   8.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 500,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 800.0,
  "description": "OVERSTAP - one TENSION knob for transitions",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
   {
    "box": {
     "maxclass": "newobj",
     "text": "gen~",
     "numinlets": 4,
     "numoutlets": 9,
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "patching_rect": [
      600.0,
      600.0,
      300.0,
      22.0
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 8,
       "minor": 6,
       "revision": 5,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       100.0,
       100.0,
       1000.0,
       860.0
      ],
      "bglocked": 0,
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial Bold",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "codebox",
         "code": "// OVERSTAP - one TENSION knob for transitions.\n// in1/in2 = audio left/right, in3 = song position (phasor~ over 64 bars, locked to Live's transport),\n// in4 = beat phasor (phasor~ 4n, locked), used to measure the tempo for the echo.\n// Written without user functions and without function calls inside ternaries or if blocks\n// (gen~ in Live has failed to compile those before). History values are read once at the top\n// and written once at the end.\n\nParam p_tens(0);       // TENSION knob, 0-100\nParam a_fil(70);       // how much of each effect TENSION brings in, 0-100\nParam a_noi(40);\nParam a_ech(50);\nParam a_spa(40);\nParam a_chp(0);\nParam a_wid(30);\nParam p_ftype(0);      // 0 = high-pass, 1 = low-pass\nParam p_etime(2);      // echo time: 0 = 1/16, 1 = 1/8, 2 = dotted 1/8, 3 = 1/4\nParam p_lenidx(2);     // RIDE length: 0-4 = 1, 2, 4, 8, 16 bars, 5 = Hold\nParam p_tails(1);      // echo and space ring on after the drop\nParam p_live(1);       // Live is playing (core script, LiveAPI is_playing; 1 until it reports)\nParam p_sbeat(-1);     // song position in beats from Live (core script, LiveAPI current_song_time)\nParam p_ride(0);       // counters from the core script: a new value = the button was pressed\nParam p_drop(0);       // drop at the next bar\nParam p_dropnow(0);    // drop now\nParam a_ris(0);        // riser tone, 0-100\nParam p_curve(0);      // RIDE curve: 0 = even, 1 = late (slow, then steep), 2 = early (fast, then flat)\nParam p_dir(0);        // RIDE direction: 0 = up (build-up), 1 = down (from full to nothing)\nParam p_auto(0);       // AUTO RIDE: 0 = off, 1/2/3 = by itself every 8/16/32 bars, ending on that bar line\nParam p_end(0);        // just before the drop: 0 = nothing, 1/2 = silence 1/2 or 1 beat, 3/4 = tape stop 1/2 or 1 beat\n\nHistory h_ppos(0);\nHistory h_pbeat(0);\nHistory h_cbeat(0);\nHistory h_l2prev(0);\nHistory h_lconf(0);\nHistory h_lsb(-1);\nHistory h_down(0);\nHistory h_rph(0);\nHistory h_gap(1);\nHistory h_spb(0);\nHistory h_still(100000);\nHistory h_wasplay(0);\nHistory h_ride(0);\nHistory h_el(0);\nHistory h_tot(4);\nHistory h_hold(0);\nHistory h_arm(0);\nHistory h_latch(0);\nHistory h_ks(0);\nHistory h_ts(0);\nHistory h_t(0);\nHistory h_tail(0);\nHistory h_drops(0);\nHistory h_lride(0);\nHistory h_ldrop(0);\nHistory h_ldropnow(0);\nHistory h_gate(1);\nHistory h_wg(0);\nHistory h_et(0);\nHistory f1l(0);\nHistory f2l(0);\nHistory f1r(0);\nHistory f2r(0);\nHistory n1l(0);\nHistory n2l(0);\nHistory n1r(0);\nHistory n2r(0);\nHistory elpl(0);\nHistory elpr(0);\nHistory ehpl(0);\nHistory ehpr(0);\nHistory cz0(0);\nHistory cz1(0);\nHistory cz2(0);\nHistory cz3(0);\nHistory cz4(0);\nHistory cz5(0);\nHistory cz6(0);\nHistory cz7(0);\nHistory lv_in(0);\nHistory lv_out(0);\nHistory lv_g(1);\n\nDelay dl_l(400000);\nDelay dl_r(400000);\nDelay cb0(8192);\nDelay cb1(8192);\nDelay cb2(8192);\nDelay cb3(8192);\nDelay cb4(8192);\nDelay cb5(8192);\nDelay cb6(8192);\nDelay cb7(8192);\nDelay ap0(3200);\nDelay ap1(3200);\nDelay ap2(3200);\nDelay ap3(3200);\nDelay tp_l(100000);\nDelay tp_r(100000);\n\nsr = samplerate;\nxl = in1;\nxr = in2;\n\n// ---------------------------------------------------------------- tempo (samples per beat) from the beat phasor\ndbp = in4 - h_pbeat;\ndbp = dbp + (dbp < -0.5);\ndok = (dbp > 0.000001 && dbp < 0.005) ? 1 : 0;\ndinv = 1 / max(dbp, 0.000001);\nspbfirst = (h_spb < 1) ? 1 : 0;\nspbn = h_spb + dok * (spbfirst * (dinv - h_spb) + (1 - spbfirst) * (dinv - h_spb) * 0.002);\nspbdef = sr * 0.5;\nspbok = (spbn > 2000) ? 1 : 0;\nspb = spbok * spbn + (1 - spbok) * spbdef;\n\n// ---------------------------------------------------------------- transport and song position\n// The beat phasor (in4) runs only while Live plays, and counts the beats. Which beat of the song it is comes\n// from the 64-bar phasor (in3) when that one moves in step with the beat phasor, otherwise from Live's song\n// time (p_sbeat, sent by the core script).\nbwrap = (in4 - h_pbeat < -0.5) ? 1 : 0;\nbback = (in4 - h_pbeat > 0.5 && h_pbeat > 0.000001) ? 1 : 0;\ncb = h_cbeat + bwrap - bback;\nlb = in3 * 256;\nldf = lb - floor(lb) - in4;\nldf = ldf - floor(ldf + 0.5);\nlagree = (abs(ldf) < 0.02 && in3 != h_l2prev) ? 1 : 0;\nlconfN = lagree * min(h_lconf + 1, 100000);\nlbok = (lconfN > 256) ? 1 : 0;\nlbeat = floor(lb - in4 + 0.5);\ncb = lbok * lbeat + (1 - lbok) * cb;\nsbnew = (p_sbeat != h_lsb && p_sbeat >= 0) ? 1 : 0;\nsbcb = floor(p_sbeat - in4 + 0.5);\nsboff = abs(p_sbeat - (cb + in4));\nsbfix = (sbnew > 0.5 && lbok < 0.5 && sboff > 0.5) ? 1 : 0;\ncb = sbfix * sbcb + (1 - sbfix) * cb;\ncb = cb - 256 * floor((cb + 0.5) / 256);\npos = (cb + in4) * 0.25;\ndpos = pos - h_ppos;\ndpos = dpos + 64 * (dpos < -32);\nmoving = (dok > 0.5 && dpos > 0 && dpos < 0.001) ? 1 : 0;\nstillN = (1 - dok) * min(h_still + 1, 1000000);\nplaying = (stillN < 4096 && p_live > 0.5) ? 1 : 0;\nbar = floor(pos + 0.000001);\npbar = floor(h_ppos + 0.000001);\njump = (dok > 0.5 && playing > 0.5 && abs(dpos) >= 0.001) ? 1 : 0;      // loop brace or a jump in the song\ncross = ((moving > 0.5 || jump > 0.5) && playing > 0.5 && bar != pbar) ? 1 : 0;\nfrac = pos - bar;\nstopped = (h_wasplay > 0.5 && playing < 0.5) ? 1 : 0;\n\n// ---------------------------------------------------------------- buttons (counter changes)\nevPress = (p_ride != h_lride) ? 1 : 0;\nevDrop = (p_drop != h_ldrop) ? 1 : 0;\nevNow = (p_dropnow != h_ldropnow) ? 1 : 0;\n\n// new RIDE: it ends on the next multiple of its length in the song (a 4-bar RIDE ends on bar 5, 9, 13 ...)\nidx = floor(p_lenidx + 0.5);\ndirNow = (p_dir > 0.5) ? 1 : 0;\nholdNew = (idx > 4.5 && dirNow < 0.5) ? 1 : 0;\nidx2 = (idx > 4.5 && dirNow > 0.5) ? 2 : idx;   // Hold going down = a 4-bar fade\nlenB = pow(2, min(idx2, 4));\ninL = pos - lenB * floor(pos / lenB + 0.0000001);\nrem = lenB - inL;\nrem = rem + lenB * (rem < 0.25);       // less than a beat left: take the next one\ntotPress = holdNew * 4 + (1 - holdNew) * rem;\n// AUTO RIDE: starts by itself LENGTH bars before every 8/16/32-bar line (Hold counts as 4 bars here)\nautoOn = (p_auto > 0.5) ? 1 : 0;\naP = (p_auto < 1.5) ? 8 : ((p_auto < 2.5) ? 16 : 32);\naL = (idx > 4.5) ? 4 : lenB;\naL = min(aL, aP * 0.5);     // LENGTH as long as AUTO or longer: ride the second half\nbm = bar - aP * floor((bar + 0.5) / aP);\nautoEv = (autoOn > 0.5 && cross > 0.5 && h_ride < 0.5 && abs(bm - (aP - aL)) < 0.5 && evPress < 0.5) ? 1 : 0;\nevRide = (evPress > 0.5 || autoEv > 0.5) ? 1 : 0;\nholdNew = holdNew * (1 - autoEv);\ntotNew = autoEv * aL + (1 - autoEv) * totPress;\n\n// ---------------------------------------------------------------- the drop\n// DROP: at the next bar line. Pressed just after a bar line (a 32nd late), or with the transport stopped: right away.\nlate = (frac < 0.03) ? 1 : 0;\ndropA = (evNow > 0.5 || (evDrop > 0.5 && (playing < 0.5 || late > 0.5))) ? 1 : 0;\narmA = (h_arm > 0.5 || (evDrop > 0.5 && dropA < 0.5)) ? 1 : 0;\ndropB = (armA > 0.5 && cross > 0.5) ? 1 : 0;\nel = h_el + dpos * moving * playing * h_ride;\nendnear = (el >= h_tot - 0.000001 || (jump > 0.5 && el >= h_tot - 0.05)) ? 1 : 0;\ndropC = (h_ride > 0.5 && h_hold < 0.5 && endnear > 0.5) ? 1 : 0;\ndrop = (dropA > 0.5 || dropB > 0.5 || dropC > 0.5 || stopped > 0.5) ? 1 : 0;\n\nrideN = evRide + (1 - evRide) * (1 - drop) * h_ride;\nelN = (1 - evRide) * (1 - drop) * el;\ntotN = evRide * totNew + (1 - evRide) * h_tot;\nholdN = evRide * holdNew + (1 - evRide) * h_hold;\narmN = (1 - evRide) * (1 - drop) * armA;\nrx = elN / max(totN, 0.001);\nrx = clamp(rx, 0, 1);\ndownN = evRide * dirNow + (1 - evRide) * h_down;\nci = floor(p_curve + 0.5);\ncxl = pow(rx, 2.2);\ncxe = 1 - (1 - rx) * (1 - rx);\ncx = (ci < 0.5) ? rx : ((ci < 1.5) ? cxl : cxe);\nrt = rideN * (downN * (1 - cx) + (1 - downN) * cx);\n\n// TENSION knob: smoothed. After a drop it is ignored until it is back at 0 (the core turns it down).\nkn = clamp(p_tens * 0.01, 0, 1);\nkup = (kn > 0.02) ? 1 : 0;\nlatchN = drop * kup + (1 - drop) * h_latch * kup;\nkc = 1 - exp(-1 / (0.03 * sr));\nksN = (h_ks + (kn * (1 - latchN) - h_ks) * kc) * (1 - drop);\nt = max(ksN, rt);\nc3 = 1 - exp(-1 / (0.003 * sr));\nts = h_ts + (t - h_ts) * c3;\n\n// tail: after a drop, echo and space keep their feedback for a while, then let go (TAILS)\ntails = (p_tails > 0.5) ? 1 : 0;\ntdec = exp(-1 / (1.6 * sr));\ntailN = max(h_tail * tdec, drop * h_t * tails);\ntf = max(ts, tailN);\n\n// ---------------------------------------------------------------- FILTER (high-pass up or low-pass down)\nfa = clamp(a_fil * 0.01, 0, 1) * ts;\nlpsel = (p_ftype > 0.5) ? 1 : 0;\nfch = 20 * pow(150, fa);\nfcl = 20000 * pow(0.02, fa);\nfc = lpsel * fcl + (1 - lpsel) * fch;\nfc = min(fc, sr * 0.45);\nfg = tan(3.14159265 * fc / sr);\nfk = 1 / (0.707 + 1.3 * fa);\nfa1 = 1 / (1 + fg * (fg + fk));\nfa2 = fg * fa1;\nfa3 = fg * fa2;\nv3l = xl - f2l;\nv1l = fa1 * f1l + fa2 * v3l;\nv2l = f2l + fa2 * f1l + fa3 * v3l;\nf1lN = 2 * v1l - f1l;\nf2lN = 2 * v2l - f2l;\nhpl = xl - fk * v1l - v2l;\nv3r = xr - f2r;\nv1r = fa1 * f1r + fa2 * v3r;\nv2r = f2r + fa2 * f1r + fa3 * v3r;\nf1rN = 2 * v1r - f1r;\nf2rN = 2 * v2r - f2r;\nhpr = xr - fk * v1r - v2r;\nyl = lpsel * v2l + (1 - lpsel) * hpl;\nyr = lpsel * v2r + (1 - lpsel) * hpr;\nfw = min(1, fa * 30);\nfl = xl + (yl - xl) * fw;\nfr = xr + (yr - xr) * fw;\n\n// ---------------------------------------------------------------- NOISE (a rising wash)\nna = clamp(a_noi * 0.01, 0, 1);\nnlev = na * ts * ts * 0.2;\nnfc = min(300 * pow(25, ts), sr * 0.45);\nng = tan(3.14159265 * nfc / sr);\nnk = 0.6;\nna1 = 1 / (1 + ng * (ng + nk));\nna2 = ng * na1;\nna3 = ng * na2;\nwnl = noise();\nwnr = noise();\nu3l = wnl - n2l;\nu1l = na1 * n1l + na2 * u3l;\nu2l = n2l + na2 * n1l + na3 * u3l;\nn1lN = 2 * u1l - n1l;\nn2lN = 2 * u2l - n2l;\nu3r = wnr - n2r;\nu1r = na1 * n1r + na2 * u3r;\nu2r = n2r + na2 * n1r + na3 * u3r;\nn1rN = 2 * u1r - n1r;\nn2rN = 2 * u2r - n2r;\nnzl = u1l * nlev;\nnzr = u1r * nlev;\n\n// ---------------------------------------------------------------- ECHO (ping-pong, in time with the song)\nea = clamp(a_ech * 0.01, 0, 1);\nesend = ea * ts;\nefb = min(0.85, 0.35 + 0.5 * tf * (0.4 + 0.6 * ea));\nei = floor(p_etime + 0.5);\nemul = (ei < 0.5) ? 0.25 : ((ei < 1.5) ? 0.5 : ((ei < 2.5) ? 0.75 : 1));\nedt = clamp(spb * emul, 16, 390000);\netg = h_et + (edt - h_et) * 0.0005;\netfirst = (h_et < 1) ? 1 : 0;\net = etfirst * edt + (1 - etfirst) * etg;\nerl = dl_l.read(et);\nerr = dl_r.read(et);\nclp = 1 - exp(-6.2831853 * 3500 / sr);\nchp = 1 - exp(-6.2831853 * 120 / sr);\nelplN = elpl + (erl - elpl) * clp;\nelprN = elpr + (err - elpr) * clp;\nehplN = ehpl + (elplN - ehpl) * chp;\nehprN = ehpr + (elprN - ehpr) * chp;\nedl = elplN - ehplN;\nedr = elprN - ehprN;\nemono = (fl + fr) * 0.5 * esend;\ndl_l.write(tanh(emono + efb * edr));\ndl_r.write(tanh(efb * edl));\n\n// ---------------------------------------------------------------- SPACE (a big wash that grows)\nsa = clamp(a_spa * 0.01, 0, 1);\nssend = sa * pow(ts, 1.5);\nsfb = 0.75 + 0.22 * tf * (0.5 + 0.5 * sa);\nsdamp = 0.35;\nss = sr / 44100;\n// riser tone: a sweep from low to high\nra = clamp(a_ris * 0.01, 0, 1);\nrf = 70 * pow(28, ts);\nrph = h_rph + rf / sr;\nrph = rph - floor(rph);\nros = sin(6.2831853 * rph) + 0.35 * sin(12.5663706 * rph);\nrlev = ra * pow(ts, 1.5) * 0.12;\nrz = ros * rlev;\nsin1 = (fl + fr) * 0.5 * ssend + (nzl + nzr) * 0.25 * sa + rz * 0.5 * sa;\ncy0 = cb0.read(1116 * ss);\ncy1 = cb1.read(1188 * ss);\ncy2 = cb2.read(1277 * ss);\ncy3 = cb3.read(1356 * ss);\ncy4 = cb4.read(1139 * ss);\ncy5 = cb5.read(1211 * ss);\ncy6 = cb6.read(1300 * ss);\ncy7 = cb7.read(1379 * ss);\ncz0N = cz0 + (cy0 - cz0) * (1 - sdamp);\ncz1N = cz1 + (cy1 - cz1) * (1 - sdamp);\ncz2N = cz2 + (cy2 - cz2) * (1 - sdamp);\ncz3N = cz3 + (cy3 - cz3) * (1 - sdamp);\ncz4N = cz4 + (cy4 - cz4) * (1 - sdamp);\ncz5N = cz5 + (cy5 - cz5) * (1 - sdamp);\ncz6N = cz6 + (cy6 - cz6) * (1 - sdamp);\ncz7N = cz7 + (cy7 - cz7) * (1 - sdamp);\ncb0.write(sin1 + cz0N * sfb);\ncb1.write(sin1 + cz1N * sfb);\ncb2.write(sin1 + cz2N * sfb);\ncb3.write(sin1 + cz3N * sfb);\ncb4.write(sin1 + cz4N * sfb);\ncb5.write(sin1 + cz5N * sfb);\ncb6.write(sin1 + cz6N * sfb);\ncb7.write(sin1 + cz7N * sfb);\ncl = (cy0 + cy1 + cy2 + cy3) * 0.25;\ncr = (cy4 + cy5 + cy6 + cy7) * 0.25;\nao0 = ap0.read(556 * ss);\nap0.write(cl + ao0 * 0.5);\nsl1 = ao0 - cl;\nao1 = ap1.read(441 * ss);\nap1.write(sl1 + ao1 * 0.5);\nspl = ao1 - sl1;\nao2 = ap2.read(579 * ss);\nap2.write(cr + ao2 * 0.5);\nsr1 = ao2 - cr;\nao3 = ap3.read(464 * ss);\nap3.write(sr1 + ao3 * 0.5);\nspr = ao3 - sr1;\n\n// ---------------------------------------------------------------- CHOP (the sound cuts up faster near the end)\nca = clamp(a_chp * 0.01, 0, 1);\ncdepth = ca * clamp((ts - 0.5) * 4, 0, 1) * playing;\ncdiv = (ts > 0.9) ? 32 : ((ts > 0.75) ? 16 : 8);\ncph = pos * cdiv;\ncfr = cph - floor(cph);\ngopen = (cfr < 0.5) ? 1 : 0;\ngtarget = 1 - cdepth * (1 - gopen);\ncg = 1 - exp(-1 / (0.0015 * sr));\ncgate = h_gate + (gtarget - h_gate) * cg;\ndl = fl * cgate;\ndr = fr * cgate;\n\n// ---------------------------------------------------------------- WIDE (the sound opens up)\nwa = clamp(a_wid * 0.01, 0, 1);\nsideg = 1 + wa * ts * 1.2;\nmid = (dl + dr) * 0.5;\nside = (dl - dr) * 0.5 * sideg;\n\n// ---------------------------------------------------------------- out\n// TAILS off: echo and space are cut at the drop\nwgt = tails + (1 - tails) * min(1, ts * 20);\nwg = h_wg + (wgt - h_wg) * c3;\npre1 = mid + side + (edl * 0.5 + spl * 0.55) * wg + nzl + rz;\npre2 = mid - side + (edr * 0.5 + spr * 0.55) * wg + nzr + rz;\n// level keeper: while TENSION or a tail is in, the output is never louder than what comes in\n// (measured over 0.3 s). It only turns down, at most 9 dB, and does nothing at TENSION 0.\nlc = 1 - exp(-1 / (0.3 * sr));\nlvinN = lv_in + ((xl * xl + xr * xr) - lv_in) * lc;\nlvoutN = lv_out + ((pre1 * pre1 + pre2 * pre2) - lv_out) * lc;\ngraw = sqrt((lvinN + 0.0000001) / (lvoutN + 0.0000001));\ngk = clamp(graw, 0.35, 1);\nact = min(1, max(ts, tailN) * 8);\ngtar = 1 - act * (1 - gk);\nlgc = 1 - exp(-1 / (0.05 * sr));\nlvgN = lv_g + (gtar - lv_g) * lgc;\nkp1 = pre1 * lvgN;\nkp2 = pre2 * lvgN;\n// just before the drop (build-ups only): silence, or a tape stop (the sound slows down to a halt)\ntoDrop = rideN * (1 - holdN) * (totN - elN) + (1 - rideN * (1 - holdN)) * 99;\ntoDrop = min(toDrop, armN * (1 - frac) + (1 - armN) * 99);\nue = floor(p_end + 0.5);\nupmode = (1 - downN * rideN) * playing;\ngapw = (ue == 1) * 0.125 + (ue == 2) * 0.25;\ntapew = (ue == 3) * 0.125 + (ue == 4) * 0.25;\ningap = (gapw > 0 && toDrop <= gapw && upmode > 0.5) ? 1 : 0;\ngg = h_gap + ((1 - ingap) - h_gap) * (1 - exp(-1 / (0.002 * sr)));\ntu = clamp(1 - toDrop / max(tapew, 0.001), 0, 1) * (tapew > 0) * upmode;\ntws = tapew * 4 * spb;\ntdl = clamp(tws * tu * tu * 0.5, 1, 99000);\ntp_l.write(kp1);\ntp_r.write(kp2);\ntrl = tp_l.read(tdl);\ntrr = tp_r.read(tdl);\nton = (tu > 0) ? 1 : 0;\nout1 = (kp1 + (trl * (1 - tu * tu * 0.6) - kp1) * ton) * gg;\nout2 = (kp2 + (trr * (1 - tu * tu * 0.6) - kp2) * ton) * gg;\n// for the display (core script, via snapshot~)\nout3 = t;\nout4 = rideN * (totN - elN);\nout5 = rideN + 2 * holdN + 4 * armN + 8 * (1 - playing) + 16 * downN * rideN + 32 * ingap + 64 * ton;\nout6 = h_drops + drop;\nout7 = tailN;\nout8 = pos;\nout9 = totN;\n\n// ---------------------------------------------------------------- remember for the next sample\nh_ppos = pos;\nh_pbeat = in4;\nh_down = downN;\nh_rph = rph;\nh_gap = gg;\nh_cbeat = cb;\nh_l2prev = in3;\nh_lconf = lconfN;\nh_lsb = p_sbeat;\nh_spb = spbn;\nh_still = stillN;\nh_wasplay = playing;\nh_ride = rideN;\nh_el = elN;\nh_tot = totN;\nh_hold = holdN;\nh_arm = armN;\nh_latch = latchN;\nh_ks = ksN;\nh_ts = ts;\nh_t = t;\nh_tail = tailN;\nh_drops = h_drops + drop;\nh_lride = p_ride;\nh_ldrop = p_drop;\nh_ldropnow = p_dropnow;\nh_gate = cgate;\nh_wg = wg;\nh_et = et;\nf1l = f1lN;\nf2l = f2lN;\nf1r = f1rN;\nf2r = f2rN;\nn1l = n1lN;\nn2l = n2lN;\nn1r = n1rN;\nn2r = n2rN;\nelpl = elplN;\nelpr = elprN;\nehpl = ehplN;\nehpr = ehprN;\ncz0 = cz0N;\ncz1 = cz1N;\ncz2 = cz2N;\ncz3 = cz3N;\ncz4 = cz4N;\ncz5 = cz5N;\ncz6 = cz6N;\ncz7 = cz7N;\nlv_in = lvinN;\nlv_out = lvoutN;\nlv_g = lvgN;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "numinlets": 4,
         "numoutlets": 9,
         "outlettype": [
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          "",
          ""
         ],
         "patching_rect": [
          20.0,
          60.0,
          900.0,
          700.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "newobj",
         "text": "in 1",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20.0,
          20.0,
          30.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "text": "in 2",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          80.0,
          20.0,
          30.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "text": "in 3",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          140.0,
          20.0,
          30.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "newobj",
         "text": "in 4",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200.0,
          20.0,
          30.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-10",
         "maxclass": "newobj",
         "text": "out 1",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-11",
         "maxclass": "newobj",
         "text": "out 2",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          80.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-12",
         "maxclass": "newobj",
         "text": "out 3",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          140.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-13",
         "maxclass": "newobj",
         "text": "out 4",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          200.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-14",
         "maxclass": "newobj",
         "text": "out 5",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          260.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-15",
         "maxclass": "newobj",
         "text": "out 6",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          320.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-16",
         "maxclass": "newobj",
         "text": "out 7",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          380.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-17",
         "maxclass": "newobj",
         "text": "out 8",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          440.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-18",
         "maxclass": "newobj",
         "text": "out 9",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          500.0,
          780.0,
          40.0,
          22.0
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-2",
          0
         ],
         "destination": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          0
         ],
         "destination": [
          "obj-1",
          1
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-4",
          0
         ],
         "destination": [
          "obj-1",
          2
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-5",
          0
         ],
         "destination": [
          "obj-1",
          3
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          0
         ],
         "destination": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          1
         ],
         "destination": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          2
         ],
         "destination": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          3
         ],
         "destination": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          4
         ],
         "destination": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          5
         ],
         "destination": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          6
         ],
         "destination": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          7
         ],
         "destination": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          8
         ],
         "destination": [
          "obj-18",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugin~ 1 2",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      20,
      20,
      120,
      22
     ],
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugout~ 1 2",
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      190,
      20,
      120,
      22
     ],
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "phasor~ 122880 ticks @lock 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      360,
      20,
      120,
      22
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "phasor~ 4n @lock 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      530,
      20,
      120,
      22
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "patching_rect": [
      700,
      20,
      120,
      22
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      870,
      20,
      120,
      22
     ],
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      20,
      80,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js ov_core.js",
     "numinlets": 2,
     "numoutlets": 8,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      1210,
      20,
      120,
      22
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ready_in",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      60,
      80,
      22
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r nachtbus_link",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      60,
      120,
      22
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s nachtbus_linkreq",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      360,
      60,
      120,
      22
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s overstap_next",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      530,
      60,
      120,
      22
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "metro 66",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      700,
      60,
      120,
      22
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b b b b b",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      870,
      60,
      120,
      22
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      1040,
      60,
      120,
      22
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      60,
      120,
      22
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      20,
      100,
      120,
      22
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      100,
      120,
      22
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      360,
      100,
      120,
      22
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      100,
      120,
      22
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      700,
      100,
      120,
      22
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      100,
      120,
      22
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      1040,
      100,
      120,
      22
     ],
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      100,
      120,
      22
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      20,
      140,
      120,
      22
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      140,
      120,
      22
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      360,
      140,
      120,
      22
     ],
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sv 6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      140,
      120,
      22
     ],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OVERSTAP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      140,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      1.0,
      88.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v1.2.1",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      140,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      16.0,
      60.0,
      10.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LENGTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      140,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      29.0,
      88.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "len_head",
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1210,
      140,
      88.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      42.0,
      88.0,
      15.0
     ],
     "varname": "ride_len",
     "annotation": "How long RIDE builds up. It always ends on a bar line of that size in your song: a 4-bar RIDE ends on bar 5, 9, 13 and so on, an 8-bar RIDE on bar 9, 17, 25. Hold = builds up for 4 bars and stays at the top until you press DROP.",
     "annotation_name": "Length",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Length",
       "parameter_shortname": "Length",
       "parameter_type": 2,
       "parameter_enum": [
        "1 bar",
        "2 bars",
        "4 bars",
        "8 bars",
        "16 bars",
        "Hold"
       ],
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ]
      }
     },
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lenidx",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      180,
      120,
      22
     ],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt len",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      180,
      120,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "RIDE",
     "texton": "RIDE",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      61.0,
      88.0,
      28.0
     ],
     "varname": "btn_ride",
     "parameter_enable": 1,
     "annotation": "Starts a build-up: TENSION climbs to 100% until the end of LENGTH, then drops on the bar line. The button stays lit while it rides. Press Play in Live first: the ride waits for the transport. You can map it to a key or a pad.",
     "annotation_name": "Ride",
     "fontsize": 13.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Ride",
       "parameter_shortname": "RIDE",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend ride",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      180,
      120,
      22
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "DROP",
     "texton": "DROP",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      93.0,
      88.0,
      20.0
     ],
     "varname": "btn_drop",
     "parameter_enable": 1,
     "annotation": "Drops on the next bar line: TENSION goes straight back to 0 (the knob too). Press again while it is lit to drop right now. Pressed just after a bar line, it drops right away.",
     "annotation_name": "Drop",
     "fontsize": 10.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Drop",
       "parameter_shortname": "DROP",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend drop",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      180,
      120,
      22
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "TAILS",
     "texton": "TAILS",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1040,
      180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      117.0,
      88.0,
      15.0
     ],
     "varname": "tails",
     "parameter_enable": 1,
     "annotation": "On: after the drop the echo and the space ring on for a moment (a throw). Off: they stop at the drop too.",
     "annotation_name": "Tails",
     "fontsize": 8.5,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Tails",
       "parameter_shortname": "TAILS",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 1,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_tails",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      180,
      120,
      22
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt tails",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      220,
      120,
      22
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "LINK",
     "texton": "LINK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      220,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      136.0,
      42.0,
      15.0
     ],
     "varname": "link",
     "parameter_enable": 1,
     "annotation": "Listens to NACHTBUS on the chosen bus. When NACHTBUS switches to another pattern (A-H), OVERSTAP drops on that same bar line. Queue the next pattern in NACHTBUS during a RIDE or HOLD and the drop lands exactly where the new part starts.",
     "annotation_name": "Link",
     "fontsize": 8.5,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Link",
       "parameter_shortname": "LINK",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 1,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkon",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      220,
      120,
      22
     ],
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      530,
      220,
      42.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      50.0,
      136.0,
      42.0,
      15.0
     ],
     "varname": "link_bus",
     "annotation": "Which NACHTBUS to listen to: the one set to the same Link Bus.",
     "annotation_name": "Link Bus",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Link Bus",
       "parameter_shortname": "Bus",
       "parameter_type": 2,
       "parameter_enum": [
        "BUS A",
        "BUS B",
        "BUS C",
        "BUS D",
        "BUS E",
        "BUS F",
        "BUS G",
        "BUS H"
       ],
       "parameter_mmax": 7.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkbus",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      220,
      120,
      22
     ],
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      870,
      220,
      88.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      153.0,
      88.0,
      13.0
     ],
     "varname": "next_pat",
     "annotation": "With LINK on: the NACHTBUS pattern that starts at the drop. OVERSTAP tells NACHTBUS in the last bar of a RIDE (or when DROP waits for the bar line), so the new pattern starts exactly where OVERSTAP drops. keep = OVERSTAP does not choose. Needs NACHTBUS v2.10.4 or later.",
     "annotation_name": "Next Pattern",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Next Pattern",
       "parameter_shortname": "Next",
       "parameter_type": 2,
       "parameter_enum": [
        "Next: keep",
        "Next: A",
        "Next: B",
        "Next: C",
        "Next: D",
        "Next: E",
        "Next: F",
        "Next: G",
        "Next: H"
       ],
       "parameter_mmax": 8.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt next",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      220,
      120,
      22
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend active",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      220,
      120,
      22
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      20,
      260,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      6.0,
      82.0,
      96.0
     ],
     "varname": "tension",
     "annotation": "The one knob. Turn it up and everything that builds tension comes in together: the filter closes, noise rises, echo and space grow, the sound opens up. How much of each comes in is set on the right. RIDE turns it up for you, in time; DROP brings it back to 0 on the bar line.",
     "annotation_name": "Tension",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Tension",
       "parameter_shortname": "TENSION",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_tens",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      260,
      120,
      22
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt tens",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      260,
      120,
      22
     ],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Turn it by hand,",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      260,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      108.0,
      84.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "tens_hint_0",
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "or press RIDE: it",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      260,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      119.0,
      84.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "tens_hint_1",
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "builds up and drops",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      260,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      130.0,
      84.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "tens_hint_2",
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "on the bar line.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      260,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      141.0,
      84.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "tens_hint_3",
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      260,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      184.0,
      1.0,
      214.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_view",
     "bgcolor": [
      0.15,
      0.15,
      0.15,
      1.0
     ],
     "border": 1,
     "rounded": 6,
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "ov_view.js",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20,
      300,
      206,
      157
     ],
     "presentation": 1,
     "presentation_rect": [
      188.0,
      5.0,
      206.0,
      157.0
     ],
     "varname": "view",
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      300,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      402.0,
      1.0,
      260.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_fx",
     "bgcolor": [
      0.15,
      0.15,
      0.15,
      1.0
     ],
     "border": 1,
     "rounded": 6,
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      406.0,
      4.0,
      60.0,
      48.0
     ],
     "varname": "fx_fil",
     "annotation": "How much FILTER comes in when TENSION goes up. The filter. High-pass: bass and body are taken away from the bottom up (the classic build-up). Low-pass: the sound gets darker and muffled. 0 = no filter.",
     "annotation_name": "Filter",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter",
       "parameter_shortname": "Filter",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        70.0
       ]
      }
     },
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_fil",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      300,
      120,
      22
     ],
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt fil",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      300,
      120,
      22
     ],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      870,
      300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      470.0,
      4.0,
      60.0,
      48.0
     ],
     "varname": "fx_noi",
     "annotation": "How much NOISE comes in when TENSION goes up. A rising noise wash, like wind that gets brighter. 0 = no noise.",
     "annotation_name": "Noise",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Noise",
       "parameter_shortname": "Noise",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        40.0
       ]
      }
     },
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_noi",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      300,
      120,
      22
     ],
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt noi",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      300,
      120,
      22
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      20,
      340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      534.0,
      4.0,
      60.0,
      48.0
     ],
     "varname": "fx_ech",
     "annotation": "How much ECHO comes in when TENSION goes up. Echoes in time with the song, bouncing left and right. They get longer as TENSION rises. 0 = no echo.",
     "annotation_name": "Echo",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo",
       "parameter_shortname": "Echo",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        50.0
       ]
      }
     },
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_ech",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      340,
      120,
      22
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt ech",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      340,
      120,
      22
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      530,
      340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      598.0,
      4.0,
      60.0,
      48.0
     ],
     "varname": "fx_ris",
     "annotation": "How much RISER comes in when TENSION goes up. A tone that sweeps up from low to high. 0 = no riser.",
     "annotation_name": "Riser",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Riser",
       "parameter_shortname": "Riser",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_ris",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      340,
      120,
      22
     ],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt ris",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      340,
      120,
      22
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1040,
      340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      406.0,
      76.0,
      60.0,
      48.0
     ],
     "varname": "fx_spa",
     "annotation": "How much SPACE comes in when TENSION goes up. A big room that grows around the sound. 0 = no space.",
     "annotation_name": "Space",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Space",
       "parameter_shortname": "Space",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        40.0
       ]
      }
     },
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_spa",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      340,
      120,
      22
     ],
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt spa",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      380,
      120,
      22
     ],
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      190,
      380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      470.0,
      76.0,
      60.0,
      48.0
     ],
     "varname": "fx_chp",
     "annotation": "How much CHOP comes in when TENSION goes up. Above half TENSION the sound is cut up in 8ths, then 16ths, then 32nds: a roll into the drop. 0 = off.",
     "annotation_name": "Chop",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chop",
       "parameter_shortname": "Chop",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_chp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      380,
      120,
      22
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt chp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      380,
      120,
      22
     ],
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      700,
      380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      534.0,
      76.0,
      60.0,
      48.0
     ],
     "varname": "fx_wid",
     "annotation": "How much WIDE comes in when TENSION goes up. The sound gets wider in stereo. 0 = no change.",
     "annotation_name": "Wide",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Wide",
       "parameter_shortname": "Wide",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        30.0
       ]
      }
     },
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend a_wid",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      380,
      120,
      22
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt wid",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      380,
      120,
      22
     ],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1210,
      380,
      60.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      406.0,
      54.0,
      60.0,
      15.0
     ],
     "varname": "filter_type",
     "annotation": "High-pass: thins the sound from the bottom up. Low-pass: makes it darker from the top down.",
     "annotation_name": "Filter Type",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Type",
       "parameter_shortname": "Type",
       "parameter_type": 2,
       "parameter_enum": [
        "High-pass",
        "Low-pass"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ftype",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      420,
      120,
      22
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt ftype",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      420,
      120,
      22
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      420,
      60.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      534.0,
      54.0,
      60.0,
      15.0
     ],
     "varname": "echo_time",
     "annotation": "Time between echoes, in time with the song. 1/8 dot = dotted eighth, the classic dub echo.",
     "annotation_name": "Echo Time",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Time",
       "parameter_shortname": "Time",
       "parameter_type": 2,
       "parameter_enum": [
        "1/16",
        "1/8",
        "1/8 dot",
        "1/4"
       ],
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ]
      }
     },
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_etime",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      420,
      120,
      22
     ],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt etime",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      420,
      120,
      22
     ],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "How much of",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      598.0,
      110.0,
      64.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "fx_hint_0",
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "each effect",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      598.0,
      121.0,
      64.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "fx_hint_1",
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "comes in with",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      598.0,
      132.0,
      64.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "fx_hint_2",
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TENSION.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      460,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      598.0,
      143.0,
      64.0,
      12.0
     ],
     "fontsize": 8.0,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "fx_hint_3",
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      460,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      666.0,
      1.0,
      130.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_shape",
     "bgcolor": [
      0.15,
      0.15,
      0.15,
      1.0
     ],
     "border": 1,
     "rounded": 6,
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "PRESET",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      460,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      3.0,
      120.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "preset_head",
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      530,
      460,
      122.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      16.0,
      122.0,
      15.0
     ],
     "varname": "preset",
     "annotation": "Fills in the effect knobs, the filter type, echo time, curve and what happens before the drop. Dub: lots of echo and space. Rave: noise, riser, chop and a beat of silence. Subtle: a little of everything. Dark: low-pass, big space and a tape stop. Custom: leaves your knobs alone. Change anything afterwards.",
     "annotation_name": "Preset",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Preset",
       "parameter_shortname": "Preset",
       "parameter_type": 2,
       "parameter_enum": [
        "Custom",
        "Dub",
        "Rave",
        "Subtle",
        "Dark"
       ],
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend preset",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      460,
      120,
      22
     ],
     "id": "obj-94"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CURVE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      460,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      35.0,
      120.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "curve_head",
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1040,
      460,
      122.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      48.0,
      122.0,
      15.0
     ],
     "varname": "curve",
     "annotation": "How RIDE climbs. Even: the same speed all the way. Late: slow at first, steep at the end. Early: fast at first, then it levels off.",
     "annotation_name": "Curve",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Curve",
       "parameter_shortname": "Curve",
       "parameter_type": 2,
       "parameter_enum": [
        "Even",
        "Late (steep end)",
        "Early (fast start)"
       ],
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_curve",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      460,
      120,
      22
     ],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt curve",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      500,
      120,
      22
     ],
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DIRECTION",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      67.0,
      120.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "dir_head",
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      500,
      122.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      80.0,
      122.0,
      15.0
     ],
     "varname": "direction",
     "annotation": "Up: RIDE builds up from nothing to full and drops. Down: RIDE starts at full and goes back to nothing over LENGTH, for a break or an outro (Hold = 4 bars).",
     "annotation_name": "Direction",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Direction",
       "parameter_shortname": "Dir",
       "parameter_type": 2,
       "parameter_enum": [
        "Up (build-up)",
        "Down (fade out)"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_dir",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      500,
      120,
      22
     ],
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt dir",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      500,
      120,
      22
     ],
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BEFORE THE DROP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      99.0,
      120.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "end_head",
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1040,
      500,
      122.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      112.0,
      122.0,
      15.0
     ],
     "varname": "before_drop",
     "annotation": "What happens just before the drop of a RIDE (or a waiting DROP). Silence: everything goes quiet, then the drop hits. Tape stop: the sound slows down to a halt, like a record player switched off.",
     "annotation_name": "Before Drop",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Before Drop",
       "parameter_shortname": "Before",
       "parameter_type": 2,
       "parameter_enum": [
        "Nothing",
        "Silence 1/2 beat",
        "Silence 1 beat",
        "Tape stop 1/2 beat",
        "Tape stop 1 beat"
       ],
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_end",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      500,
      120,
      22
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt end",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      540,
      120,
      22
     ],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "AUTO RIDE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      540,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      131.0,
      120.0,
      12.0
     ],
     "fontsize": 8.5,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "auto_head",
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      540,
      122.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      670.0,
      144.0,
      122.0,
      15.0
     ],
     "varname": "auto_ride",
     "annotation": "RIDE starts by itself, so the drop lands on every 8th, 16th or 32nd bar line of your song, also in a loop. It starts LENGTH bars before that line (Hold counts as 4 bars). Is LENGTH as long as the AUTO distance or longer, it rides the second half (4 bars when every 8). You can still press RIDE and DROP yourself.",
     "annotation_name": "Auto Ride",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Auto Ride",
       "parameter_shortname": "Auto",
       "parameter_type": 2,
       "parameter_enum": [
        "Off",
        "Every 8 bars",
        "Every 16 bars",
        "Every 32 bars"
       ],
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_auto",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      540,
      120,
      22
     ],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt auto",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      540,
      120,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route fil noi ech ris spa chp wid ftype etime end curve",
     "numinlets": 1,
     "numoutlets": 12,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      870,
      540,
      120,
      22
     ],
     "id": "obj-111"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      1
     ],
     "destination": [
      "obj-1",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      1
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-1",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-1",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      2
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-9",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      5
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      6
     ],
     "destination": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      2
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      3
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      1
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      4
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      2
     ],
     "destination": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      5
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      3
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      6
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      4
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      7
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      5
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      8
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      6
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      2
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      3
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      4
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      1
     ],
     "destination": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-67",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-73",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-76",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-98",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-100",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      7
     ],
     "destination": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      1
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      2
     ],
     "destination": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      3
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      4
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      5
     ],
     "destination": [
      "obj-75",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      6
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      7
     ],
     "destination": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      8
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      9
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      10
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-93",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-33": [
    "Length",
    "Length",
    0
   ],
   "obj-36": [
    "Ride",
    "RIDE",
    0
   ],
   "obj-38": [
    "Drop",
    "DROP",
    0
   ],
   "obj-40": [
    "Tails",
    "TAILS",
    0
   ],
   "obj-43": [
    "Link",
    "LINK",
    0
   ],
   "obj-45": [
    "Link Bus",
    "Bus",
    0
   ],
   "obj-47": [
    "Next Pattern",
    "Next",
    0
   ],
   "obj-50": [
    "Tension",
    "TENSION",
    0
   ],
   "obj-60": [
    "Filter",
    "Filter",
    0
   ],
   "obj-63": [
    "Noise",
    "Noise",
    0
   ],
   "obj-66": [
    "Echo",
    "Echo",
    0
   ],
   "obj-69": [
    "Riser",
    "Riser",
    0
   ],
   "obj-72": [
    "Space",
    "Space",
    0
   ],
   "obj-75": [
    "Chop",
    "Chop",
    0
   ],
   "obj-78": [
    "Wide",
    "Wide",
    0
   ],
   "obj-81": [
    "Filter Type",
    "Type",
    0
   ],
   "obj-84": [
    "Echo Time",
    "Time",
    0
   ],
   "obj-93": [
    "Preset",
    "Preset",
    0
   ],
   "obj-96": [
    "Curve",
    "Curve",
    0
   ],
   "obj-100": [
    "Direction",
    "Dir",
    0
   ],
   "obj-104": [
    "Before Drop",
    "Before",
    0
   ],
   "obj-108": [
    "Auto Ride",
    "Auto",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "Tension",
      "Ride",
      "Drop",
      "Length",
      "Filter",
      "Noise",
      "Echo",
      "Riser"
     ]
    }
   },
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "ov_core.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "ov_view.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "project": {
   "version": 1,
   "creationdate": 3590052493,
   "modificationdate": 3590052493,
   "viewrect": [
    0.0,
    0.0,
    300.0,
    500.0
   ],
   "autoorganize": 1,
   "hideprojectwindow": 1,
   "showdependencies": 1,
   "autolocalize": 0,
   "contents": {
    "patchers": {}
   },
   "layout": {},
   "searchpath": {},
   "detailsvisible": 0,
   "amxdtype": 1633771873,
   "readonly": 0,
   "devpathtype": 0,
   "devpath": ".",
   "sortmode": 0,
   "viewmode": 0,
   "includepackages": 0
  },
  "latency": 0,
  "is_mpe": 0,
  "minimum_live_version": "",
  "minimum_max_version": "",
  "platform_compatibility": 0,
  "autosave": 0
 }
}