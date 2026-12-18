# Parameter table shared by the amxd builder and nb_engine.js
# (varname, longname, shortname, section, type, min, max, default, unitstyle, units/enum, exponent, roll(lo,hi) or None, genparam)
# unitstyle: 0 int 1 float 2 ms 3 Hz 4 dB 5 % 7 st 8 note 9 custom
ENGINE = [
 # Kick / Sub
 ("kick_tune","Kick Tune","Tune",0,"f",30,80,46,3,None,1.0,(38,58),"p_ktune"),
 ("kick_sweep","Kick Sweep","Sweep",0,"f",60,300,110,3,None,1.5,(80,200),"p_ksweep"),
 ("kick_dec","Kick Decay","Kick Dec",0,"f",60,600,170,2,None,1.5,(110,320),"p_kdec"),
 ("kick_knock","Kick Knock","Knock",0,"f",-48,-6,-18,4,None,1.0,(-36,-10),"p_knock"),
 ("sub_note","Sub Note","Sub Note",0,"i",24,43,38,8,None,1.0,None,"p_subnote"),
 ("kick_drive","Kick Sub Drive","Drive",0,"f",1,4,1.8,9,"%0.1f x",1.0,(1.2,2.8),"p_drive"),
 ("duck","Duck Amount","Duck",0,"f",0,100,70,5,None,1.0,(40,90),"p_duck"),
 ("duck_time","Duck Time","Duck Time",0,"f",20,400,120,2,None,1.5,(70,260),"p_dtime"),
 # Chord / Filter
 ("root","Key","Key",1,"e",0,11,2,None,["C","C#","D","D#","E","F","F#","G","G#","A","A#","B"],1.0,None,"p_root"),
 ("detune","Chord Detune","Detune",1,"f",0,30,7,9,"%0.1f ct",1.0,(3,14),"p_detune"),
 ("stab_dec","Stab Decay","Stab Dec",1,"f",50,1000,220,2,None,1.5,(120,600),"p_sdec"),
 ("cutoff","Filter Cutoff","Cutoff",1,"f",100,8000,700,3,None,3.0,(350,1600),"p_cutoff"),
 ("res","Filter Resonance","Res",1,"f",0,0.6,0.25,1,None,1.0,(0.1,0.45),"p_res"),
 ("lfo_rate","Filter LFO Rate","LFO Rate",1,"e",0,5,3,None,["1/2 bar","1 bar","2 bars","4 bars","8 bars","16 bars"],1.0,(2,5),"p_lrate"),
 ("lfo_depth","Filter LFO Depth","LFO Depth",1,"f",0,3,1.2,9,"%0.2f oct",1.0,(0.6,2.2),"p_ldepth"),
 ("lfo_shape","Filter LFO Shape","LFO Shape",1,"e",0,3,0,None,["Tri","Sine","Ramp","S&H"],1.0,(0,3),"p_lshape"),
 # Echo / Room
 ("echo_time","Echo Time","Echo Time",2,"e",0,10,6,None,["1/16T","1/16","1/8T","1/16D","1/8","1/4T","1/8D","1/4","1/2T","1/4D","1/2"],1.0,(4,9),"p_etime"),
 ("feedback","Echo Feedback","Feedback",2,"f",0,90,62,5,None,1.0,(45,78),"p_fb"),
 ("echo_lc","Echo Low Cut","Echo LC",2,"f",20,1000,250,3,None,2.0,(120,500),"p_elc"),
 ("echo_hc","Echo High Cut","Echo HC",2,"f",500,8000,2000,3,None,2.0,(1200,4000),"p_ehc"),
 ("room_dec","Room Decay","Room Dec",2,"f",0.5,12,4.5,9,"%0.1f s",1.5,(2.5,8),"p_rdec"),
 ("room_lp","Room Low Pass","Room LP",2,"f",800,12000,3000,3,None,2.0,(1800,6000),"p_rlp"),
 ("predelay","Room Pre-Delay","Pre-Delay",2,"f",0,120,30,2,None,1.0,(10,70),"p_pred"),
 ("room_lc","Room Low Cut","Room LC",2,"f",20,600,180,3,None,2.0,(100,350),"p_rlc"),
 # Hats
 ("open_dec","Open Hat Decay","Open Dec",3,"f",20,400,110,2,None,1.5,(60,220),"p_odec"),
 ("closed_dec","Closed Hat Decay","Closed Dec",3,"f",4,60,12,2,None,1.5,(6,30),"p_cdec"),
 ("open_lvl","Open Hat Level","Open Lvl",3,"f",0,1,0.85,1,None,1.0,(0.5,1),"p_olvl"),
 ("closed_lvl","Closed Hat Level","Closed Lvl",3,"f",0,1,0.28,1,None,1.0,(0.15,0.5),"p_clvl"),
 ("swing","Swing","Swing",3,"f",50,75,58,5,None,1.0,(52,66),"p_swing"),
 ("hat_duck","Hat Duck Amount","Hat Duck",3,"f",0,100,60,5,None,1.0,(30,85),"p_hduck"),
 ("hduck_time","Hat Duck Time","HDuck Time",3,"f",20,300,80,2,None,1.5,(40,160),"p_hdtime"),
 ("hiss","Hiss Level","Hiss",3,"f",-70,-30,-46,4,None,1.0,None,"p_hiss"),
]
MIX = [
 ("lvl_kick","Kick Level","Kick",4,"f",-70,6,-3,4,None,1.0,None,"p_lk"),
 ("lvl_sub","Sub Level","Sub",4,"f",-70,6,-14,4,None,1.0,None,"p_ls"),
 ("lvl_chord","Chord Level","Chord",4,"f",-70,6,2,4,None,1.0,None,"p_lc"),
 ("lvl_echo","Echo Return","Echo",4,"f",-70,6,-1,4,None,1.0,None,"p_le"),
 ("lvl_room","Room Return","Room",4,"f",-70,6,-4,4,None,1.0,None,"p_lr"),
 ("lvl_hats","Hats Level","Hats",4,"f",-70,6,-20,4,None,1.0,None,"p_lh"),
 ("lvl_master","Master Level","Master",4,"f",-36,6,-1,4,None,1.0,None,"p_master"),
 ("ceiling","Limiter Ceiling","Ceiling",4,"f",-24,0,-1,4,None,1.0,None,"p_ceil"),
]
BUS = [
 ("glue_thr","Glue Threshold","Glue Thr",5,"f",-40,0,-16,4,None,1.0,None,"p_gthr"),
 ("glue_ratio","Glue Ratio","Ratio",5,"f",1,10,2,9,"%0.1f:1",1.5,None,"p_gratio"),
 ("glue_att","Glue Attack","Attack",5,"f",0.1,100,10,2,None,2.0,None,"p_gatt"),
 ("glue_rel","Glue Release","Release",5,"f",10,1500,200,2,None,2.0,None,"p_grel"),
 ("glue_make","Glue Makeup","Makeup",5,"f",0,18,0,4,None,1.0,None,"p_gmake"),
 ("tilt","Tilt EQ","Tilt",5,"f",-6,6,0,4,None,1.0,None,"p_tilt"),
 ("saturate","Saturate","Saturate",5,"f",0,100,0,5,None,1.0,None,"p_sat"),
 ("width","Stereo Width","Width",5,"f",0,200,100,5,None,1.0,None,"p_width"),
]
SECTIONS = ["KICK / SUB", "CHORD / FILTER", "ECHO / ROOM", "HATS"]
LANES = ["KICK", "SUB", "CHORD", "PITCH", "OPEN HAT", "CLS HAT", "HISS"]

# ---------------- SYNTH page: one module per sound, every module uses the same 8-slot template
# row 1  BRON (source):  1 Pitch   2 Shape   3 Colour   4 Drive
# row 2  VORM (shape):   5 Attack  6 Env     7 Tone     8 Space
# sections 4..8 = KICK, SUB, CHORD, HATS, FX (nb_engine.js section numbers)
SYNTH_MODULES = ["KICK", "SUB", "CHORD", "HATS", "ECHO / ROOM"]
SYNTH = [
 # KICK
 ("k_chirp","Kick Click Pitch","Chirp",4,"f",0,2000,700,3,None,1.5,(300,1400),"p_kchirp"),
 ("k_stime","Kick Sweep Time","Sweep T",4,"f",5,80,22,2,None,1.5,(12,40),"p_kstime"),
 ("k_body","Kick Body","Body",4,"f",0,100,22,5,None,1.0,(5,45),"p_kbody"),
 ("k_click","Kick Click Level","Click",4,"f",0,200,100,5,None,1.0,(40,160),"p_kclick"),
 ("k_att","Kick Attack","Attack",4,"f",0.1,20,0.4,2,None,2.0,(0.2,3),"p_katt"),
 ("k_hold","Kick Hold","Hold",4,"f",0,60,10,2,None,1.5,(2,30),"p_khold"),
 ("k_ktone","Kick Knock Tone","Knock T",4,"f",80,1000,230,3,None,2.0,(150,500),"p_kntone"),
 ("k_room","Kick Room Send","Room",4,"f",0,50,0,5,None,1.0,(0,15),"p_kroom"),
 # SUB
 ("s_fine","Sub Fine Tune","Fine",5,"f",-50,50,0,9,"%0.0f ct",1.0,None,"p_sfine"),
 ("s_shape","Sub Shape","Shape",5,"f",0,100,0,5,None,1.0,(0,40),"p_sshape"),
 ("s_harm","Sub Harmonic","Harm",5,"f",0,100,12,5,None,1.0,(0,35),"p_sharm"),
 ("s_drive","Sub Drive Amount","Drive",5,"f",0,100,100,5,None,1.0,(30,100),"p_sdrv"),
 ("s_att","Sub Attack","Attack",5,"f",1,100,4,2,None,2.0,(2,20),"p_satt"),
 ("s_rel","Sub Release","Release",5,"f",1,200,4,2,None,2.0,(2,40),"p_srel"),
 ("s_tone","Sub Tone","Tone",5,"f",40,2000,2000,3,None,2.0,(150,2000),"p_stone"),
 ("s_duck","Sub Duck Depth","Duck",5,"f",0,100,100,5,None,1.0,(60,100),"p_sduck"),
 # CHORD
 ("c_oct","Chord Octave","Octave",6,"i",-2,2,0,0,None,1.0,None,"p_choct"),
 ("c_voices","Chord Voices","Voices",6,"e",0,2,2,None,["1 osc","2 osc","3 osc"],1.0,(1,2),"p_cvoices"),
 ("c_fdec","Filter Env Decay","Env Dec",6,"f",10,150,55,5,None,1.0,(30,90),"p_fdec"),
 ("c_drive","Chord Drive","Drive",6,"f",0.5,5,1.4,9,"%0.1f x",1.5,(0.8,2.5),"p_cdrive"),
 ("c_att","Chord Attack","Attack",6,"f",0.5,200,2,2,None,2.0,(1,25),"p_catt"),
 ("c_famt","Filter Env Amount","Env Amt",6,"f",0,5,2.2,9,"%0.1f oct",1.0,(1,3.5),"p_famt"),
 ("c_slope","Filter Slope","Slope",6,"e",0,1,1,None,["12 dB","24 dB"],1.0,None,"p_cslope"),
 ("c_width","Chord Width","Width",6,"f",0,150,100,5,None,1.0,(60,130),"p_cwidth"),
 # HATS
 ("h_pitch","Hat Metal Pitch","Pitch",7,"f",0.5,2,1,9,"%0.2f x",1.0,(0.8,1.3),"p_hpitch"),
 ("h_metal","Hat Metal Amount","Metal",7,"f",0,100,10,5,None,1.0,(5,40),"p_hmetal"),
 ("h_sizzle","Hat Sizzle","Sizzle",7,"f",5000,16000,9800,3,None,1.5,(7000,13000),"p_hsiz"),
 ("h_drive","Hat Drive","Drive",7,"f",1,4,1,9,"%0.1f x",1.0,(1,2),"p_hdrv"),
 ("h_att","Hat Attack","Attack",7,"f",0,20,0,2,None,2.0,(0,3),"p_hatt"),
 ("h_choke","Open Hat Choke","Choke",7,"f",0,100,0,5,None,1.0,(0,60),"p_hchoke"),
 ("h_tone","Hat Tone","Tone",7,"f",3000,12000,7200,3,None,1.5,(5000,9500),"p_htone"),
 ("h_room","Hats Room Send","Room",7,"f",0,200,100,5,None,1.0,(50,150),"p_hroom"),
 # ECHO / ROOM
 ("e_wrate","Echo Wow Rate","Wow Rate",8,"f",0.05,5,0.31,3,None,2.0,(0.15,1),"p_ewrate"),
 ("e_wow","Echo Wow Depth","Wow",8,"f",0,100,20,5,None,1.0,(5,50),"p_ewow"),
 ("e_pp","Echo Ping-Pong","PingPong",8,"f",0,100,100,5,None,1.0,(50,100),"p_epp"),
 ("e_drive","Echo Drive","Echo Drv",8,"f",0.5,4,1,9,"%0.1f x",1.0,(0.8,2),"p_edrv"),
 ("r_diff","Room Diffusion","Diffuse",8,"f",0,100,100,5,None,1.0,(60,100),"p_rdiff"),
 ("r_size","Room Size","Size",8,"f",0.5,2,1.3,9,"%0.2f x",1.0,(0.9,1.8),"p_rsize"),
 ("r_mod","Room Motion","Motion",8,"f",0,100,25,5,None,1.0,(10,60),"p_rmod"),
 ("e_hats","Hats To Echo","Hats>Echo",8,"f",0,200,100,5,None,1.0,(40,160),"p_ehat"),
]
# extra engine-page controls (special widgets, not in the dial grid)
SUBDEC = ("sub_dec","Sub Decay","Sub Dec",0,"f",20,2000,2000,2,None,2.0,(200,1500),"p_subdec")
SCALE = ("scale","Scale","Scale",1,"e",0,2,0,None,["Minor","Dorian","Phrygian"],1.0,None,"p_scale")
# v2.0: chord voicing -- 4 or 3 notes, and which note sits at the bottom (inversion)
VOICING = ("voicing","Chord Voicing","Voicing",1,"e",0,8,0,None,
           ["4 notes","4 inv 1","4 inv 2","3 notes","3 inv 1","3 inv 2","2 notes","1 note","5 notes"],1.0,None,"p_voicing")

# ---------------- v1.7: one tab per instrument (SOUND + SYNTH knobs together)
# tab index -> SOUND-knob varnames shown under "SOUND" on that tab (in order); SYNTH module with p[3] == 4 + tab
INSTR_TABS = ["KICK", "SUB", "CHORD", "HATS", "FX"]
TAB_BASIC = [
    ["kick_tune", "kick_sweep", "kick_dec", "kick_knock", "kick_drive", "duck", "duck_time"],
    ["sub_note", "sub_dec"],
    ["root", "scale", "detune", "stab_dec", "cutoff", "res", "lfo_rate", "lfo_depth", "lfo_shape", "voicing"],
    ["open_dec", "closed_dec", "open_lvl", "closed_lvl", "swing", "hat_duck", "hduck_time", "hiss"],
    ["echo_time", "feedback", "echo_lc", "echo_hc", "room_dec", "room_lp", "predelay", "room_lc"],
]
def tab_of(var):
    for t, names in enumerate(TAB_BASIC):
        if var in names: return t
    for p in SYNTH:
        if p[0] == var: return p[3] - 4
    raise KeyError(var)
def instr_var(var):
    """varname of a sound knob: pg<page>_<var>, pages 1..5 = KICK..FX"""
    return "pg%d_%s" % (tab_of(var) + 1, var)
VERSION = "v2.10.6"   # shown on both devices under the title
