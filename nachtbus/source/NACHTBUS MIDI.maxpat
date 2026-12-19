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
   1256.0,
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
  "boxanimatetime": 500,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 1404.0,
  "description": "NACHTBUS MIDI - dub techno sequencer, one MIDI channel per lane",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "boxes": [
   {
    "box": {
     "maxclass": "newobj",
     "text": "gen~",
     "numinlets": 2,
     "numoutlets": 22,
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
      "signal",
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
         "code": "\nblep(t, dt) {\n\tbx1 = t / dt;\n\tbx2 = (t - 1) / dt;\n\treturn (t < dt) ? (bx1 + bx1 - bx1 * bx1 - 1) : ((t > 1 - dt) ? (bx2 * bx2 + bx2 + bx2 + 1) : 0);\n}\n\nlanepos(n, lnin, dr) {\n\tlnn = max(1, floor(lnin + 0.5));\n\tfw = n - floor((n + 0.5) / lnn) * lnn;   // +0.5: whole-number division must not come out as 0.9999 in gen~\n\tper = max(1, 2 * lnn - 2);\n\tpp = n - floor((n + 0.5) / per) * per;\n\tpg = (pp < lnn) ? pp : per - pp;\n\treturn (dr < 0.5) ? fw : ((dr < 1.5) ? (lnn - 1 - fw) : pg);\n}\n\nbitof(m, i) {\n\tba = floor(m / pow(2, i) + 0.000001);\n\treturn ba - 2 * floor((ba + 0.5) / 2);\n}\n\ndegsemi(d, sc) {\n\toc = floor((floor(d + 0.5) + 0.5) / 7);   // +0.5: 7/7 can come out as 0.9999 in gen~ (gave E instead of F# an octave up)\n\tdi = floor(d + 0.5) - 7 * oc;\n\ts1 = (sc > 1.5) ? 1 : 2;\n\ts5 = (sc > 0.5 && sc < 1.5) ? 9 : 8;\n\tst = (di < 0.5) ? 0 : (di < 1.5) ? s1 : (di < 2.5) ? 3 : (di < 3.5) ? 5 : (di < 4.5) ? 7 : (di < 5.5) ? s5 : 10;\n\treturn st + 12 * oc;\n}\n\ndbgain(db) {\n\treturn (db <= -69.9) ? 0 : dbtoa(db);\n}\n\nParam p_k0(4369.0);\nParam p_k1(4369.0);\nParam p_k2(4369.0);\nParam p_k3(4369.0);\nParam p_s0(65535.0);\nParam p_s1(65535.0);\nParam p_s2(65535.0);\nParam p_s3(65535.0);\nParam p_o0(17476.0);\nParam p_o1(17476.0);\nParam p_o2(17476.0);\nParam p_o3(17476.0);\nParam p_h0(65535.0);\nParam p_h1(65535.0);\nParam p_h2(65535.0);\nParam p_h3(65535.0);\nParam p_cl0(0.0);\nParam p_cl1(0.0);\nParam p_cl2(0.0);\nParam p_cl3(0.85);\nParam p_cl4(0.0);\nParam p_cl5(0.0);\nParam p_cl6(0.0);\nParam p_cl7(0.0);\nParam p_cl8(0.0);\nParam p_cl9(0.0);\nParam p_cl10(0.6);\nParam p_cl11(0.0);\nParam p_cl12(0.0);\nParam p_cl13(0.0);\nParam p_cl14(0.45);\nParam p_cl15(0.0);\nParam p_cl16(0.0);\nParam p_cl17(0.0);\nParam p_cl18(0.0);\nParam p_cl19(0.85);\nParam p_cl20(0.0);\nParam p_cl21(0.0);\nParam p_cl22(0.0);\nParam p_cl23(0.0);\nParam p_cl24(0.0);\nParam p_cl25(0.0);\nParam p_cl26(0.6);\nParam p_cl27(0.0);\nParam p_cl28(0.0);\nParam p_cl29(0.0);\nParam p_cl30(0.45);\nParam p_cl31(0.0);\nParam p_cl32(0.0);\nParam p_cl33(0.0);\nParam p_cl34(0.0);\nParam p_cl35(0.85);\nParam p_cl36(0.0);\nParam p_cl37(0.0);\nParam p_cl38(0.0);\nParam p_cl39(0.0);\nParam p_cl40(0.0);\nParam p_cl41(0.0);\nParam p_cl42(0.6);\nParam p_cl43(0.0);\nParam p_cl44(0.0);\nParam p_cl45(0.0);\nParam p_cl46(0.45);\nParam p_cl47(0.0);\nParam p_cl48(0.0);\nParam p_cl49(0.0);\nParam p_cl50(0.0);\nParam p_cl51(0.85);\nParam p_cl52(0.0);\nParam p_cl53(0.0);\nParam p_cl54(0.0);\nParam p_cl55(0.0);\nParam p_cl56(0.0);\nParam p_cl57(0.0);\nParam p_cl58(0.6);\nParam p_cl59(0.0);\nParam p_cl60(0.0);\nParam p_cl61(0.0);\nParam p_cl62(0.45);\nParam p_cl63(0.0);\nParam p_pt0(0.0);\nParam p_pt1(0.0);\nParam p_pt2(0.0);\nParam p_pt3(0.0);\nParam p_pt4(0.0);\nParam p_pt5(0.0);\nParam p_pt6(0.0);\nParam p_pt7(0.0);\nParam p_pt8(0.0);\nParam p_pt9(0.0);\nParam p_pt10(0.0);\nParam p_pt11(0.0);\nParam p_pt12(0.0);\nParam p_pt13(0.0);\nParam p_pt14(0.0);\nParam p_pt15(0.0);\nParam p_pt16(0.0);\nParam p_pt17(0.0);\nParam p_pt18(0.0);\nParam p_pt19(0.0);\nParam p_pt20(0.0);\nParam p_pt21(0.0);\nParam p_pt22(0.0);\nParam p_pt23(0.0);\nParam p_pt24(0.0);\nParam p_pt25(0.0);\nParam p_pt26(0.0);\nParam p_pt27(0.0);\nParam p_pt28(0.0);\nParam p_pt29(0.0);\nParam p_pt30(0.0);\nParam p_pt31(0.0);\nParam p_pt32(0.0);\nParam p_pt33(0.0);\nParam p_pt34(0.0);\nParam p_pt35(0.0);\nParam p_pt36(0.0);\nParam p_pt37(0.0);\nParam p_pt38(0.0);\nParam p_pt39(0.0);\nParam p_pt40(0.0);\nParam p_pt41(0.0);\nParam p_pt42(0.0);\nParam p_pt43(0.0);\nParam p_pt44(0.0);\nParam p_pt45(0.0);\nParam p_pt46(0.0);\nParam p_pt47(0.0);\nParam p_pt48(0.0);\nParam p_pt49(0.0);\nParam p_pt50(0.0);\nParam p_pt51(0.0);\nParam p_pt52(0.0);\nParam p_pt53(0.0);\nParam p_pt54(0.0);\nParam p_pt55(0.0);\nParam p_pt56(0.0);\nParam p_pt57(0.0);\nParam p_pt58(0.0);\nParam p_pt59(0.0);\nParam p_pt60(0.0);\nParam p_pt61(0.0);\nParam p_pt62(0.0);\nParam p_pt63(0.0);\nParam p_sd0(0.0);\nParam p_sd1(0.0);\nParam p_sd2(0.0);\nParam p_sd3(0.0);\nParam p_sd4(0.0);\nParam p_sd5(0.0);\nParam p_sd6(0.0);\nParam p_sd7(0.0);\nParam p_sd8(0.0);\nParam p_sd9(0.0);\nParam p_sd10(0.0);\nParam p_sd11(0.0);\nParam p_sd12(0.0);\nParam p_sd13(0.0);\nParam p_sd14(0.0);\nParam p_sd15(0.0);\nParam p_sd16(0.0);\nParam p_sd17(0.0);\nParam p_sd18(0.0);\nParam p_sd19(0.0);\nParam p_sd20(0.0);\nParam p_sd21(0.0);\nParam p_sd22(0.0);\nParam p_sd23(0.0);\nParam p_sd24(0.0);\nParam p_sd25(0.0);\nParam p_sd26(0.0);\nParam p_sd27(0.0);\nParam p_sd28(0.0);\nParam p_sd29(0.0);\nParam p_sd30(0.0);\nParam p_sd31(0.0);\nParam p_sd32(0.0);\nParam p_sd33(0.0);\nParam p_sd34(0.0);\nParam p_sd35(0.0);\nParam p_sd36(0.0);\nParam p_sd37(0.0);\nParam p_sd38(0.0);\nParam p_sd39(0.0);\nParam p_sd40(0.0);\nParam p_sd41(0.0);\nParam p_sd42(0.0);\nParam p_sd43(0.0);\nParam p_sd44(0.0);\nParam p_sd45(0.0);\nParam p_sd46(0.0);\nParam p_sd47(0.0);\nParam p_sd48(0.0);\nParam p_sd49(0.0);\nParam p_sd50(0.0);\nParam p_sd51(0.0);\nParam p_sd52(0.0);\nParam p_sd53(0.0);\nParam p_sd54(0.0);\nParam p_sd55(0.0);\nParam p_sd56(0.0);\nParam p_sd57(0.0);\nParam p_sd58(0.0);\nParam p_sd59(0.0);\nParam p_sd60(0.0);\nParam p_sd61(0.0);\nParam p_sd62(0.0);\nParam p_sd63(0.0);\nParam p_cd0(0.0);\nParam p_cd1(0.0);\nParam p_cd2(0.0);\nParam p_cd3(0.0);\nParam p_cd4(0.0);\nParam p_cd5(0.0);\nParam p_cd6(0.0);\nParam p_cd7(0.0);\nParam p_cd8(0.0);\nParam p_cd9(0.0);\nParam p_cd10(0.0);\nParam p_cd11(0.0);\nParam p_cd12(0.0);\nParam p_cd13(0.0);\nParam p_cd14(0.0);\nParam p_cd15(0.0);\nParam p_cd16(0.0);\nParam p_cd17(0.0);\nParam p_cd18(0.0);\nParam p_cd19(0.0);\nParam p_cd20(0.0);\nParam p_cd21(0.0);\nParam p_cd22(0.0);\nParam p_cd23(0.0);\nParam p_cd24(0.0);\nParam p_cd25(0.0);\nParam p_cd26(0.0);\nParam p_cd27(0.0);\nParam p_cd28(0.0);\nParam p_cd29(0.0);\nParam p_cd30(0.0);\nParam p_cd31(0.0);\nParam p_cd32(0.0);\nParam p_cd33(0.0);\nParam p_cd34(0.0);\nParam p_cd35(0.0);\nParam p_cd36(0.0);\nParam p_cd37(0.0);\nParam p_cd38(0.0);\nParam p_cd39(0.0);\nParam p_cd40(0.0);\nParam p_cd41(0.0);\nParam p_cd42(0.0);\nParam p_cd43(0.0);\nParam p_cd44(0.0);\nParam p_cd45(0.0);\nParam p_cd46(0.0);\nParam p_cd47(0.0);\nParam p_cd48(0.0);\nParam p_cd49(0.0);\nParam p_cd50(0.0);\nParam p_cd51(0.0);\nParam p_cd52(0.0);\nParam p_cd53(0.0);\nParam p_cd54(0.0);\nParam p_cd55(0.0);\nParam p_cd56(0.0);\nParam p_cd57(0.0);\nParam p_cd58(0.0);\nParam p_cd59(0.0);\nParam p_cd60(0.0);\nParam p_cd61(0.0);\nParam p_cd62(0.0);\nParam p_cd63(0.0);\nParam p_kv0(1.0);\nParam p_kv1(1.0);\nParam p_kv2(1.0);\nParam p_kv3(1.0);\nParam p_kv4(1.0);\nParam p_kv5(1.0);\nParam p_kv6(1.0);\nParam p_kv7(1.0);\nParam p_kv8(1.0);\nParam p_kv9(1.0);\nParam p_kv10(1.0);\nParam p_kv11(1.0);\nParam p_kv12(1.0);\nParam p_kv13(1.0);\nParam p_kv14(1.0);\nParam p_kv15(1.0);\nParam p_kv16(1.0);\nParam p_kv17(1.0);\nParam p_kv18(1.0);\nParam p_kv19(1.0);\nParam p_kv20(1.0);\nParam p_kv21(1.0);\nParam p_kv22(1.0);\nParam p_kv23(1.0);\nParam p_kv24(1.0);\nParam p_kv25(1.0);\nParam p_kv26(1.0);\nParam p_kv27(1.0);\nParam p_kv28(1.0);\nParam p_kv29(1.0);\nParam p_kv30(1.0);\nParam p_kv31(1.0);\nParam p_kv32(1.0);\nParam p_kv33(1.0);\nParam p_kv34(1.0);\nParam p_kv35(1.0);\nParam p_kv36(1.0);\nParam p_kv37(1.0);\nParam p_kv38(1.0);\nParam p_kv39(1.0);\nParam p_kv40(1.0);\nParam p_kv41(1.0);\nParam p_kv42(1.0);\nParam p_kv43(1.0);\nParam p_kv44(1.0);\nParam p_kv45(1.0);\nParam p_kv46(1.0);\nParam p_kv47(1.0);\nParam p_kv48(1.0);\nParam p_kv49(1.0);\nParam p_kv50(1.0);\nParam p_kv51(1.0);\nParam p_kv52(1.0);\nParam p_kv53(1.0);\nParam p_kv54(1.0);\nParam p_kv55(1.0);\nParam p_kv56(1.0);\nParam p_kv57(1.0);\nParam p_kv58(1.0);\nParam p_kv59(1.0);\nParam p_kv60(1.0);\nParam p_kv61(1.0);\nParam p_kv62(1.0);\nParam p_kv63(1.0);\nParam p_sv0(1.0);\nParam p_sv1(1.0);\nParam p_sv2(1.0);\nParam p_sv3(1.0);\nParam p_sv4(1.0);\nParam p_sv5(1.0);\nParam p_sv6(1.0);\nParam p_sv7(1.0);\nParam p_sv8(1.0);\nParam p_sv9(1.0);\nParam p_sv10(1.0);\nParam p_sv11(1.0);\nParam p_sv12(1.0);\nParam p_sv13(1.0);\nParam p_sv14(1.0);\nParam p_sv15(1.0);\nParam p_sv16(1.0);\nParam p_sv17(1.0);\nParam p_sv18(1.0);\nParam p_sv19(1.0);\nParam p_sv20(1.0);\nParam p_sv21(1.0);\nParam p_sv22(1.0);\nParam p_sv23(1.0);\nParam p_sv24(1.0);\nParam p_sv25(1.0);\nParam p_sv26(1.0);\nParam p_sv27(1.0);\nParam p_sv28(1.0);\nParam p_sv29(1.0);\nParam p_sv30(1.0);\nParam p_sv31(1.0);\nParam p_sv32(1.0);\nParam p_sv33(1.0);\nParam p_sv34(1.0);\nParam p_sv35(1.0);\nParam p_sv36(1.0);\nParam p_sv37(1.0);\nParam p_sv38(1.0);\nParam p_sv39(1.0);\nParam p_sv40(1.0);\nParam p_sv41(1.0);\nParam p_sv42(1.0);\nParam p_sv43(1.0);\nParam p_sv44(1.0);\nParam p_sv45(1.0);\nParam p_sv46(1.0);\nParam p_sv47(1.0);\nParam p_sv48(1.0);\nParam p_sv49(1.0);\nParam p_sv50(1.0);\nParam p_sv51(1.0);\nParam p_sv52(1.0);\nParam p_sv53(1.0);\nParam p_sv54(1.0);\nParam p_sv55(1.0);\nParam p_sv56(1.0);\nParam p_sv57(1.0);\nParam p_sv58(1.0);\nParam p_sv59(1.0);\nParam p_sv60(1.0);\nParam p_sv61(1.0);\nParam p_sv62(1.0);\nParam p_sv63(1.0);\nParam p_ov0(1.0);\nParam p_ov1(1.0);\nParam p_ov2(1.0);\nParam p_ov3(1.0);\nParam p_ov4(1.0);\nParam p_ov5(1.0);\nParam p_ov6(1.0);\nParam p_ov7(1.0);\nParam p_ov8(1.0);\nParam p_ov9(1.0);\nParam p_ov10(1.0);\nParam p_ov11(1.0);\nParam p_ov12(1.0);\nParam p_ov13(1.0);\nParam p_ov14(1.0);\nParam p_ov15(1.0);\nParam p_ov16(1.0);\nParam p_ov17(1.0);\nParam p_ov18(1.0);\nParam p_ov19(1.0);\nParam p_ov20(1.0);\nParam p_ov21(1.0);\nParam p_ov22(1.0);\nParam p_ov23(1.0);\nParam p_ov24(1.0);\nParam p_ov25(1.0);\nParam p_ov26(1.0);\nParam p_ov27(1.0);\nParam p_ov28(1.0);\nParam p_ov29(1.0);\nParam p_ov30(1.0);\nParam p_ov31(1.0);\nParam p_ov32(1.0);\nParam p_ov33(1.0);\nParam p_ov34(1.0);\nParam p_ov35(1.0);\nParam p_ov36(1.0);\nParam p_ov37(1.0);\nParam p_ov38(1.0);\nParam p_ov39(1.0);\nParam p_ov40(1.0);\nParam p_ov41(1.0);\nParam p_ov42(1.0);\nParam p_ov43(1.0);\nParam p_ov44(1.0);\nParam p_ov45(1.0);\nParam p_ov46(1.0);\nParam p_ov47(1.0);\nParam p_ov48(1.0);\nParam p_ov49(1.0);\nParam p_ov50(1.0);\nParam p_ov51(1.0);\nParam p_ov52(1.0);\nParam p_ov53(1.0);\nParam p_ov54(1.0);\nParam p_ov55(1.0);\nParam p_ov56(1.0);\nParam p_ov57(1.0);\nParam p_ov58(1.0);\nParam p_ov59(1.0);\nParam p_ov60(1.0);\nParam p_ov61(1.0);\nParam p_ov62(1.0);\nParam p_ov63(1.0);\nParam p_hv0(1.0);\nParam p_hv1(1.0);\nParam p_hv2(1.0);\nParam p_hv3(1.0);\nParam p_hv4(1.0);\nParam p_hv5(1.0);\nParam p_hv6(1.0);\nParam p_hv7(1.0);\nParam p_hv8(1.0);\nParam p_hv9(1.0);\nParam p_hv10(1.0);\nParam p_hv11(1.0);\nParam p_hv12(1.0);\nParam p_hv13(1.0);\nParam p_hv14(1.0);\nParam p_hv15(1.0);\nParam p_hv16(1.0);\nParam p_hv17(1.0);\nParam p_hv18(1.0);\nParam p_hv19(1.0);\nParam p_hv20(1.0);\nParam p_hv21(1.0);\nParam p_hv22(1.0);\nParam p_hv23(1.0);\nParam p_hv24(1.0);\nParam p_hv25(1.0);\nParam p_hv26(1.0);\nParam p_hv27(1.0);\nParam p_hv28(1.0);\nParam p_hv29(1.0);\nParam p_hv30(1.0);\nParam p_hv31(1.0);\nParam p_hv32(1.0);\nParam p_hv33(1.0);\nParam p_hv34(1.0);\nParam p_hv35(1.0);\nParam p_hv36(1.0);\nParam p_hv37(1.0);\nParam p_hv38(1.0);\nParam p_hv39(1.0);\nParam p_hv40(1.0);\nParam p_hv41(1.0);\nParam p_hv42(1.0);\nParam p_hv43(1.0);\nParam p_hv44(1.0);\nParam p_hv45(1.0);\nParam p_hv46(1.0);\nParam p_hv47(1.0);\nParam p_hv48(1.0);\nParam p_hv49(1.0);\nParam p_hv50(1.0);\nParam p_hv51(1.0);\nParam p_hv52(1.0);\nParam p_hv53(1.0);\nParam p_hv54(1.0);\nParam p_hv55(1.0);\nParam p_hv56(1.0);\nParam p_hv57(1.0);\nParam p_hv58(1.0);\nParam p_hv59(1.0);\nParam p_hv60(1.0);\nParam p_hv61(1.0);\nParam p_hv62(1.0);\nParam p_hv63(1.0);\nParam p_len0(16.0, min=1.0, max=64.0);\nParam p_len1(16.0, min=1.0, max=64.0);\nParam p_len2(16.0, min=1.0, max=64.0);\nParam p_len3(16.0, min=1.0, max=64.0);\nParam p_len4(16.0, min=1.0, max=64.0);\nParam p_len5(16.0, min=1.0, max=64.0);\nParam p_dir0(0.0, min=0.0, max=2.0);\nParam p_dir1(0.0, min=0.0, max=2.0);\nParam p_dir2(0.0, min=0.0, max=2.0);\nParam p_dir3(0.0, min=0.0, max=2.0);\nParam p_dir4(0.0, min=0.0, max=2.0);\nParam p_dir5(0.0, min=0.0, max=2.0);\nParam p_pr0_0(100.0, min=0.0, max=100.0);\nParam p_pr0_1(100.0, min=0.0, max=100.0);\nParam p_pr0_2(100.0, min=0.0, max=100.0);\nParam p_pr0_3(100.0, min=0.0, max=100.0);\nParam p_pr0_4(100.0, min=0.0, max=100.0);\nParam p_pr0_5(100.0, min=0.0, max=100.0);\nParam p_pr0_6(100.0, min=0.0, max=100.0);\nParam p_pr0_7(100.0, min=0.0, max=100.0);\nParam p_pr0_8(100.0, min=0.0, max=100.0);\nParam p_pr0_9(100.0, min=0.0, max=100.0);\nParam p_pr0_10(100.0, min=0.0, max=100.0);\nParam p_pr0_11(100.0, min=0.0, max=100.0);\nParam p_pr0_12(100.0, min=0.0, max=100.0);\nParam p_pr0_13(100.0, min=0.0, max=100.0);\nParam p_pr0_14(100.0, min=0.0, max=100.0);\nParam p_pr0_15(100.0, min=0.0, max=100.0);\nParam p_pr0_16(100.0, min=0.0, max=100.0);\nParam p_pr0_17(100.0, min=0.0, max=100.0);\nParam p_pr0_18(100.0, min=0.0, max=100.0);\nParam p_pr0_19(100.0, min=0.0, max=100.0);\nParam p_pr0_20(100.0, min=0.0, max=100.0);\nParam p_pr0_21(100.0, min=0.0, max=100.0);\nParam p_pr0_22(100.0, min=0.0, max=100.0);\nParam p_pr0_23(100.0, min=0.0, max=100.0);\nParam p_pr0_24(100.0, min=0.0, max=100.0);\nParam p_pr0_25(100.0, min=0.0, max=100.0);\nParam p_pr0_26(100.0, min=0.0, max=100.0);\nParam p_pr0_27(100.0, min=0.0, max=100.0);\nParam p_pr0_28(100.0, min=0.0, max=100.0);\nParam p_pr0_29(100.0, min=0.0, max=100.0);\nParam p_pr0_30(100.0, min=0.0, max=100.0);\nParam p_pr0_31(100.0, min=0.0, max=100.0);\nParam p_pr0_32(100.0, min=0.0, max=100.0);\nParam p_pr0_33(100.0, min=0.0, max=100.0);\nParam p_pr0_34(100.0, min=0.0, max=100.0);\nParam p_pr0_35(100.0, min=0.0, max=100.0);\nParam p_pr0_36(100.0, min=0.0, max=100.0);\nParam p_pr0_37(100.0, min=0.0, max=100.0);\nParam p_pr0_38(100.0, min=0.0, max=100.0);\nParam p_pr0_39(100.0, min=0.0, max=100.0);\nParam p_pr0_40(100.0, min=0.0, max=100.0);\nParam p_pr0_41(100.0, min=0.0, max=100.0);\nParam p_pr0_42(100.0, min=0.0, max=100.0);\nParam p_pr0_43(100.0, min=0.0, max=100.0);\nParam p_pr0_44(100.0, min=0.0, max=100.0);\nParam p_pr0_45(100.0, min=0.0, max=100.0);\nParam p_pr0_46(100.0, min=0.0, max=100.0);\nParam p_pr0_47(100.0, min=0.0, max=100.0);\nParam p_pr0_48(100.0, min=0.0, max=100.0);\nParam p_pr0_49(100.0, min=0.0, max=100.0);\nParam p_pr0_50(100.0, min=0.0, max=100.0);\nParam p_pr0_51(100.0, min=0.0, max=100.0);\nParam p_pr0_52(100.0, min=0.0, max=100.0);\nParam p_pr0_53(100.0, min=0.0, max=100.0);\nParam p_pr0_54(100.0, min=0.0, max=100.0);\nParam p_pr0_55(100.0, min=0.0, max=100.0);\nParam p_pr0_56(100.0, min=0.0, max=100.0);\nParam p_pr0_57(100.0, min=0.0, max=100.0);\nParam p_pr0_58(100.0, min=0.0, max=100.0);\nParam p_pr0_59(100.0, min=0.0, max=100.0);\nParam p_pr0_60(100.0, min=0.0, max=100.0);\nParam p_pr0_61(100.0, min=0.0, max=100.0);\nParam p_pr0_62(100.0, min=0.0, max=100.0);\nParam p_pr0_63(100.0, min=0.0, max=100.0);\nParam p_pr1_0(100.0, min=0.0, max=100.0);\nParam p_pr1_1(100.0, min=0.0, max=100.0);\nParam p_pr1_2(100.0, min=0.0, max=100.0);\nParam p_pr1_3(100.0, min=0.0, max=100.0);\nParam p_pr1_4(100.0, min=0.0, max=100.0);\nParam p_pr1_5(100.0, min=0.0, max=100.0);\nParam p_pr1_6(100.0, min=0.0, max=100.0);\nParam p_pr1_7(100.0, min=0.0, max=100.0);\nParam p_pr1_8(100.0, min=0.0, max=100.0);\nParam p_pr1_9(100.0, min=0.0, max=100.0);\nParam p_pr1_10(100.0, min=0.0, max=100.0);\nParam p_pr1_11(100.0, min=0.0, max=100.0);\nParam p_pr1_12(100.0, min=0.0, max=100.0);\nParam p_pr1_13(100.0, min=0.0, max=100.0);\nParam p_pr1_14(100.0, min=0.0, max=100.0);\nParam p_pr1_15(100.0, min=0.0, max=100.0);\nParam p_pr1_16(100.0, min=0.0, max=100.0);\nParam p_pr1_17(100.0, min=0.0, max=100.0);\nParam p_pr1_18(100.0, min=0.0, max=100.0);\nParam p_pr1_19(100.0, min=0.0, max=100.0);\nParam p_pr1_20(100.0, min=0.0, max=100.0);\nParam p_pr1_21(100.0, min=0.0, max=100.0);\nParam p_pr1_22(100.0, min=0.0, max=100.0);\nParam p_pr1_23(100.0, min=0.0, max=100.0);\nParam p_pr1_24(100.0, min=0.0, max=100.0);\nParam p_pr1_25(100.0, min=0.0, max=100.0);\nParam p_pr1_26(100.0, min=0.0, max=100.0);\nParam p_pr1_27(100.0, min=0.0, max=100.0);\nParam p_pr1_28(100.0, min=0.0, max=100.0);\nParam p_pr1_29(100.0, min=0.0, max=100.0);\nParam p_pr1_30(100.0, min=0.0, max=100.0);\nParam p_pr1_31(100.0, min=0.0, max=100.0);\nParam p_pr1_32(100.0, min=0.0, max=100.0);\nParam p_pr1_33(100.0, min=0.0, max=100.0);\nParam p_pr1_34(100.0, min=0.0, max=100.0);\nParam p_pr1_35(100.0, min=0.0, max=100.0);\nParam p_pr1_36(100.0, min=0.0, max=100.0);\nParam p_pr1_37(100.0, min=0.0, max=100.0);\nParam p_pr1_38(100.0, min=0.0, max=100.0);\nParam p_pr1_39(100.0, min=0.0, max=100.0);\nParam p_pr1_40(100.0, min=0.0, max=100.0);\nParam p_pr1_41(100.0, min=0.0, max=100.0);\nParam p_pr1_42(100.0, min=0.0, max=100.0);\nParam p_pr1_43(100.0, min=0.0, max=100.0);\nParam p_pr1_44(100.0, min=0.0, max=100.0);\nParam p_pr1_45(100.0, min=0.0, max=100.0);\nParam p_pr1_46(100.0, min=0.0, max=100.0);\nParam p_pr1_47(100.0, min=0.0, max=100.0);\nParam p_pr1_48(100.0, min=0.0, max=100.0);\nParam p_pr1_49(100.0, min=0.0, max=100.0);\nParam p_pr1_50(100.0, min=0.0, max=100.0);\nParam p_pr1_51(100.0, min=0.0, max=100.0);\nParam p_pr1_52(100.0, min=0.0, max=100.0);\nParam p_pr1_53(100.0, min=0.0, max=100.0);\nParam p_pr1_54(100.0, min=0.0, max=100.0);\nParam p_pr1_55(100.0, min=0.0, max=100.0);\nParam p_pr1_56(100.0, min=0.0, max=100.0);\nParam p_pr1_57(100.0, min=0.0, max=100.0);\nParam p_pr1_58(100.0, min=0.0, max=100.0);\nParam p_pr1_59(100.0, min=0.0, max=100.0);\nParam p_pr1_60(100.0, min=0.0, max=100.0);\nParam p_pr1_61(100.0, min=0.0, max=100.0);\nParam p_pr1_62(100.0, min=0.0, max=100.0);\nParam p_pr1_63(100.0, min=0.0, max=100.0);\nParam p_pr2_0(100.0, min=0.0, max=100.0);\nParam p_pr2_1(100.0, min=0.0, max=100.0);\nParam p_pr2_2(100.0, min=0.0, max=100.0);\nParam p_pr2_3(100.0, min=0.0, max=100.0);\nParam p_pr2_4(100.0, min=0.0, max=100.0);\nParam p_pr2_5(100.0, min=0.0, max=100.0);\nParam p_pr2_6(100.0, min=0.0, max=100.0);\nParam p_pr2_7(100.0, min=0.0, max=100.0);\nParam p_pr2_8(100.0, min=0.0, max=100.0);\nParam p_pr2_9(100.0, min=0.0, max=100.0);\nParam p_pr2_10(100.0, min=0.0, max=100.0);\nParam p_pr2_11(100.0, min=0.0, max=100.0);\nParam p_pr2_12(100.0, min=0.0, max=100.0);\nParam p_pr2_13(100.0, min=0.0, max=100.0);\nParam p_pr2_14(100.0, min=0.0, max=100.0);\nParam p_pr2_15(100.0, min=0.0, max=100.0);\nParam p_pr2_16(100.0, min=0.0, max=100.0);\nParam p_pr2_17(100.0, min=0.0, max=100.0);\nParam p_pr2_18(100.0, min=0.0, max=100.0);\nParam p_pr2_19(100.0, min=0.0, max=100.0);\nParam p_pr2_20(100.0, min=0.0, max=100.0);\nParam p_pr2_21(100.0, min=0.0, max=100.0);\nParam p_pr2_22(100.0, min=0.0, max=100.0);\nParam p_pr2_23(100.0, min=0.0, max=100.0);\nParam p_pr2_24(100.0, min=0.0, max=100.0);\nParam p_pr2_25(100.0, min=0.0, max=100.0);\nParam p_pr2_26(100.0, min=0.0, max=100.0);\nParam p_pr2_27(100.0, min=0.0, max=100.0);\nParam p_pr2_28(100.0, min=0.0, max=100.0);\nParam p_pr2_29(100.0, min=0.0, max=100.0);\nParam p_pr2_30(100.0, min=0.0, max=100.0);\nParam p_pr2_31(100.0, min=0.0, max=100.0);\nParam p_pr2_32(100.0, min=0.0, max=100.0);\nParam p_pr2_33(100.0, min=0.0, max=100.0);\nParam p_pr2_34(100.0, min=0.0, max=100.0);\nParam p_pr2_35(100.0, min=0.0, max=100.0);\nParam p_pr2_36(100.0, min=0.0, max=100.0);\nParam p_pr2_37(100.0, min=0.0, max=100.0);\nParam p_pr2_38(100.0, min=0.0, max=100.0);\nParam p_pr2_39(100.0, min=0.0, max=100.0);\nParam p_pr2_40(100.0, min=0.0, max=100.0);\nParam p_pr2_41(100.0, min=0.0, max=100.0);\nParam p_pr2_42(100.0, min=0.0, max=100.0);\nParam p_pr2_43(100.0, min=0.0, max=100.0);\nParam p_pr2_44(100.0, min=0.0, max=100.0);\nParam p_pr2_45(100.0, min=0.0, max=100.0);\nParam p_pr2_46(100.0, min=0.0, max=100.0);\nParam p_pr2_47(100.0, min=0.0, max=100.0);\nParam p_pr2_48(100.0, min=0.0, max=100.0);\nParam p_pr2_49(100.0, min=0.0, max=100.0);\nParam p_pr2_50(100.0, min=0.0, max=100.0);\nParam p_pr2_51(100.0, min=0.0, max=100.0);\nParam p_pr2_52(100.0, min=0.0, max=100.0);\nParam p_pr2_53(100.0, min=0.0, max=100.0);\nParam p_pr2_54(100.0, min=0.0, max=100.0);\nParam p_pr2_55(100.0, min=0.0, max=100.0);\nParam p_pr2_56(100.0, min=0.0, max=100.0);\nParam p_pr2_57(100.0, min=0.0, max=100.0);\nParam p_pr2_58(100.0, min=0.0, max=100.0);\nParam p_pr2_59(100.0, min=0.0, max=100.0);\nParam p_pr2_60(100.0, min=0.0, max=100.0);\nParam p_pr2_61(100.0, min=0.0, max=100.0);\nParam p_pr2_62(100.0, min=0.0, max=100.0);\nParam p_pr2_63(100.0, min=0.0, max=100.0);\nParam p_pr4_0(100.0, min=0.0, max=100.0);\nParam p_pr4_1(100.0, min=0.0, max=100.0);\nParam p_pr4_2(100.0, min=0.0, max=100.0);\nParam p_pr4_3(100.0, min=0.0, max=100.0);\nParam p_pr4_4(100.0, min=0.0, max=100.0);\nParam p_pr4_5(100.0, min=0.0, max=100.0);\nParam p_pr4_6(100.0, min=0.0, max=100.0);\nParam p_pr4_7(100.0, min=0.0, max=100.0);\nParam p_pr4_8(100.0, min=0.0, max=100.0);\nParam p_pr4_9(100.0, min=0.0, max=100.0);\nParam p_pr4_10(100.0, min=0.0, max=100.0);\nParam p_pr4_11(100.0, min=0.0, max=100.0);\nParam p_pr4_12(100.0, min=0.0, max=100.0);\nParam p_pr4_13(100.0, min=0.0, max=100.0);\nParam p_pr4_14(100.0, min=0.0, max=100.0);\nParam p_pr4_15(100.0, min=0.0, max=100.0);\nParam p_pr4_16(100.0, min=0.0, max=100.0);\nParam p_pr4_17(100.0, min=0.0, max=100.0);\nParam p_pr4_18(100.0, min=0.0, max=100.0);\nParam p_pr4_19(100.0, min=0.0, max=100.0);\nParam p_pr4_20(100.0, min=0.0, max=100.0);\nParam p_pr4_21(100.0, min=0.0, max=100.0);\nParam p_pr4_22(100.0, min=0.0, max=100.0);\nParam p_pr4_23(100.0, min=0.0, max=100.0);\nParam p_pr4_24(100.0, min=0.0, max=100.0);\nParam p_pr4_25(100.0, min=0.0, max=100.0);\nParam p_pr4_26(100.0, min=0.0, max=100.0);\nParam p_pr4_27(100.0, min=0.0, max=100.0);\nParam p_pr4_28(100.0, min=0.0, max=100.0);\nParam p_pr4_29(100.0, min=0.0, max=100.0);\nParam p_pr4_30(100.0, min=0.0, max=100.0);\nParam p_pr4_31(100.0, min=0.0, max=100.0);\nParam p_pr4_32(100.0, min=0.0, max=100.0);\nParam p_pr4_33(100.0, min=0.0, max=100.0);\nParam p_pr4_34(100.0, min=0.0, max=100.0);\nParam p_pr4_35(100.0, min=0.0, max=100.0);\nParam p_pr4_36(100.0, min=0.0, max=100.0);\nParam p_pr4_37(100.0, min=0.0, max=100.0);\nParam p_pr4_38(100.0, min=0.0, max=100.0);\nParam p_pr4_39(100.0, min=0.0, max=100.0);\nParam p_pr4_40(100.0, min=0.0, max=100.0);\nParam p_pr4_41(100.0, min=0.0, max=100.0);\nParam p_pr4_42(100.0, min=0.0, max=100.0);\nParam p_pr4_43(100.0, min=0.0, max=100.0);\nParam p_pr4_44(100.0, min=0.0, max=100.0);\nParam p_pr4_45(100.0, min=0.0, max=100.0);\nParam p_pr4_46(100.0, min=0.0, max=100.0);\nParam p_pr4_47(100.0, min=0.0, max=100.0);\nParam p_pr4_48(100.0, min=0.0, max=100.0);\nParam p_pr4_49(100.0, min=0.0, max=100.0);\nParam p_pr4_50(100.0, min=0.0, max=100.0);\nParam p_pr4_51(100.0, min=0.0, max=100.0);\nParam p_pr4_52(100.0, min=0.0, max=100.0);\nParam p_pr4_53(100.0, min=0.0, max=100.0);\nParam p_pr4_54(100.0, min=0.0, max=100.0);\nParam p_pr4_55(100.0, min=0.0, max=100.0);\nParam p_pr4_56(100.0, min=0.0, max=100.0);\nParam p_pr4_57(100.0, min=0.0, max=100.0);\nParam p_pr4_58(100.0, min=0.0, max=100.0);\nParam p_pr4_59(100.0, min=0.0, max=100.0);\nParam p_pr4_60(100.0, min=0.0, max=100.0);\nParam p_pr4_61(100.0, min=0.0, max=100.0);\nParam p_pr4_62(100.0, min=0.0, max=100.0);\nParam p_pr4_63(100.0, min=0.0, max=100.0);\nParam p_pr5_0(100.0, min=0.0, max=100.0);\nParam p_pr5_1(100.0, min=0.0, max=100.0);\nParam p_pr5_2(100.0, min=0.0, max=100.0);\nParam p_pr5_3(100.0, min=0.0, max=100.0);\nParam p_pr5_4(100.0, min=0.0, max=100.0);\nParam p_pr5_5(100.0, min=0.0, max=100.0);\nParam p_pr5_6(100.0, min=0.0, max=100.0);\nParam p_pr5_7(100.0, min=0.0, max=100.0);\nParam p_pr5_8(100.0, min=0.0, max=100.0);\nParam p_pr5_9(100.0, min=0.0, max=100.0);\nParam p_pr5_10(100.0, min=0.0, max=100.0);\nParam p_pr5_11(100.0, min=0.0, max=100.0);\nParam p_pr5_12(100.0, min=0.0, max=100.0);\nParam p_pr5_13(100.0, min=0.0, max=100.0);\nParam p_pr5_14(100.0, min=0.0, max=100.0);\nParam p_pr5_15(100.0, min=0.0, max=100.0);\nParam p_pr5_16(100.0, min=0.0, max=100.0);\nParam p_pr5_17(100.0, min=0.0, max=100.0);\nParam p_pr5_18(100.0, min=0.0, max=100.0);\nParam p_pr5_19(100.0, min=0.0, max=100.0);\nParam p_pr5_20(100.0, min=0.0, max=100.0);\nParam p_pr5_21(100.0, min=0.0, max=100.0);\nParam p_pr5_22(100.0, min=0.0, max=100.0);\nParam p_pr5_23(100.0, min=0.0, max=100.0);\nParam p_pr5_24(100.0, min=0.0, max=100.0);\nParam p_pr5_25(100.0, min=0.0, max=100.0);\nParam p_pr5_26(100.0, min=0.0, max=100.0);\nParam p_pr5_27(100.0, min=0.0, max=100.0);\nParam p_pr5_28(100.0, min=0.0, max=100.0);\nParam p_pr5_29(100.0, min=0.0, max=100.0);\nParam p_pr5_30(100.0, min=0.0, max=100.0);\nParam p_pr5_31(100.0, min=0.0, max=100.0);\nParam p_pr5_32(100.0, min=0.0, max=100.0);\nParam p_pr5_33(100.0, min=0.0, max=100.0);\nParam p_pr5_34(100.0, min=0.0, max=100.0);\nParam p_pr5_35(100.0, min=0.0, max=100.0);\nParam p_pr5_36(100.0, min=0.0, max=100.0);\nParam p_pr5_37(100.0, min=0.0, max=100.0);\nParam p_pr5_38(100.0, min=0.0, max=100.0);\nParam p_pr5_39(100.0, min=0.0, max=100.0);\nParam p_pr5_40(100.0, min=0.0, max=100.0);\nParam p_pr5_41(100.0, min=0.0, max=100.0);\nParam p_pr5_42(100.0, min=0.0, max=100.0);\nParam p_pr5_43(100.0, min=0.0, max=100.0);\nParam p_pr5_44(100.0, min=0.0, max=100.0);\nParam p_pr5_45(100.0, min=0.0, max=100.0);\nParam p_pr5_46(100.0, min=0.0, max=100.0);\nParam p_pr5_47(100.0, min=0.0, max=100.0);\nParam p_pr5_48(100.0, min=0.0, max=100.0);\nParam p_pr5_49(100.0, min=0.0, max=100.0);\nParam p_pr5_50(100.0, min=0.0, max=100.0);\nParam p_pr5_51(100.0, min=0.0, max=100.0);\nParam p_pr5_52(100.0, min=0.0, max=100.0);\nParam p_pr5_53(100.0, min=0.0, max=100.0);\nParam p_pr5_54(100.0, min=0.0, max=100.0);\nParam p_pr5_55(100.0, min=0.0, max=100.0);\nParam p_pr5_56(100.0, min=0.0, max=100.0);\nParam p_pr5_57(100.0, min=0.0, max=100.0);\nParam p_pr5_58(100.0, min=0.0, max=100.0);\nParam p_pr5_59(100.0, min=0.0, max=100.0);\nParam p_pr5_60(100.0, min=0.0, max=100.0);\nParam p_pr5_61(100.0, min=0.0, max=100.0);\nParam p_pr5_62(100.0, min=0.0, max=100.0);\nParam p_pr5_63(100.0, min=0.0, max=100.0);\nParam p_voicing(0.0, min=0.0, max=8.0);\nParam p_prate(0.0, min=0.0, max=1.0);\nParam p_m0(0.0, min=0.0, max=1.0);\nParam p_m1(0.0, min=0.0, max=1.0);\nParam p_m2(0.0, min=0.0, max=1.0);\nParam p_m3(0.0, min=0.0, max=1.0);\nParam p_m4(0.0, min=0.0, max=1.0);\nParam p_m5(0.0, min=0.0, max=1.0);\nParam p_m6(0.0, min=0.0, max=1.0);\nParam p_hcol(0.0);\nParam p_hmot(0.0);\nParam p_hbr(4.0);\nParam p_sbeat(-1.0);\nParam p_spb(22050.0);\nParam p_play(0.0, min=0.0, max=1.0);\nParam p_hum(0.0, min=0.0, max=100.0);\nParam p_scale(0.0, min=0.0, max=2.0);\nParam p_swing(58.0, min=50.0, max=75.0);\nParam p_root(2.0, min=0.0, max=11.0);\nParam p_gate(50.0, min=5.0, max=100.0);\nParam p_choct(0.0, min=-2.0, max=2.0);\nParam p_chlen(1.0, min=0.0, max=5.0);\nHistory c_s16v(0);\nHistory c_hj3(0);\nHistory c_hj4(0);\nHistory c_hj5(0);\nHistory c_l2prev(0);\nHistory c_lconf(0);\nHistory c_pcnt(0);\nHistory c_spbest(0);\nHistory ch_cnt(0);\nHistory c_beat(0);\nHistory c_prevph(0);\nHistory ch_lv(0);\nHistory ch_n0(0);\nHistory ch_n1(0);\nHistory ch_n2(0);\nHistory ch_n3(0);\nHistory ch_n4(0);\nHistory ht_semi(0);\nHistory ht_prev(0);\nHistory ht_flip(0);\nHistory oh_vn(0);\nHistory cl_vn(0);\nHistory oh_v(0);\nHistory cl_v(0);\nHistory c_prevstep(-1);\nHistory c_lsb(-1);\nHistory cl_pend(-1);\nHistory oh_pend(-1);\n\nsr = samplerate;\nph = in1;\ndph = ph - c_prevph;\ndph = (dph < -0.5) ? dph + 1 : dph;\ndinv = 1 / max(dph, 0.000001);\ndok = (dph > 0.000001 && dph < 0.005) ? 1 : 0;\ndfirst = (c_spbest < 1) ? 1 : 0;\nc_spbest = c_spbest + dok * (dfirst * (dinv - c_spbest) + (1 - dfirst) * (dinv - c_spbest) * 0.002);\n// samples per beat: measured from the beat phasor (plugsync~ tempo can be missing in Live), else plugsync~\nspbfb = max(2000, p_spb);\nspbok = (c_spbest > 2000) ? 1 : 0;\nspb = spbok * c_spbest + (1 - spbok) * spbfb;\nif (ph - c_prevph < -0.5) {\n\tc_beat = c_beat + 1;\n}\nc_beat = (ph - c_prevph > 0.5 && c_prevph > 0.000001) ? c_beat - 1 : c_beat;   // clock wobbled back over the beat edge\nc_prevph = ph;\n// absolute song position: in2 = phasor~ over 64 bars (locked to Live's transport). Live's plugsync~\n// beat count can be missing, then c_beat only counted beats since loading and the pattern sat at the\n// wrong place in the bar. When in2 agrees with the beat phasor, it decides which beat we are on.\nlb = in2 * 256;\nldf = lb - floor(lb) - ph;\nldf = ldf - floor(ldf + 0.5);\nlagree = (abs(ldf) < 0.02 && in2 != c_l2prev) ? 1 : 0;      // moving and in step with the beat phasor\nc_l2prev = in2;\nc_lconf = lagree * min(c_lconf + 1, 100000);                 // only trusted after 256 samples in a row\nlbok = (p_play > 0.5 && c_lconf > 256) ? 1 : 0;\nlbeat = floor(lb - ph + 0.5);\nlbeat = lbeat - 256 * floor((lbeat + 0.5) / 256);\nc_beat = lbok * lbeat + (1 - lbok) * c_beat;\n// without that phasor: Live's song time (p_sbeat, current_song_time read by the grid script) says which beat\n// it is. Only used when it is more than half a beat off, so a late value never moves the count back and forth.\nsbnew = (p_sbeat != c_lsb && p_sbeat >= 0) ? 1 : 0;\nsbcb = floor(p_sbeat - ph + 0.5);\nsboff = abs(p_sbeat - (c_beat + ph));\nsbfix = (sbnew > 0.5 && lbok < 0.5 && sboff > 0.5) ? 1 : 0;\nc_beat = sbfix * sbcb + (1 - sbfix) * c_beat;\nc_lsb = p_sbeat;\nbeats = c_beat + ph;\npos16 = beats * 4;\ns16 = floor(pos16 + 0.0005);\nplaying = p_play > 0.5;\n// a step fires only when the playhead moves FORWARD to a new 16th, or jumps back a long way (loop / relocate).\n// A tiny backward wobble of the clock across a step edge must not replay the same step (= double note).\nstfwd = (s16 > c_prevstep) ? 1 : 0;\nstjump = (s16 < c_prevstep - 1.5) ? 1 : 0;\nc_pcnt = (p_play > 0.5) ? min(c_pcnt + 1, 1000000) : 0;\nlwait = (lbok < 0.5 && c_pcnt < 600) ? 1 : 0;   // after Play: wait at most 600 samples for the song position, then play anyway\nstepev = (playing && lwait < 0.5 && (stfwd > 0.5 || stjump > 0.5)) ? 1 : 0;\nc_prevstep = (playing) ? ((stepev > 0.5) ? s16 : c_prevstep) : -1;\nsamp16 = spb * 0.25;\npk_pos = lanepos(s16, p_len0, p_dir0);\nps_pos = lanepos(s16, p_len1, p_dir1);\npc_pos = lanepos(s16, p_len2, p_dir2);\npp_n = (p_prate < 0.5) ? floor((s16 + 0.5) / 16) : s16;\npp_pos = lanepos(pp_n, p_len3, p_dir3);\npo_pos = lanepos(s16, p_len4, p_dir4);\nph_pos = lanepos(s16, p_len5, p_dir5);\n// values (tones, chord notes, velocities) already move to the next step halfway a step: Max reads them\n// with snapshot~ at the start of the audio block, which can be just BEFORE the step starts.\ns16v = floor(pos16 + 0.5);\nps_posv = lanepos(s16v, p_len1, p_dir1);\npk_posv = lanepos(s16v, p_len0, p_dir0);\npo_posv = lanepos(s16v, p_len4, p_dir4);\nph_posv = lanepos(s16v, p_len5, p_dir5);\npc_posv = lanepos(s16v, p_len2, p_dir2);\npp_nv = (p_prate < 0.5) ? floor((s16v + 0.5) / 16) : s16v;\npp_posv = lanepos(pp_nv, p_len3, p_dir3);\npk_pos_q = floor(pk_pos / 16);\nps_pos_q = floor(ps_pos / 16);\npo_pos_q = floor(po_pos / 16);\nph_pos_q = floor(ph_pos / 16);\nch_lvnow = ((pc_posv < 31.5) ? ((pc_posv < 15.5) ? ((pc_posv < 7.5) ? ((pc_posv < 3.5) ? ((pc_posv < 1.5) ? ((pc_posv < 0.5) ? p_cl0 : p_cl1) : ((pc_posv < 2.5) ? p_cl2 : p_cl3)) : ((pc_posv < 5.5) ? ((pc_posv < 4.5) ? p_cl4 : p_cl5) : ((pc_posv < 6.5) ? p_cl6 : p_cl7))) : ((pc_posv < 11.5) ? ((pc_posv < 9.5) ? ((pc_posv < 8.5) ? p_cl8 : p_cl9) : ((pc_posv < 10.5) ? p_cl10 : p_cl11)) : ((pc_posv < 13.5) ? ((pc_posv < 12.5) ? p_cl12 : p_cl13) : ((pc_posv < 14.5) ? p_cl14 : p_cl15)))) : ((pc_posv < 23.5) ? ((pc_posv < 19.5) ? ((pc_posv < 17.5) ? ((pc_posv < 16.5) ? p_cl16 : p_cl17) : ((pc_posv < 18.5) ? p_cl18 : p_cl19)) : ((pc_posv < 21.5) ? ((pc_posv < 20.5) ? p_cl20 : p_cl21) : ((pc_posv < 22.5) ? p_cl22 : p_cl23))) : ((pc_posv < 27.5) ? ((pc_posv < 25.5) ? ((pc_posv < 24.5) ? p_cl24 : p_cl25) : ((pc_posv < 26.5) ? p_cl26 : p_cl27)) : ((pc_posv < 29.5) ? ((pc_posv < 28.5) ? p_cl28 : p_cl29) : ((pc_posv < 30.5) ? p_cl30 : p_cl31))))) : ((pc_posv < 47.5) ? ((pc_posv < 39.5) ? ((pc_posv < 35.5) ? ((pc_posv < 33.5) ? ((pc_posv < 32.5) ? p_cl32 : p_cl33) : ((pc_posv < 34.5) ? p_cl34 : p_cl35)) : ((pc_posv < 37.5) ? ((pc_posv < 36.5) ? p_cl36 : p_cl37) : ((pc_posv < 38.5) ? p_cl38 : p_cl39))) : ((pc_posv < 43.5) ? ((pc_posv < 41.5) ? ((pc_posv < 40.5) ? p_cl40 : p_cl41) : ((pc_posv < 42.5) ? p_cl42 : p_cl43)) : ((pc_posv < 45.5) ? ((pc_posv < 44.5) ? p_cl44 : p_cl45) : ((pc_posv < 46.5) ? p_cl46 : p_cl47)))) : ((pc_posv < 55.5) ? ((pc_posv < 51.5) ? ((pc_posv < 49.5) ? ((pc_posv < 48.5) ? p_cl48 : p_cl49) : ((pc_posv < 50.5) ? p_cl50 : p_cl51)) : ((pc_posv < 53.5) ? ((pc_posv < 52.5) ? p_cl52 : p_cl53) : ((pc_posv < 54.5) ? p_cl54 : p_cl55))) : ((pc_posv < 59.5) ? ((pc_posv < 57.5) ? ((pc_posv < 56.5) ? p_cl56 : p_cl57) : ((pc_posv < 58.5) ? p_cl58 : p_cl59)) : ((pc_posv < 61.5) ? ((pc_posv < 60.5) ? p_cl60 : p_cl61) : ((pc_posv < 62.5) ? p_cl62 : p_cl63))))));\npt_now = ((pp_posv < 31.5) ? ((pp_posv < 15.5) ? ((pp_posv < 7.5) ? ((pp_posv < 3.5) ? ((pp_posv < 1.5) ? ((pp_posv < 0.5) ? p_pt0 : p_pt1) : ((pp_posv < 2.5) ? p_pt2 : p_pt3)) : ((pp_posv < 5.5) ? ((pp_posv < 4.5) ? p_pt4 : p_pt5) : ((pp_posv < 6.5) ? p_pt6 : p_pt7))) : ((pp_posv < 11.5) ? ((pp_posv < 9.5) ? ((pp_posv < 8.5) ? p_pt8 : p_pt9) : ((pp_posv < 10.5) ? p_pt10 : p_pt11)) : ((pp_posv < 13.5) ? ((pp_posv < 12.5) ? p_pt12 : p_pt13) : ((pp_posv < 14.5) ? p_pt14 : p_pt15)))) : ((pp_posv < 23.5) ? ((pp_posv < 19.5) ? ((pp_posv < 17.5) ? ((pp_posv < 16.5) ? p_pt16 : p_pt17) : ((pp_posv < 18.5) ? p_pt18 : p_pt19)) : ((pp_posv < 21.5) ? ((pp_posv < 20.5) ? p_pt20 : p_pt21) : ((pp_posv < 22.5) ? p_pt22 : p_pt23))) : ((pp_posv < 27.5) ? ((pp_posv < 25.5) ? ((pp_posv < 24.5) ? p_pt24 : p_pt25) : ((pp_posv < 26.5) ? p_pt26 : p_pt27)) : ((pp_posv < 29.5) ? ((pp_posv < 28.5) ? p_pt28 : p_pt29) : ((pp_posv < 30.5) ? p_pt30 : p_pt31))))) : ((pp_posv < 47.5) ? ((pp_posv < 39.5) ? ((pp_posv < 35.5) ? ((pp_posv < 33.5) ? ((pp_posv < 32.5) ? p_pt32 : p_pt33) : ((pp_posv < 34.5) ? p_pt34 : p_pt35)) : ((pp_posv < 37.5) ? ((pp_posv < 36.5) ? p_pt36 : p_pt37) : ((pp_posv < 38.5) ? p_pt38 : p_pt39))) : ((pp_posv < 43.5) ? ((pp_posv < 41.5) ? ((pp_posv < 40.5) ? p_pt40 : p_pt41) : ((pp_posv < 42.5) ? p_pt42 : p_pt43)) : ((pp_posv < 45.5) ? ((pp_posv < 44.5) ? p_pt44 : p_pt45) : ((pp_posv < 46.5) ? p_pt46 : p_pt47)))) : ((pp_posv < 55.5) ? ((pp_posv < 51.5) ? ((pp_posv < 49.5) ? ((pp_posv < 48.5) ? p_pt48 : p_pt49) : ((pp_posv < 50.5) ? p_pt50 : p_pt51)) : ((pp_posv < 53.5) ? ((pp_posv < 52.5) ? p_pt52 : p_pt53) : ((pp_posv < 54.5) ? p_pt54 : p_pt55))) : ((pp_posv < 59.5) ? ((pp_posv < 57.5) ? ((pp_posv < 56.5) ? p_pt56 : p_pt57) : ((pp_posv < 58.5) ? p_pt58 : p_pt59)) : ((pp_posv < 61.5) ? ((pp_posv < 60.5) ? p_pt60 : p_pt61) : ((pp_posv < 62.5) ? p_pt62 : p_pt63))))));\nsd_now = ((ps_posv < 31.5) ? ((ps_posv < 15.5) ? ((ps_posv < 7.5) ? ((ps_posv < 3.5) ? ((ps_posv < 1.5) ? ((ps_posv < 0.5) ? p_sd0 : p_sd1) : ((ps_posv < 2.5) ? p_sd2 : p_sd3)) : ((ps_posv < 5.5) ? ((ps_posv < 4.5) ? p_sd4 : p_sd5) : ((ps_posv < 6.5) ? p_sd6 : p_sd7))) : ((ps_posv < 11.5) ? ((ps_posv < 9.5) ? ((ps_posv < 8.5) ? p_sd8 : p_sd9) : ((ps_posv < 10.5) ? p_sd10 : p_sd11)) : ((ps_posv < 13.5) ? ((ps_posv < 12.5) ? p_sd12 : p_sd13) : ((ps_posv < 14.5) ? p_sd14 : p_sd15)))) : ((ps_posv < 23.5) ? ((ps_posv < 19.5) ? ((ps_posv < 17.5) ? ((ps_posv < 16.5) ? p_sd16 : p_sd17) : ((ps_posv < 18.5) ? p_sd18 : p_sd19)) : ((ps_posv < 21.5) ? ((ps_posv < 20.5) ? p_sd20 : p_sd21) : ((ps_posv < 22.5) ? p_sd22 : p_sd23))) : ((ps_posv < 27.5) ? ((ps_posv < 25.5) ? ((ps_posv < 24.5) ? p_sd24 : p_sd25) : ((ps_posv < 26.5) ? p_sd26 : p_sd27)) : ((ps_posv < 29.5) ? ((ps_posv < 28.5) ? p_sd28 : p_sd29) : ((ps_posv < 30.5) ? p_sd30 : p_sd31))))) : ((ps_posv < 47.5) ? ((ps_posv < 39.5) ? ((ps_posv < 35.5) ? ((ps_posv < 33.5) ? ((ps_posv < 32.5) ? p_sd32 : p_sd33) : ((ps_posv < 34.5) ? p_sd34 : p_sd35)) : ((ps_posv < 37.5) ? ((ps_posv < 36.5) ? p_sd36 : p_sd37) : ((ps_posv < 38.5) ? p_sd38 : p_sd39))) : ((ps_posv < 43.5) ? ((ps_posv < 41.5) ? ((ps_posv < 40.5) ? p_sd40 : p_sd41) : ((ps_posv < 42.5) ? p_sd42 : p_sd43)) : ((ps_posv < 45.5) ? ((ps_posv < 44.5) ? p_sd44 : p_sd45) : ((ps_posv < 46.5) ? p_sd46 : p_sd47)))) : ((ps_posv < 55.5) ? ((ps_posv < 51.5) ? ((ps_posv < 49.5) ? ((ps_posv < 48.5) ? p_sd48 : p_sd49) : ((ps_posv < 50.5) ? p_sd50 : p_sd51)) : ((ps_posv < 53.5) ? ((ps_posv < 52.5) ? p_sd52 : p_sd53) : ((ps_posv < 54.5) ? p_sd54 : p_sd55))) : ((ps_posv < 59.5) ? ((ps_posv < 57.5) ? ((ps_posv < 56.5) ? p_sd56 : p_sd57) : ((ps_posv < 58.5) ? p_sd58 : p_sd59)) : ((ps_posv < 61.5) ? ((ps_posv < 60.5) ? p_sd60 : p_sd61) : ((ps_posv < 62.5) ? p_sd62 : p_sd63))))));\ncd_now = ((pc_posv < 31.5) ? ((pc_posv < 15.5) ? ((pc_posv < 7.5) ? ((pc_posv < 3.5) ? ((pc_posv < 1.5) ? ((pc_posv < 0.5) ? p_cd0 : p_cd1) : ((pc_posv < 2.5) ? p_cd2 : p_cd3)) : ((pc_posv < 5.5) ? ((pc_posv < 4.5) ? p_cd4 : p_cd5) : ((pc_posv < 6.5) ? p_cd6 : p_cd7))) : ((pc_posv < 11.5) ? ((pc_posv < 9.5) ? ((pc_posv < 8.5) ? p_cd8 : p_cd9) : ((pc_posv < 10.5) ? p_cd10 : p_cd11)) : ((pc_posv < 13.5) ? ((pc_posv < 12.5) ? p_cd12 : p_cd13) : ((pc_posv < 14.5) ? p_cd14 : p_cd15)))) : ((pc_posv < 23.5) ? ((pc_posv < 19.5) ? ((pc_posv < 17.5) ? ((pc_posv < 16.5) ? p_cd16 : p_cd17) : ((pc_posv < 18.5) ? p_cd18 : p_cd19)) : ((pc_posv < 21.5) ? ((pc_posv < 20.5) ? p_cd20 : p_cd21) : ((pc_posv < 22.5) ? p_cd22 : p_cd23))) : ((pc_posv < 27.5) ? ((pc_posv < 25.5) ? ((pc_posv < 24.5) ? p_cd24 : p_cd25) : ((pc_posv < 26.5) ? p_cd26 : p_cd27)) : ((pc_posv < 29.5) ? ((pc_posv < 28.5) ? p_cd28 : p_cd29) : ((pc_posv < 30.5) ? p_cd30 : p_cd31))))) : ((pc_posv < 47.5) ? ((pc_posv < 39.5) ? ((pc_posv < 35.5) ? ((pc_posv < 33.5) ? ((pc_posv < 32.5) ? p_cd32 : p_cd33) : ((pc_posv < 34.5) ? p_cd34 : p_cd35)) : ((pc_posv < 37.5) ? ((pc_posv < 36.5) ? p_cd36 : p_cd37) : ((pc_posv < 38.5) ? p_cd38 : p_cd39))) : ((pc_posv < 43.5) ? ((pc_posv < 41.5) ? ((pc_posv < 40.5) ? p_cd40 : p_cd41) : ((pc_posv < 42.5) ? p_cd42 : p_cd43)) : ((pc_posv < 45.5) ? ((pc_posv < 44.5) ? p_cd44 : p_cd45) : ((pc_posv < 46.5) ? p_cd46 : p_cd47)))) : ((pc_posv < 55.5) ? ((pc_posv < 51.5) ? ((pc_posv < 49.5) ? ((pc_posv < 48.5) ? p_cd48 : p_cd49) : ((pc_posv < 50.5) ? p_cd50 : p_cd51)) : ((pc_posv < 53.5) ? ((pc_posv < 52.5) ? p_cd52 : p_cd53) : ((pc_posv < 54.5) ? p_cd54 : p_cd55))) : ((pc_posv < 59.5) ? ((pc_posv < 57.5) ? ((pc_posv < 56.5) ? p_cd56 : p_cd57) : ((pc_posv < 58.5) ? p_cd58 : p_cd59)) : ((pc_posv < 61.5) ? ((pc_posv < 60.5) ? p_cd60 : p_cd61) : ((pc_posv < 62.5) ? p_cd62 : p_cd63))))));\nkv_now = ((pk_posv < 31.5) ? ((pk_posv < 15.5) ? ((pk_posv < 7.5) ? ((pk_posv < 3.5) ? ((pk_posv < 1.5) ? ((pk_posv < 0.5) ? p_kv0 : p_kv1) : ((pk_posv < 2.5) ? p_kv2 : p_kv3)) : ((pk_posv < 5.5) ? ((pk_posv < 4.5) ? p_kv4 : p_kv5) : ((pk_posv < 6.5) ? p_kv6 : p_kv7))) : ((pk_posv < 11.5) ? ((pk_posv < 9.5) ? ((pk_posv < 8.5) ? p_kv8 : p_kv9) : ((pk_posv < 10.5) ? p_kv10 : p_kv11)) : ((pk_posv < 13.5) ? ((pk_posv < 12.5) ? p_kv12 : p_kv13) : ((pk_posv < 14.5) ? p_kv14 : p_kv15)))) : ((pk_posv < 23.5) ? ((pk_posv < 19.5) ? ((pk_posv < 17.5) ? ((pk_posv < 16.5) ? p_kv16 : p_kv17) : ((pk_posv < 18.5) ? p_kv18 : p_kv19)) : ((pk_posv < 21.5) ? ((pk_posv < 20.5) ? p_kv20 : p_kv21) : ((pk_posv < 22.5) ? p_kv22 : p_kv23))) : ((pk_posv < 27.5) ? ((pk_posv < 25.5) ? ((pk_posv < 24.5) ? p_kv24 : p_kv25) : ((pk_posv < 26.5) ? p_kv26 : p_kv27)) : ((pk_posv < 29.5) ? ((pk_posv < 28.5) ? p_kv28 : p_kv29) : ((pk_posv < 30.5) ? p_kv30 : p_kv31))))) : ((pk_posv < 47.5) ? ((pk_posv < 39.5) ? ((pk_posv < 35.5) ? ((pk_posv < 33.5) ? ((pk_posv < 32.5) ? p_kv32 : p_kv33) : ((pk_posv < 34.5) ? p_kv34 : p_kv35)) : ((pk_posv < 37.5) ? ((pk_posv < 36.5) ? p_kv36 : p_kv37) : ((pk_posv < 38.5) ? p_kv38 : p_kv39))) : ((pk_posv < 43.5) ? ((pk_posv < 41.5) ? ((pk_posv < 40.5) ? p_kv40 : p_kv41) : ((pk_posv < 42.5) ? p_kv42 : p_kv43)) : ((pk_posv < 45.5) ? ((pk_posv < 44.5) ? p_kv44 : p_kv45) : ((pk_posv < 46.5) ? p_kv46 : p_kv47)))) : ((pk_posv < 55.5) ? ((pk_posv < 51.5) ? ((pk_posv < 49.5) ? ((pk_posv < 48.5) ? p_kv48 : p_kv49) : ((pk_posv < 50.5) ? p_kv50 : p_kv51)) : ((pk_posv < 53.5) ? ((pk_posv < 52.5) ? p_kv52 : p_kv53) : ((pk_posv < 54.5) ? p_kv54 : p_kv55))) : ((pk_posv < 59.5) ? ((pk_posv < 57.5) ? ((pk_posv < 56.5) ? p_kv56 : p_kv57) : ((pk_posv < 58.5) ? p_kv58 : p_kv59)) : ((pk_posv < 61.5) ? ((pk_posv < 60.5) ? p_kv60 : p_kv61) : ((pk_posv < 62.5) ? p_kv62 : p_kv63))))));\nsv_now = ((ps_posv < 31.5) ? ((ps_posv < 15.5) ? ((ps_posv < 7.5) ? ((ps_posv < 3.5) ? ((ps_posv < 1.5) ? ((ps_posv < 0.5) ? p_sv0 : p_sv1) : ((ps_posv < 2.5) ? p_sv2 : p_sv3)) : ((ps_posv < 5.5) ? ((ps_posv < 4.5) ? p_sv4 : p_sv5) : ((ps_posv < 6.5) ? p_sv6 : p_sv7))) : ((ps_posv < 11.5) ? ((ps_posv < 9.5) ? ((ps_posv < 8.5) ? p_sv8 : p_sv9) : ((ps_posv < 10.5) ? p_sv10 : p_sv11)) : ((ps_posv < 13.5) ? ((ps_posv < 12.5) ? p_sv12 : p_sv13) : ((ps_posv < 14.5) ? p_sv14 : p_sv15)))) : ((ps_posv < 23.5) ? ((ps_posv < 19.5) ? ((ps_posv < 17.5) ? ((ps_posv < 16.5) ? p_sv16 : p_sv17) : ((ps_posv < 18.5) ? p_sv18 : p_sv19)) : ((ps_posv < 21.5) ? ((ps_posv < 20.5) ? p_sv20 : p_sv21) : ((ps_posv < 22.5) ? p_sv22 : p_sv23))) : ((ps_posv < 27.5) ? ((ps_posv < 25.5) ? ((ps_posv < 24.5) ? p_sv24 : p_sv25) : ((ps_posv < 26.5) ? p_sv26 : p_sv27)) : ((ps_posv < 29.5) ? ((ps_posv < 28.5) ? p_sv28 : p_sv29) : ((ps_posv < 30.5) ? p_sv30 : p_sv31))))) : ((ps_posv < 47.5) ? ((ps_posv < 39.5) ? ((ps_posv < 35.5) ? ((ps_posv < 33.5) ? ((ps_posv < 32.5) ? p_sv32 : p_sv33) : ((ps_posv < 34.5) ? p_sv34 : p_sv35)) : ((ps_posv < 37.5) ? ((ps_posv < 36.5) ? p_sv36 : p_sv37) : ((ps_posv < 38.5) ? p_sv38 : p_sv39))) : ((ps_posv < 43.5) ? ((ps_posv < 41.5) ? ((ps_posv < 40.5) ? p_sv40 : p_sv41) : ((ps_posv < 42.5) ? p_sv42 : p_sv43)) : ((ps_posv < 45.5) ? ((ps_posv < 44.5) ? p_sv44 : p_sv45) : ((ps_posv < 46.5) ? p_sv46 : p_sv47)))) : ((ps_posv < 55.5) ? ((ps_posv < 51.5) ? ((ps_posv < 49.5) ? ((ps_posv < 48.5) ? p_sv48 : p_sv49) : ((ps_posv < 50.5) ? p_sv50 : p_sv51)) : ((ps_posv < 53.5) ? ((ps_posv < 52.5) ? p_sv52 : p_sv53) : ((ps_posv < 54.5) ? p_sv54 : p_sv55))) : ((ps_posv < 59.5) ? ((ps_posv < 57.5) ? ((ps_posv < 56.5) ? p_sv56 : p_sv57) : ((ps_posv < 58.5) ? p_sv58 : p_sv59)) : ((ps_posv < 61.5) ? ((ps_posv < 60.5) ? p_sv60 : p_sv61) : ((ps_posv < 62.5) ? p_sv62 : p_sv63))))));\nov_now = ((po_posv < 31.5) ? ((po_posv < 15.5) ? ((po_posv < 7.5) ? ((po_posv < 3.5) ? ((po_posv < 1.5) ? ((po_posv < 0.5) ? p_ov0 : p_ov1) : ((po_posv < 2.5) ? p_ov2 : p_ov3)) : ((po_posv < 5.5) ? ((po_posv < 4.5) ? p_ov4 : p_ov5) : ((po_posv < 6.5) ? p_ov6 : p_ov7))) : ((po_posv < 11.5) ? ((po_posv < 9.5) ? ((po_posv < 8.5) ? p_ov8 : p_ov9) : ((po_posv < 10.5) ? p_ov10 : p_ov11)) : ((po_posv < 13.5) ? ((po_posv < 12.5) ? p_ov12 : p_ov13) : ((po_posv < 14.5) ? p_ov14 : p_ov15)))) : ((po_posv < 23.5) ? ((po_posv < 19.5) ? ((po_posv < 17.5) ? ((po_posv < 16.5) ? p_ov16 : p_ov17) : ((po_posv < 18.5) ? p_ov18 : p_ov19)) : ((po_posv < 21.5) ? ((po_posv < 20.5) ? p_ov20 : p_ov21) : ((po_posv < 22.5) ? p_ov22 : p_ov23))) : ((po_posv < 27.5) ? ((po_posv < 25.5) ? ((po_posv < 24.5) ? p_ov24 : p_ov25) : ((po_posv < 26.5) ? p_ov26 : p_ov27)) : ((po_posv < 29.5) ? ((po_posv < 28.5) ? p_ov28 : p_ov29) : ((po_posv < 30.5) ? p_ov30 : p_ov31))))) : ((po_posv < 47.5) ? ((po_posv < 39.5) ? ((po_posv < 35.5) ? ((po_posv < 33.5) ? ((po_posv < 32.5) ? p_ov32 : p_ov33) : ((po_posv < 34.5) ? p_ov34 : p_ov35)) : ((po_posv < 37.5) ? ((po_posv < 36.5) ? p_ov36 : p_ov37) : ((po_posv < 38.5) ? p_ov38 : p_ov39))) : ((po_posv < 43.5) ? ((po_posv < 41.5) ? ((po_posv < 40.5) ? p_ov40 : p_ov41) : ((po_posv < 42.5) ? p_ov42 : p_ov43)) : ((po_posv < 45.5) ? ((po_posv < 44.5) ? p_ov44 : p_ov45) : ((po_posv < 46.5) ? p_ov46 : p_ov47)))) : ((po_posv < 55.5) ? ((po_posv < 51.5) ? ((po_posv < 49.5) ? ((po_posv < 48.5) ? p_ov48 : p_ov49) : ((po_posv < 50.5) ? p_ov50 : p_ov51)) : ((po_posv < 53.5) ? ((po_posv < 52.5) ? p_ov52 : p_ov53) : ((po_posv < 54.5) ? p_ov54 : p_ov55))) : ((po_posv < 59.5) ? ((po_posv < 57.5) ? ((po_posv < 56.5) ? p_ov56 : p_ov57) : ((po_posv < 58.5) ? p_ov58 : p_ov59)) : ((po_posv < 61.5) ? ((po_posv < 60.5) ? p_ov60 : p_ov61) : ((po_posv < 62.5) ? p_ov62 : p_ov63))))));\nhv_now = ((ph_posv < 31.5) ? ((ph_posv < 15.5) ? ((ph_posv < 7.5) ? ((ph_posv < 3.5) ? ((ph_posv < 1.5) ? ((ph_posv < 0.5) ? p_hv0 : p_hv1) : ((ph_posv < 2.5) ? p_hv2 : p_hv3)) : ((ph_posv < 5.5) ? ((ph_posv < 4.5) ? p_hv4 : p_hv5) : ((ph_posv < 6.5) ? p_hv6 : p_hv7))) : ((ph_posv < 11.5) ? ((ph_posv < 9.5) ? ((ph_posv < 8.5) ? p_hv8 : p_hv9) : ((ph_posv < 10.5) ? p_hv10 : p_hv11)) : ((ph_posv < 13.5) ? ((ph_posv < 12.5) ? p_hv12 : p_hv13) : ((ph_posv < 14.5) ? p_hv14 : p_hv15)))) : ((ph_posv < 23.5) ? ((ph_posv < 19.5) ? ((ph_posv < 17.5) ? ((ph_posv < 16.5) ? p_hv16 : p_hv17) : ((ph_posv < 18.5) ? p_hv18 : p_hv19)) : ((ph_posv < 21.5) ? ((ph_posv < 20.5) ? p_hv20 : p_hv21) : ((ph_posv < 22.5) ? p_hv22 : p_hv23))) : ((ph_posv < 27.5) ? ((ph_posv < 25.5) ? ((ph_posv < 24.5) ? p_hv24 : p_hv25) : ((ph_posv < 26.5) ? p_hv26 : p_hv27)) : ((ph_posv < 29.5) ? ((ph_posv < 28.5) ? p_hv28 : p_hv29) : ((ph_posv < 30.5) ? p_hv30 : p_hv31))))) : ((ph_posv < 47.5) ? ((ph_posv < 39.5) ? ((ph_posv < 35.5) ? ((ph_posv < 33.5) ? ((ph_posv < 32.5) ? p_hv32 : p_hv33) : ((ph_posv < 34.5) ? p_hv34 : p_hv35)) : ((ph_posv < 37.5) ? ((ph_posv < 36.5) ? p_hv36 : p_hv37) : ((ph_posv < 38.5) ? p_hv38 : p_hv39))) : ((ph_posv < 43.5) ? ((ph_posv < 41.5) ? ((ph_posv < 40.5) ? p_hv40 : p_hv41) : ((ph_posv < 42.5) ? p_hv42 : p_hv43)) : ((ph_posv < 45.5) ? ((ph_posv < 44.5) ? p_hv44 : p_hv45) : ((ph_posv < 46.5) ? p_hv46 : p_hv47)))) : ((ph_posv < 55.5) ? ((ph_posv < 51.5) ? ((ph_posv < 49.5) ? ((ph_posv < 48.5) ? p_hv48 : p_hv49) : ((ph_posv < 50.5) ? p_hv50 : p_hv51)) : ((ph_posv < 53.5) ? ((ph_posv < 52.5) ? p_hv52 : p_hv53) : ((ph_posv < 54.5) ? p_hv54 : p_hv55))) : ((ph_posv < 59.5) ? ((ph_posv < 57.5) ? ((ph_posv < 56.5) ? p_hv56 : p_hv57) : ((ph_posv < 58.5) ? p_hv58 : p_hv59)) : ((ph_posv < 61.5) ? ((ph_posv < 60.5) ? p_hv60 : p_hv61) : ((ph_posv < 62.5) ? p_hv62 : p_hv63))))));\nsd_cur = ((ps_pos < 31.5) ? ((ps_pos < 15.5) ? ((ps_pos < 7.5) ? ((ps_pos < 3.5) ? ((ps_pos < 1.5) ? ((ps_pos < 0.5) ? p_sd0 : p_sd1) : ((ps_pos < 2.5) ? p_sd2 : p_sd3)) : ((ps_pos < 5.5) ? ((ps_pos < 4.5) ? p_sd4 : p_sd5) : ((ps_pos < 6.5) ? p_sd6 : p_sd7))) : ((ps_pos < 11.5) ? ((ps_pos < 9.5) ? ((ps_pos < 8.5) ? p_sd8 : p_sd9) : ((ps_pos < 10.5) ? p_sd10 : p_sd11)) : ((ps_pos < 13.5) ? ((ps_pos < 12.5) ? p_sd12 : p_sd13) : ((ps_pos < 14.5) ? p_sd14 : p_sd15)))) : ((ps_pos < 23.5) ? ((ps_pos < 19.5) ? ((ps_pos < 17.5) ? ((ps_pos < 16.5) ? p_sd16 : p_sd17) : ((ps_pos < 18.5) ? p_sd18 : p_sd19)) : ((ps_pos < 21.5) ? ((ps_pos < 20.5) ? p_sd20 : p_sd21) : ((ps_pos < 22.5) ? p_sd22 : p_sd23))) : ((ps_pos < 27.5) ? ((ps_pos < 25.5) ? ((ps_pos < 24.5) ? p_sd24 : p_sd25) : ((ps_pos < 26.5) ? p_sd26 : p_sd27)) : ((ps_pos < 29.5) ? ((ps_pos < 28.5) ? p_sd28 : p_sd29) : ((ps_pos < 30.5) ? p_sd30 : p_sd31))))) : ((ps_pos < 47.5) ? ((ps_pos < 39.5) ? ((ps_pos < 35.5) ? ((ps_pos < 33.5) ? ((ps_pos < 32.5) ? p_sd32 : p_sd33) : ((ps_pos < 34.5) ? p_sd34 : p_sd35)) : ((ps_pos < 37.5) ? ((ps_pos < 36.5) ? p_sd36 : p_sd37) : ((ps_pos < 38.5) ? p_sd38 : p_sd39))) : ((ps_pos < 43.5) ? ((ps_pos < 41.5) ? ((ps_pos < 40.5) ? p_sd40 : p_sd41) : ((ps_pos < 42.5) ? p_sd42 : p_sd43)) : ((ps_pos < 45.5) ? ((ps_pos < 44.5) ? p_sd44 : p_sd45) : ((ps_pos < 46.5) ? p_sd46 : p_sd47)))) : ((ps_pos < 55.5) ? ((ps_pos < 51.5) ? ((ps_pos < 49.5) ? ((ps_pos < 48.5) ? p_sd48 : p_sd49) : ((ps_pos < 50.5) ? p_sd50 : p_sd51)) : ((ps_pos < 53.5) ? ((ps_pos < 52.5) ? p_sd52 : p_sd53) : ((ps_pos < 54.5) ? p_sd54 : p_sd55))) : ((ps_pos < 59.5) ? ((ps_pos < 57.5) ? ((ps_pos < 56.5) ? p_sd56 : p_sd57) : ((ps_pos < 58.5) ? p_sd58 : p_sd59)) : ((ps_pos < 61.5) ? ((ps_pos < 60.5) ? p_sd60 : p_sd61) : ((ps_pos < 62.5) ? p_sd62 : p_sd63))))));\npr0 = ((pk_pos < 31.5) ? ((pk_pos < 15.5) ? ((pk_pos < 7.5) ? ((pk_pos < 3.5) ? ((pk_pos < 1.5) ? ((pk_pos < 0.5) ? p_pr0_0 : p_pr0_1) : ((pk_pos < 2.5) ? p_pr0_2 : p_pr0_3)) : ((pk_pos < 5.5) ? ((pk_pos < 4.5) ? p_pr0_4 : p_pr0_5) : ((pk_pos < 6.5) ? p_pr0_6 : p_pr0_7))) : ((pk_pos < 11.5) ? ((pk_pos < 9.5) ? ((pk_pos < 8.5) ? p_pr0_8 : p_pr0_9) : ((pk_pos < 10.5) ? p_pr0_10 : p_pr0_11)) : ((pk_pos < 13.5) ? ((pk_pos < 12.5) ? p_pr0_12 : p_pr0_13) : ((pk_pos < 14.5) ? p_pr0_14 : p_pr0_15)))) : ((pk_pos < 23.5) ? ((pk_pos < 19.5) ? ((pk_pos < 17.5) ? ((pk_pos < 16.5) ? p_pr0_16 : p_pr0_17) : ((pk_pos < 18.5) ? p_pr0_18 : p_pr0_19)) : ((pk_pos < 21.5) ? ((pk_pos < 20.5) ? p_pr0_20 : p_pr0_21) : ((pk_pos < 22.5) ? p_pr0_22 : p_pr0_23))) : ((pk_pos < 27.5) ? ((pk_pos < 25.5) ? ((pk_pos < 24.5) ? p_pr0_24 : p_pr0_25) : ((pk_pos < 26.5) ? p_pr0_26 : p_pr0_27)) : ((pk_pos < 29.5) ? ((pk_pos < 28.5) ? p_pr0_28 : p_pr0_29) : ((pk_pos < 30.5) ? p_pr0_30 : p_pr0_31))))) : ((pk_pos < 47.5) ? ((pk_pos < 39.5) ? ((pk_pos < 35.5) ? ((pk_pos < 33.5) ? ((pk_pos < 32.5) ? p_pr0_32 : p_pr0_33) : ((pk_pos < 34.5) ? p_pr0_34 : p_pr0_35)) : ((pk_pos < 37.5) ? ((pk_pos < 36.5) ? p_pr0_36 : p_pr0_37) : ((pk_pos < 38.5) ? p_pr0_38 : p_pr0_39))) : ((pk_pos < 43.5) ? ((pk_pos < 41.5) ? ((pk_pos < 40.5) ? p_pr0_40 : p_pr0_41) : ((pk_pos < 42.5) ? p_pr0_42 : p_pr0_43)) : ((pk_pos < 45.5) ? ((pk_pos < 44.5) ? p_pr0_44 : p_pr0_45) : ((pk_pos < 46.5) ? p_pr0_46 : p_pr0_47)))) : ((pk_pos < 55.5) ? ((pk_pos < 51.5) ? ((pk_pos < 49.5) ? ((pk_pos < 48.5) ? p_pr0_48 : p_pr0_49) : ((pk_pos < 50.5) ? p_pr0_50 : p_pr0_51)) : ((pk_pos < 53.5) ? ((pk_pos < 52.5) ? p_pr0_52 : p_pr0_53) : ((pk_pos < 54.5) ? p_pr0_54 : p_pr0_55))) : ((pk_pos < 59.5) ? ((pk_pos < 57.5) ? ((pk_pos < 56.5) ? p_pr0_56 : p_pr0_57) : ((pk_pos < 58.5) ? p_pr0_58 : p_pr0_59)) : ((pk_pos < 61.5) ? ((pk_pos < 60.5) ? p_pr0_60 : p_pr0_61) : ((pk_pos < 62.5) ? p_pr0_62 : p_pr0_63))))));\npr1 = ((ps_pos < 31.5) ? ((ps_pos < 15.5) ? ((ps_pos < 7.5) ? ((ps_pos < 3.5) ? ((ps_pos < 1.5) ? ((ps_pos < 0.5) ? p_pr1_0 : p_pr1_1) : ((ps_pos < 2.5) ? p_pr1_2 : p_pr1_3)) : ((ps_pos < 5.5) ? ((ps_pos < 4.5) ? p_pr1_4 : p_pr1_5) : ((ps_pos < 6.5) ? p_pr1_6 : p_pr1_7))) : ((ps_pos < 11.5) ? ((ps_pos < 9.5) ? ((ps_pos < 8.5) ? p_pr1_8 : p_pr1_9) : ((ps_pos < 10.5) ? p_pr1_10 : p_pr1_11)) : ((ps_pos < 13.5) ? ((ps_pos < 12.5) ? p_pr1_12 : p_pr1_13) : ((ps_pos < 14.5) ? p_pr1_14 : p_pr1_15)))) : ((ps_pos < 23.5) ? ((ps_pos < 19.5) ? ((ps_pos < 17.5) ? ((ps_pos < 16.5) ? p_pr1_16 : p_pr1_17) : ((ps_pos < 18.5) ? p_pr1_18 : p_pr1_19)) : ((ps_pos < 21.5) ? ((ps_pos < 20.5) ? p_pr1_20 : p_pr1_21) : ((ps_pos < 22.5) ? p_pr1_22 : p_pr1_23))) : ((ps_pos < 27.5) ? ((ps_pos < 25.5) ? ((ps_pos < 24.5) ? p_pr1_24 : p_pr1_25) : ((ps_pos < 26.5) ? p_pr1_26 : p_pr1_27)) : ((ps_pos < 29.5) ? ((ps_pos < 28.5) ? p_pr1_28 : p_pr1_29) : ((ps_pos < 30.5) ? p_pr1_30 : p_pr1_31))))) : ((ps_pos < 47.5) ? ((ps_pos < 39.5) ? ((ps_pos < 35.5) ? ((ps_pos < 33.5) ? ((ps_pos < 32.5) ? p_pr1_32 : p_pr1_33) : ((ps_pos < 34.5) ? p_pr1_34 : p_pr1_35)) : ((ps_pos < 37.5) ? ((ps_pos < 36.5) ? p_pr1_36 : p_pr1_37) : ((ps_pos < 38.5) ? p_pr1_38 : p_pr1_39))) : ((ps_pos < 43.5) ? ((ps_pos < 41.5) ? ((ps_pos < 40.5) ? p_pr1_40 : p_pr1_41) : ((ps_pos < 42.5) ? p_pr1_42 : p_pr1_43)) : ((ps_pos < 45.5) ? ((ps_pos < 44.5) ? p_pr1_44 : p_pr1_45) : ((ps_pos < 46.5) ? p_pr1_46 : p_pr1_47)))) : ((ps_pos < 55.5) ? ((ps_pos < 51.5) ? ((ps_pos < 49.5) ? ((ps_pos < 48.5) ? p_pr1_48 : p_pr1_49) : ((ps_pos < 50.5) ? p_pr1_50 : p_pr1_51)) : ((ps_pos < 53.5) ? ((ps_pos < 52.5) ? p_pr1_52 : p_pr1_53) : ((ps_pos < 54.5) ? p_pr1_54 : p_pr1_55))) : ((ps_pos < 59.5) ? ((ps_pos < 57.5) ? ((ps_pos < 56.5) ? p_pr1_56 : p_pr1_57) : ((ps_pos < 58.5) ? p_pr1_58 : p_pr1_59)) : ((ps_pos < 61.5) ? ((ps_pos < 60.5) ? p_pr1_60 : p_pr1_61) : ((ps_pos < 62.5) ? p_pr1_62 : p_pr1_63))))));\npr2 = ((pc_pos < 31.5) ? ((pc_pos < 15.5) ? ((pc_pos < 7.5) ? ((pc_pos < 3.5) ? ((pc_pos < 1.5) ? ((pc_pos < 0.5) ? p_pr2_0 : p_pr2_1) : ((pc_pos < 2.5) ? p_pr2_2 : p_pr2_3)) : ((pc_pos < 5.5) ? ((pc_pos < 4.5) ? p_pr2_4 : p_pr2_5) : ((pc_pos < 6.5) ? p_pr2_6 : p_pr2_7))) : ((pc_pos < 11.5) ? ((pc_pos < 9.5) ? ((pc_pos < 8.5) ? p_pr2_8 : p_pr2_9) : ((pc_pos < 10.5) ? p_pr2_10 : p_pr2_11)) : ((pc_pos < 13.5) ? ((pc_pos < 12.5) ? p_pr2_12 : p_pr2_13) : ((pc_pos < 14.5) ? p_pr2_14 : p_pr2_15)))) : ((pc_pos < 23.5) ? ((pc_pos < 19.5) ? ((pc_pos < 17.5) ? ((pc_pos < 16.5) ? p_pr2_16 : p_pr2_17) : ((pc_pos < 18.5) ? p_pr2_18 : p_pr2_19)) : ((pc_pos < 21.5) ? ((pc_pos < 20.5) ? p_pr2_20 : p_pr2_21) : ((pc_pos < 22.5) ? p_pr2_22 : p_pr2_23))) : ((pc_pos < 27.5) ? ((pc_pos < 25.5) ? ((pc_pos < 24.5) ? p_pr2_24 : p_pr2_25) : ((pc_pos < 26.5) ? p_pr2_26 : p_pr2_27)) : ((pc_pos < 29.5) ? ((pc_pos < 28.5) ? p_pr2_28 : p_pr2_29) : ((pc_pos < 30.5) ? p_pr2_30 : p_pr2_31))))) : ((pc_pos < 47.5) ? ((pc_pos < 39.5) ? ((pc_pos < 35.5) ? ((pc_pos < 33.5) ? ((pc_pos < 32.5) ? p_pr2_32 : p_pr2_33) : ((pc_pos < 34.5) ? p_pr2_34 : p_pr2_35)) : ((pc_pos < 37.5) ? ((pc_pos < 36.5) ? p_pr2_36 : p_pr2_37) : ((pc_pos < 38.5) ? p_pr2_38 : p_pr2_39))) : ((pc_pos < 43.5) ? ((pc_pos < 41.5) ? ((pc_pos < 40.5) ? p_pr2_40 : p_pr2_41) : ((pc_pos < 42.5) ? p_pr2_42 : p_pr2_43)) : ((pc_pos < 45.5) ? ((pc_pos < 44.5) ? p_pr2_44 : p_pr2_45) : ((pc_pos < 46.5) ? p_pr2_46 : p_pr2_47)))) : ((pc_pos < 55.5) ? ((pc_pos < 51.5) ? ((pc_pos < 49.5) ? ((pc_pos < 48.5) ? p_pr2_48 : p_pr2_49) : ((pc_pos < 50.5) ? p_pr2_50 : p_pr2_51)) : ((pc_pos < 53.5) ? ((pc_pos < 52.5) ? p_pr2_52 : p_pr2_53) : ((pc_pos < 54.5) ? p_pr2_54 : p_pr2_55))) : ((pc_pos < 59.5) ? ((pc_pos < 57.5) ? ((pc_pos < 56.5) ? p_pr2_56 : p_pr2_57) : ((pc_pos < 58.5) ? p_pr2_58 : p_pr2_59)) : ((pc_pos < 61.5) ? ((pc_pos < 60.5) ? p_pr2_60 : p_pr2_61) : ((pc_pos < 62.5) ? p_pr2_62 : p_pr2_63))))));\npr4 = ((po_pos < 31.5) ? ((po_pos < 15.5) ? ((po_pos < 7.5) ? ((po_pos < 3.5) ? ((po_pos < 1.5) ? ((po_pos < 0.5) ? p_pr4_0 : p_pr4_1) : ((po_pos < 2.5) ? p_pr4_2 : p_pr4_3)) : ((po_pos < 5.5) ? ((po_pos < 4.5) ? p_pr4_4 : p_pr4_5) : ((po_pos < 6.5) ? p_pr4_6 : p_pr4_7))) : ((po_pos < 11.5) ? ((po_pos < 9.5) ? ((po_pos < 8.5) ? p_pr4_8 : p_pr4_9) : ((po_pos < 10.5) ? p_pr4_10 : p_pr4_11)) : ((po_pos < 13.5) ? ((po_pos < 12.5) ? p_pr4_12 : p_pr4_13) : ((po_pos < 14.5) ? p_pr4_14 : p_pr4_15)))) : ((po_pos < 23.5) ? ((po_pos < 19.5) ? ((po_pos < 17.5) ? ((po_pos < 16.5) ? p_pr4_16 : p_pr4_17) : ((po_pos < 18.5) ? p_pr4_18 : p_pr4_19)) : ((po_pos < 21.5) ? ((po_pos < 20.5) ? p_pr4_20 : p_pr4_21) : ((po_pos < 22.5) ? p_pr4_22 : p_pr4_23))) : ((po_pos < 27.5) ? ((po_pos < 25.5) ? ((po_pos < 24.5) ? p_pr4_24 : p_pr4_25) : ((po_pos < 26.5) ? p_pr4_26 : p_pr4_27)) : ((po_pos < 29.5) ? ((po_pos < 28.5) ? p_pr4_28 : p_pr4_29) : ((po_pos < 30.5) ? p_pr4_30 : p_pr4_31))))) : ((po_pos < 47.5) ? ((po_pos < 39.5) ? ((po_pos < 35.5) ? ((po_pos < 33.5) ? ((po_pos < 32.5) ? p_pr4_32 : p_pr4_33) : ((po_pos < 34.5) ? p_pr4_34 : p_pr4_35)) : ((po_pos < 37.5) ? ((po_pos < 36.5) ? p_pr4_36 : p_pr4_37) : ((po_pos < 38.5) ? p_pr4_38 : p_pr4_39))) : ((po_pos < 43.5) ? ((po_pos < 41.5) ? ((po_pos < 40.5) ? p_pr4_40 : p_pr4_41) : ((po_pos < 42.5) ? p_pr4_42 : p_pr4_43)) : ((po_pos < 45.5) ? ((po_pos < 44.5) ? p_pr4_44 : p_pr4_45) : ((po_pos < 46.5) ? p_pr4_46 : p_pr4_47)))) : ((po_pos < 55.5) ? ((po_pos < 51.5) ? ((po_pos < 49.5) ? ((po_pos < 48.5) ? p_pr4_48 : p_pr4_49) : ((po_pos < 50.5) ? p_pr4_50 : p_pr4_51)) : ((po_pos < 53.5) ? ((po_pos < 52.5) ? p_pr4_52 : p_pr4_53) : ((po_pos < 54.5) ? p_pr4_54 : p_pr4_55))) : ((po_pos < 59.5) ? ((po_pos < 57.5) ? ((po_pos < 56.5) ? p_pr4_56 : p_pr4_57) : ((po_pos < 58.5) ? p_pr4_58 : p_pr4_59)) : ((po_pos < 61.5) ? ((po_pos < 60.5) ? p_pr4_60 : p_pr4_61) : ((po_pos < 62.5) ? p_pr4_62 : p_pr4_63))))));\npr5 = ((ph_pos < 31.5) ? ((ph_pos < 15.5) ? ((ph_pos < 7.5) ? ((ph_pos < 3.5) ? ((ph_pos < 1.5) ? ((ph_pos < 0.5) ? p_pr5_0 : p_pr5_1) : ((ph_pos < 2.5) ? p_pr5_2 : p_pr5_3)) : ((ph_pos < 5.5) ? ((ph_pos < 4.5) ? p_pr5_4 : p_pr5_5) : ((ph_pos < 6.5) ? p_pr5_6 : p_pr5_7))) : ((ph_pos < 11.5) ? ((ph_pos < 9.5) ? ((ph_pos < 8.5) ? p_pr5_8 : p_pr5_9) : ((ph_pos < 10.5) ? p_pr5_10 : p_pr5_11)) : ((ph_pos < 13.5) ? ((ph_pos < 12.5) ? p_pr5_12 : p_pr5_13) : ((ph_pos < 14.5) ? p_pr5_14 : p_pr5_15)))) : ((ph_pos < 23.5) ? ((ph_pos < 19.5) ? ((ph_pos < 17.5) ? ((ph_pos < 16.5) ? p_pr5_16 : p_pr5_17) : ((ph_pos < 18.5) ? p_pr5_18 : p_pr5_19)) : ((ph_pos < 21.5) ? ((ph_pos < 20.5) ? p_pr5_20 : p_pr5_21) : ((ph_pos < 22.5) ? p_pr5_22 : p_pr5_23))) : ((ph_pos < 27.5) ? ((ph_pos < 25.5) ? ((ph_pos < 24.5) ? p_pr5_24 : p_pr5_25) : ((ph_pos < 26.5) ? p_pr5_26 : p_pr5_27)) : ((ph_pos < 29.5) ? ((ph_pos < 28.5) ? p_pr5_28 : p_pr5_29) : ((ph_pos < 30.5) ? p_pr5_30 : p_pr5_31))))) : ((ph_pos < 47.5) ? ((ph_pos < 39.5) ? ((ph_pos < 35.5) ? ((ph_pos < 33.5) ? ((ph_pos < 32.5) ? p_pr5_32 : p_pr5_33) : ((ph_pos < 34.5) ? p_pr5_34 : p_pr5_35)) : ((ph_pos < 37.5) ? ((ph_pos < 36.5) ? p_pr5_36 : p_pr5_37) : ((ph_pos < 38.5) ? p_pr5_38 : p_pr5_39))) : ((ph_pos < 43.5) ? ((ph_pos < 41.5) ? ((ph_pos < 40.5) ? p_pr5_40 : p_pr5_41) : ((ph_pos < 42.5) ? p_pr5_42 : p_pr5_43)) : ((ph_pos < 45.5) ? ((ph_pos < 44.5) ? p_pr5_44 : p_pr5_45) : ((ph_pos < 46.5) ? p_pr5_46 : p_pr5_47)))) : ((ph_pos < 55.5) ? ((ph_pos < 51.5) ? ((ph_pos < 49.5) ? ((ph_pos < 48.5) ? p_pr5_48 : p_pr5_49) : ((ph_pos < 50.5) ? p_pr5_50 : p_pr5_51)) : ((ph_pos < 53.5) ? ((ph_pos < 52.5) ? p_pr5_52 : p_pr5_53) : ((ph_pos < 54.5) ? p_pr5_54 : p_pr5_55))) : ((ph_pos < 59.5) ? ((ph_pos < 57.5) ? ((ph_pos < 56.5) ? p_pr5_56 : p_pr5_57) : ((ph_pos < 58.5) ? p_pr5_58 : p_pr5_59)) : ((ph_pos < 61.5) ? ((ph_pos < 60.5) ? p_pr5_60 : p_pr5_61) : ((ph_pos < 62.5) ? p_pr5_62 : p_pr5_63))))));\nbk_m = ((pk_pos_q < 1.5) ? ((pk_pos_q < 0.5) ? p_k0 : p_k1) : ((pk_pos_q < 2.5) ? p_k2 : p_k3));\nbs_m = ((ps_pos_q < 1.5) ? ((ps_pos_q < 0.5) ? p_s0 : p_s1) : ((ps_pos_q < 2.5) ? p_s2 : p_s3));\nbo_m = ((po_pos_q < 1.5) ? ((po_pos_q < 0.5) ? p_o0 : p_o1) : ((po_pos_q < 2.5) ? p_o2 : p_o3));\nbh_m = ((ph_pos_q < 1.5) ? ((ph_pos_q < 0.5) ? p_h0 : p_h1) : ((ph_pos_q < 2.5) ? p_h2 : p_h3));\nbk = bitof(bk_m, pk_pos - 16 * pk_pos_q);\nbs = bitof(bs_m, ps_pos - 16 * ps_pos_q);\nbo = bitof(bo_m, po_pos - 16 * po_pos_q);\nbh = bitof(bh_m, ph_pos - 16 * ph_pos_q);\ndeg = ((p_m3 > 0.5) ? 0 : floor(pt_now + 0.5)) + floor(cd_now + 0.5);   // PITCH lane + tone of this chord step\nkeyst = floor(p_root + 0.5) - 2;\nkeyst = (keyst > 5) ? keyst - 12 : keyst;\ncbase = 50 + keyst + 12 * floor(p_choct + 0.5);\nd0 = degsemi(deg, p_scale);\nd1 = degsemi(deg + 2, p_scale);\nd2 = degsemi(deg + 4, p_scale);\nd3 = degsemi(deg + 6, p_scale);\nn0 = cbase + d0;\nn1 = cbase + d1;\nn2 = cbase + d2;\nn3 = cbase + d3;\nn0 = (n0 > cbase + 14) ? n0 - 12 : n0;\nn1 = (n1 > cbase + 17) ? n1 - 12 : n1;\nn2 = (n2 > cbase + 19) ? n2 - 12 : n2;\nn3 = (n3 > cbase + 22) ? n3 - 12 : n3;\n// voicing: 0-2 = 4 notes (root / 1st / 2nd inversion), 3-5 = 3 notes (same inversions),\n// 6 = 2 notes (root + 5th), 7 = 1 note (root), 8 = 5 notes (4 notes + the 9th on top)\nvo = floor(p_voicing + 0.5);\nvinv = (vo < 5.5) ? vo - 3 * floor((vo + 0.5) / 3) : 0;\nn1on = (vo < 5.5 || vo > 7.5) ? 1 : 0;\nn2on = (vo < 6.5 || vo > 7.5) ? 1 : 0;\nn4on = (vo < 2.5 || vo > 7.5) ? 1 : 0;\nn5on = (vo > 7.5) ? 1 : 0;\nn4 = cbase + degsemi(deg + 8, p_scale);\nn4 = (n4 > cbase + 26) ? n4 - 12 : n4;\nn0 = (vinv > 0.5 && vinv < 1.5) ? n0 + 12 : n0;\nn2 = (vinv > 1.5) ? n2 - 12 : n2;\n// tone of the current sub step (semitones above Sub Note, in the scale)\nsdsemi = degsemi(floor(sd_now + 0.5), p_scale);\noddstep = s16 - 2 * floor((s16 + 0.5) / 2);\nswdel = max(1, floor(samp16 * (p_swing * 0.01 - 0.5) * 2));\ntk = 0;\nts = 0;\ntc = 0;\nto = 0;\nth = 0;\nrk = noise() * 50 + 50;\nrs = noise() * 50 + 50;\nrc = noise() * 50 + 50;\nro = noise() * 50 + 50;\nrh = noise() * 50 + 50;\nhj1 = noise() * 0.5 + 0.5;\nhj2 = noise() * 0.5 + 0.5;\nhj3 = noise() * 0.5 + 0.5;\nhj4 = noise() * 0.5 + 0.5;\nhj5 = noise() * 0.5 + 0.5;\nhumf = p_hum * 0.01;\n// humanize velocities: new random values halfway each step (ready before the note starts)\nvnew = (s16v != c_s16v) ? 1 : 0;\nc_s16v = s16v;\nc_hj3 = vnew * hj3 + (1 - vnew) * c_hj3;\nc_hj4 = vnew * hj4 + (1 - vnew) * c_hj4;\nc_hj5 = vnew * hj5 + (1 - vnew) * c_hj5;\njit_o = floor(humf * 0.006 * sr * hj1);\njit_c = floor(humf * 0.006 * sr * hj2);\nif (stepev) {\n\tif (bk > 0.5 && p_m0 < 0.5 && rk < pr0) {\n\t\ttk = 1;\n\t}\n\tif (bs > 0.5 && p_m1 < 0.5 && rs < pr1) {\n\t\tts = 1;\n\t}\n\tif (ch_lvnow > 0.001 && p_m2 < 0.5 && rc < pr2) {\n\t\ttc = 1;\n\t}\n\tif (bo > 0.5 && p_m4 < 0.5 && ro < pr4) {\n\t\toh_pend = 1 + jit_o;\n\t}\n\tif (bh > 0.5 && p_m5 < 0.5 && rh < pr5) {\n\t\tcl_pend = ((oddstep > 0.5) ? swdel : 1) + jit_c;\n\t}\n}\nif (cl_pend > 0) {\n\tcl_pend = cl_pend - 1;\n\tif (cl_pend <= 0) {\n\t\tth = 1;\n\t\tcl_pend = -1;\n\t}\n}\nif (oh_pend > 0) {\n\toh_pend = oh_pend - 1;\n\tif (oh_pend <= 0) {\n\t\tto = 1;\n\t\toh_pend = -1;\n\t}\n}\n// chord notes + velocities are continuous signals (next step's values from halfway the step)\nch_lv = ch_lvnow * (1 - humf * 0.25 * c_hj3);\nch_n0 = n0;\nch_n1 = (n1on > 0.5) ? n1 : 0;\nch_n2 = (n2on > 0.5) ? n2 : 0;\nch_n3 = (n4on > 0.5) ? n3 : 0;\nch_n4 = (n5on > 0.5) ? n4 : 0;\noh_v = ov_now * (1 - humf * 0.45 * c_hj4);\ncl_v = hv_now * (1 - humf * 0.45 * c_hj5);\nout1 = tk;\nout2 = ts;\nout3 = tc;\nout4 = ch_n0;\nout5 = ch_n1;\nout6 = ch_n2;\nout7 = ch_n3;\nout8 = ch_lv;\nout9 = to;\nout10 = th;\nout11 = playing ? pos16 : -1;\nout12 = samp16 / sr * 1000 * p_gate * 0.01;\nout13 = oh_v;\nout14 = cl_v;\nout15 = ch_n4;\nout21 = kv_now;   // velocity (0..1) of the kick step (already the next step's from halfway)\nout22 = sv_now;   // velocity (0..1) of the sub step\n// SUB: hold = 1 while the sub lane is on at the current step (SUB TIE: one long note per run of steps)\nhold = (playing && bs > 0.5 && p_m1 < 0.5) ? 1 : 0;\n// tone of the sub; while a tied note is held and the tone changes, ht_flip toggles (= play the new tone)\n// (the tie logic uses the tone of the CURRENT step; out17 = the tone Max reads, already the next step's\n// tone halfway a step, so a tied note-on / tone change at the step reads the right tone)\nsdcur = degsemi(floor(sd_cur + 0.5), p_scale);\nif (hold > 0.5 && sdcur != ht_semi) {\n\tht_flip = (ht_prev > 0.5) ? 1 - ht_flip : ht_flip;\n\tht_semi = sdcur;\n}\nht_prev = hold;\nout16 = hold;\nout17 = sdsemi;\nout18 = ht_flip;\nout19 = samp16 / sr * 1000;\n// CHORD length (Length menu): ch_cnt counts down from the stab; a new stab restarts it\nchm = floor(p_chlen + 0.5);\nchbase = (chm < 0.5) ? 1 : ((chm < 1.5) ? 2 : ((chm < 2.5) ? 4 : ((chm < 3.5) ? 8 : 16)));\nchdur = (chm > 4.5) ? samp16 * 32 : samp16 * chbase * p_gate * 0.01;\nchdurs = max(1, floor(chdur));\n// never end a chord just before a step (a new stab could start in the same audio block): wait for the step\nchguard = min(1024, samp16 * 0.45);\nnearstep = ((s16 + 1 - pos16) * samp16 < chguard) ? 1 : 0;\nch_cnt = (playing < 0.5) ? 0 : ((tc > 0.5) ? chdurs : ((ch_cnt > 1.5) ? ch_cnt - 1 : ((ch_cnt > 0.5 && nearstep > 0.5) ? 1 : 0)));\nout20 = (ch_cnt > 0.5) ? 1 : 0;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "numinlets": 2,
         "numoutlets": 22,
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
       },
       {
        "box": {
         "id": "obj-19",
         "maxclass": "newobj",
         "text": "out 10",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          560.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-20",
         "maxclass": "newobj",
         "text": "out 11",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          620.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-21",
         "maxclass": "newobj",
         "text": "out 12",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          680.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-22",
         "maxclass": "newobj",
         "text": "out 13",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          740.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-23",
         "maxclass": "newobj",
         "text": "out 14",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          800.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-24",
         "maxclass": "newobj",
         "text": "out 15",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          860.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-25",
         "maxclass": "newobj",
         "text": "out 16",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          920.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-26",
         "maxclass": "newobj",
         "text": "out 17",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          980.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-27",
         "maxclass": "newobj",
         "text": "out 18",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1040.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-28",
         "maxclass": "newobj",
         "text": "out 19",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1100.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-29",
         "maxclass": "newobj",
         "text": "out 20",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1160.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-30",
         "maxclass": "newobj",
         "text": "out 21",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1220.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-31",
         "maxclass": "newobj",
         "text": "out 22",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1280.0,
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
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          9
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
          "obj-1",
          10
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
          "obj-1",
          11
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
          "obj-1",
          12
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
          "obj-1",
          13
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
          "obj-1",
          14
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
          "obj-1",
          15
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
          "obj-1",
          16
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
          "obj-1",
          17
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
          "obj-1",
          18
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
          "obj-1",
          19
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
          "obj-1",
          20
         ],
         "destination": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          21
         ],
         "destination": [
          "obj-31",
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
     "text": "phasor~ 4n @lock 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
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
     "text": "phasor~ 122880 ticks @lock 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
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
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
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
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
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
     "text": "metro 10",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "text": "plugsync~",
     "numinlets": 1,
     "numoutlets": 9,
     "outlettype": [
      "int",
      "int",
      "int",
      "float",
      "list",
      "float",
      "float",
      "int",
      "int"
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
     "maxclass": "newobj",
     "text": "change",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "int",
      "int"
     ],
     "patching_rect": [
      1040,
      20,
      120,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_play",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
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
     "maxclass": "newobj",
     "text": "change",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "int",
      "int"
     ],
     "patching_rect": [
      20,
      60,
      120,
      22
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_spb",
     "numinlets": 1,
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
     "text": "midiin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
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
     "text": "midiout",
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
     "maxclass": "comment",
     "text": "NB MIDI",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      60,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      1.0,
      70.0,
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
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v2.11.0",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      60,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      16.0,
      64.0,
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
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_seq.js",
     "jsarguments": [
      "midi"
     ],
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1040,
      60,
      640,
      151
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      6.0,
      640.0,
      151.0
     ],
     "varname": "pg0_seq",
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pattr nb_pattern",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      1210,
      60,
      120,
      22
     ],
     "varname": "nb_pattern",
     "saved_object_attributes": {
      "parameter_enable": 1,
      "type": "symbol"
     },
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Pattern Data",
       "parameter_shortname": "Pattern",
       "parameter_type": 3,
       "parameter_invisible": 1,
       "parameter_initial_enable": 0
      }
     },
     "id": "obj-17"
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
      100,
      80,
      22
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "text": "ROLL",
     "texton": "ROLL",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      27.0,
      64.0,
      37.0
     ],
     "varname": "btn_roll",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Roll",
       "parameter_shortname": "ROLL",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "text": "BACK",
     "texton": "BACK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      70.0,
      64.0,
      40.0
     ],
     "varname": "btn_back",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Back",
       "parameter_shortname": "BACK",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "text": "INIT",
     "texton": "INIT",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      116.0,
      64.0,
      40.0
     ],
     "varname": "btn_init",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Init",
       "parameter_shortname": "INIT",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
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
     "maxclass": "message",
     "text": "roll",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      100,
      80,
      22
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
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
     "maxclass": "message",
     "text": "back",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      100,
      80,
      22
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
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
     "maxclass": "message",
     "text": "init",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      140,
      80,
      22
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "KICK",
     "texton": "KICK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      140,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      6.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute0",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Kick",
       "parameter_shortname": "M Kick",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 0",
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
     "maxclass": "live.text",
     "mode": 0,
     "text": "RND",
     "texton": "RND",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      140,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      6.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die0",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Kick",
       "parameter_shortname": "D Kick",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      870,
      140,
      120,
      22
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "die 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      140,
      80,
      22
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "SUB",
     "texton": "SUB",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      140,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      28.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute1",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Sub",
       "parameter_shortname": "M Sub",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 1",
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
     "maxclass": "live.text",
     "mode": 0,
     "text": "RND",
     "texton": "RND",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      28.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die1",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Sub",
       "parameter_shortname": "D Sub",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      360,
      180,
      120,
      22
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "die 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      180,
      80,
      22
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "CHORD",
     "texton": "CHORD",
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
      76.0,
      50.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute2",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Chord",
       "parameter_shortname": "M Chord",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 2",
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
     "mode": 0,
     "text": "RND",
     "texton": "RND",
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
      130.0,
      50.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die2",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Chord",
       "parameter_shortname": "D Chord",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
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
     "maxclass": "message",
     "text": "die 2",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      220,
      80,
      22
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "PITCH",
     "texton": "PITCH",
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
      76.0,
      72.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute3",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Pitch",
       "parameter_shortname": "M Pitch",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 3",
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
     "maxclass": "live.text",
     "mode": 0,
     "text": "RND",
     "texton": "RND",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      220,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      72.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die3",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Pitch",
       "parameter_shortname": "D Pitch",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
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
     "maxclass": "message",
     "text": "die 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      220,
      80,
      22
     ],
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "OPEN HAT",
     "texton": "OPEN HAT",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1040,
      220,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      94.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute4",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Open Hat",
       "parameter_shortname": "M Open",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 4",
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
     "maxclass": "live.text",
     "mode": 0,
     "text": "RND",
     "texton": "RND",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      260,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      94.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die4",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Open Hat",
       "parameter_shortname": "D Open",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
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
     "maxclass": "message",
     "text": "die 4",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      260,
      80,
      22
     ],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "CLS HAT",
     "texton": "CLS HAT",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      260,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      116.0,
      52.0,
      19.0
     ],
     "varname": "pg0_mute5",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Closed Hat",
       "parameter_shortname": "M Cls",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "bgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "bgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "activebgoncolor": [
      0.16,
      0.16,
      0.16,
      1.0
     ],
     "textcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextcolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "textoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "activetextoncolor": [
      0.447,
      0.447,
      0.447,
      1.0
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      260,
      120,
      22
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "text": "RND",
     "texton": "RND",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      260,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      116.0,
      26.0,
      19.0
     ],
     "varname": "pg0_die5",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Closed Hat",
       "parameter_shortname": "D Cls",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      1040,
      260,
      120,
      22
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "die 5",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      260,
      80,
      22
     ],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      300,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      803.0,
      1.0,
      98.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_panelpat",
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
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "PATTERN",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      300,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      3.0,
      60.0,
      15.0
     ],
     "fontsize": 9.5,
     "fontface": 1,
     "textcolor": [
      0.8,
      0.8,
      0.8,
      1.0
     ],
     "varname": "pg0_tpat",
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      300,
      92.0,
      36.0
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      19.0,
      92.0,
      36.0
     ],
     "varname": "pg0_slots",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Pattern Slot",
       "parameter_shortname": "Pattern",
       "parameter_mmin": 0.0,
       "parameter_mmax": 7.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "A",
        "B",
        "C",
        "D",
        "E",
        "F",
        "G",
        "H"
       ]
      }
     },
     "num_lines_patching": 2,
     "num_lines_presentation": 2,
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend slot",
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
     "maxclass": "live.text",
     "mode": 0,
     "text": "> MIDI CLIP",
     "texton": "> MIDI CLIP",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      300,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      59.0,
      92.0,
      18.0
     ],
     "varname": "pg0_export",
     "parameter_enable": 0,
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      870,
      300,
      120,
      22
     ],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "exportclip",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      300,
      80,
      22
     ],
     "id": "obj-64"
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
      1210,
      300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      119.0,
      44.0,
      46.0
     ],
     "varname": "pg0_humanize",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Humanize",
       "parameter_shortname": "Humanize",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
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
      852.0,
      119.0,
      44.0,
      46.0
     ],
     "varname": "pg0_chdens",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Density",
       "parameter_shortname": "Density",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        40.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hum",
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      340,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      904.0,
      1.0,
      52.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_grpgroove",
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
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "GROOVE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      340,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      907.0,
      3.0,
      48.0,
      14.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "pg0_tgrpgroove",
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      340,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      959.0,
      1.0,
      62.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_grpkey",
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
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KEY",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      340,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      962.0,
      3.0,
      58.0,
      14.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "pg0_tgrpkey",
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      340,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      1024.0,
      1.0,
      100.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_grpdrums",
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
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DRUMS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      340,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1027.0,
      3.0,
      96.0,
      14.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.925,
      0.357,
      0.314,
      1.0
     ],
     "varname": "pg0_tgrpdrums",
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      380,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      1127.0,
      1.0,
      100.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_grpsub",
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
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SUB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1130.0,
      3.0,
      96.0,
      14.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.278,
      0.412,
      0.694,
      1.0
     ],
     "varname": "pg0_tgrpsub",
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      380,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      1230.0,
      1.0,
      62.0,
      165.0
     ],
     "background": 1,
     "varname": "pg0_grpchord",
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
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CHORD",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1233.0,
      3.0,
      58.0,
      14.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.725,
      0.863,
      0.914,
      1.0
     ],
     "varname": "pg0_tgrpchord",
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Scale",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      962.0,
      92.0,
      56.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lscale",
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Length",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1233.0,
      68.0,
      56.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lchlen",
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Voicing",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1233.0,
      97.0,
      56.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lvoicing",
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Octave (LINK)",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1131.0,
      92.0,
      92.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lsuboct",
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Velocity",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1131.0,
      125.0,
      44.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lsubvel",
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TIE = long notes, MEL = melody",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1131.0,
      145.0,
      94.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg0_lsubtie",
     "id": "obj-83"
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
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      908.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_swing",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Swing",
       "parameter_shortname": "Swing",
       "parameter_mmin": 50.0,
       "parameter_mmax": 75.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        58.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_swing",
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
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      908.0,
      92.0,
      44.0,
      48.0
     ],
     "varname": "pg0_gate",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Gate Length",
       "parameter_shortname": "Gate",
       "parameter_mmin": 5.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        50.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_gate",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      420,
      120,
      22
     ],
     "id": "obj-87"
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
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1076.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_vel",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Drum Velocity",
       "parameter_shortname": "Velocity",
       "parameter_mmin": 1.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 0
      }
     },
     "id": "obj-88"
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
      1210,
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      968.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_root",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Key",
       "parameter_shortname": "Key",
       "parameter_mmin": 0.0,
       "parameter_mmax": 11.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "C",
        "C#",
        "D",
        "D#",
        "E",
        "F",
        "F#",
        "G",
        "G#",
        "A",
        "A#",
        "B"
       ]
      }
     },
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_root",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      460,
      120,
      22
     ],
     "id": "obj-90"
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
      460,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1239.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_choct",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Octave",
       "parameter_shortname": "Chord Oct",
       "parameter_mmin": -2.0,
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 0
      }
     },
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_choct",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      460,
      120,
      22
     ],
     "id": "obj-92"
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
      460,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1028.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_kicknote",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Note",
       "parameter_shortname": "Kick Note",
       "parameter_mmin": 0.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        36.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 8
      }
     },
     "id": "obj-93"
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
      460,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1131.0,
      20.0,
      44.0,
      48.0
     ],
     "varname": "pg0_subnote",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Note",
       "parameter_shortname": "Sub Note",
       "parameter_mmin": 0.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        38.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 8
      }
     },
     "id": "obj-94"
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
      460,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1028.0,
      92.0,
      44.0,
      48.0
     ],
     "varname": "pg0_opennote",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Open Hat Note",
       "parameter_shortname": "Open Note",
       "parameter_mmin": 0.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        46.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 8
      }
     },
     "id": "obj-95"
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
      460,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      1076.0,
      92.0,
      44.0,
      48.0
     ],
     "varname": "pg0_closednote",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Closed Hat Note",
       "parameter_shortname": "Closed Note",
       "parameter_mmin": 0.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        42.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 8
      }
     },
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "live.numbox",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1210,
      460,
      46.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1177.0,
      124.0,
      46.0,
      15.0
     ],
     "varname": "pg0_subvel",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Velocity",
       "parameter_shortname": "Sub Vel",
       "parameter_mmin": 1.0,
       "parameter_mmax": 127.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 0
      }
     },
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js nb_follow.js pg0_subnote 0 127",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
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
     "maxclass": "message",
     "text": "ready",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      500,
      80,
      22
     ],
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend keychg",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      500,
      120,
      22
     ],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "SUB=KEY",
     "texton": "SUB=KEY",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      500,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1177.0,
      26.0,
      46.0,
      15.0
     ],
     "varname": "pg0_subfollow",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Follows Key",
       "parameter_shortname": "Sub=Key",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      700,
      500,
      56.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      962.0,
      106.0,
      56.0,
      15.0
     ],
     "varname": "pg0_scale",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Scale",
       "parameter_shortname": "Scale",
       "parameter_mmin": 0.0,
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "Minor",
        "Dorian",
        "Phrygian"
       ]
      }
     },
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_scale",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      500,
      120,
      22
     ],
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
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1040,
      500,
      56.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1233.0,
      110.0,
      56.0,
      15.0
     ],
     "varname": "pg0_voicing",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Voicing",
       "parameter_shortname": "Voicing",
       "parameter_mmin": 0.0,
       "parameter_mmax": 8.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "4 notes",
        "4 inv 1",
        "4 inv 2",
        "3 notes",
        "3 inv 1",
        "3 inv 2",
        "2 notes",
        "1 note",
        "5 notes"
       ]
      }
     },
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_voicing",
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
     "text": "prepend followmode",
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
     "maxclass": "newobj",
     "text": "snapshot~ 50",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      190,
      540,
      120,
      22
     ],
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
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      360,
      540,
      92.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      103.0,
      92.0,
      15.0
     ],
     "varname": "pg0_outlane",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Output Lane",
       "parameter_shortname": "Out",
       "parameter_mmin": 0.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "OUT ALL",
        "OUT KICK",
        "OUT SUB",
        "OUT CHORD",
        "OUT OPEN HAT",
        "OUT CLS HAT",
        "OUT DRUMS"
       ]
      }
     },
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend outlane",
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
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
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
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      870,
      540,
      120,
      22
     ],
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==1)||($i1==6)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      540,
      120,
      22
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      540,
      120,
      22
     ],
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20,
      580,
      120,
      22
     ],
     "id": "obj-114"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "makenote 100 60",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      190,
      580,
      120,
      22
     ],
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      360,
      580,
      120,
      22
     ],
     "id": "obj-116"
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
      530,
      580,
      120,
      22
     ],
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 100.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      580,
      120,
      22
     ],
     "id": "obj-118"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1. 127.",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      580,
      120,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      580,
      120,
      22
     ],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 1",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1210,
      580,
      120,
      22
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*1 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      620,
      120,
      22
     ],
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "SUB TIE",
     "texton": "SUB TIE",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      620,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1177.0,
      46.0,
      46.0,
      15.0
     ],
     "varname": "pg0_subtie",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Tie",
       "parameter_shortname": "Sub Tie",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      360,
      620,
      120,
      22
     ],
     "id": "obj-124"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      530,
      620,
      120,
      22
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      620,
      120,
      22
     ],
     "id": "obj-126"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==2)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      620,
      120,
      22
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      620,
      120,
      22
     ],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1210,
      620,
      120,
      22
     ],
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "makenote 100 60",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      20,
      660,
      120,
      22
     ],
     "id": "obj-130"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      190,
      660,
      120,
      22
     ],
     "id": "obj-131"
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
      660,
      120,
      22
     ],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "+ 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      660,
      120,
      22
     ],
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      660,
      120,
      22
     ],
     "id": "obj-134"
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
      870,
      660,
      120,
      22
     ],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 100.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      660,
      120,
      22
     ],
     "id": "obj-136"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1. 127.",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      660,
      120,
      22
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      700,
      120,
      22
     ],
     "id": "obj-138"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 2",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      190,
      700,
      120,
      22
     ],
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*2 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      700,
      120,
      22
     ],
     "id": "obj-140"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      530,
      700,
      120,
      22
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      700,
      120,
      22
     ],
     "id": "obj-142"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==2)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      700,
      120,
      22
     ],
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      700,
      120,
      22
     ],
     "id": "obj-144"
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
      1210,
      700,
      120,
      22
     ],
     "id": "obj-145"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20,
      740,
      120,
      22
     ],
     "id": "obj-146"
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
      190,
      740,
      120,
      22
     ],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "+ 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      360,
      740,
      120,
      22
     ],
     "id": "obj-148"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      740,
      120,
      22
     ],
     "id": "obj-149"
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
      740,
      120,
      22
     ],
     "id": "obj-150"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 100.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      740,
      120,
      22
     ],
     "id": "obj-151"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1 127",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1040,
      740,
      120,
      22
     ],
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      740,
      120,
      22
     ],
     "id": "obj-153"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      20,
      780,
      120,
      22
     ],
     "id": "obj-154"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      780,
      120,
      22
     ],
     "id": "obj-155"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==2)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      780,
      120,
      22
     ],
     "id": "obj-156"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      780,
      120,
      22
     ],
     "id": "obj-157"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      780,
      120,
      22
     ],
     "id": "obj-158"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 2",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      870,
      780,
      120,
      22
     ],
     "id": "obj-159"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*2 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      780,
      120,
      22
     ],
     "id": "obj-160"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      780,
      120,
      22
     ],
     "id": "obj-161"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 2",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20,
      820,
      120,
      22
     ],
     "id": "obj-162"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*2 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      820,
      120,
      22
     ],
     "id": "obj-163"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      360,
      820,
      120,
      22
     ],
     "id": "obj-164"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      820,
      120,
      22
     ],
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      820,
      120,
      22
     ],
     "id": "obj-166"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==4)||($i1==6)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      820,
      120,
      22
     ],
     "id": "obj-167"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      820,
      120,
      22
     ],
     "id": "obj-168"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1210,
      820,
      120,
      22
     ],
     "id": "obj-169"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "makenote 100 60",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      20,
      860,
      120,
      22
     ],
     "id": "obj-170"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      190,
      860,
      120,
      22
     ],
     "id": "obj-171"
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
      860,
      120,
      22
     ],
     "id": "obj-172"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 100.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      860,
      120,
      22
     ],
     "id": "obj-173"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1. 127.",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      860,
      120,
      22
     ],
     "id": "obj-174"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      860,
      120,
      22
     ],
     "id": "obj-175"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 4",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1040,
      860,
      120,
      22
     ],
     "id": "obj-176"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*4 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      860,
      120,
      22
     ],
     "id": "obj-177"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      20,
      900,
      120,
      22
     ],
     "id": "obj-178"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==5)||($i1==6)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      900,
      120,
      22
     ],
     "id": "obj-179"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      900,
      120,
      22
     ],
     "id": "obj-180"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      900,
      120,
      22
     ],
     "id": "obj-181"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "makenote 100 60",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      700,
      900,
      120,
      22
     ],
     "id": "obj-182"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      870,
      900,
      120,
      22
     ],
     "id": "obj-183"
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
      900,
      120,
      22
     ],
     "id": "obj-184"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 100.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      900,
      120,
      22
     ],
     "id": "obj-185"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1. 127.",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      940,
      120,
      22
     ],
     "id": "obj-186"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      940,
      120,
      22
     ],
     "id": "obj-187"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 5",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      360,
      940,
      120,
      22
     ],
     "id": "obj-188"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*5 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      940,
      120,
      22
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      940,
      120,
      22
     ],
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)||($i1==3)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      940,
      120,
      22
     ],
     "id": "obj-191"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      940,
      120,
      22
     ],
     "id": "obj-192"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1210,
      940,
      56.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1233.0,
      81.0,
      56.0,
      15.0
     ],
     "varname": "pg0_chlen",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Length",
       "parameter_shortname": "Chord Len",
       "parameter_mmin": 0.0,
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "1/16",
        "1/8",
        "1/4",
        "1/2",
        "1 bar",
        "To next"
       ]
      }
     },
     "id": "obj-193"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "flush",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      980,
      120,
      22
     ],
     "id": "obj-194"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      190,
      980,
      120,
      22
     ],
     "id": "obj-195"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b b b b",
     "numinlets": 1,
     "numoutlets": 6,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      360,
      980,
      120,
      22
     ],
     "id": "obj-196"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_chlen",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      980,
      120,
      22
     ],
     "id": "obj-197"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "edge~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      980,
      120,
      22
     ],
     "id": "obj-198"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      870,
      980,
      120,
      22
     ],
     "id": "obj-199"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1040,
      980,
      120,
      22
     ],
     "id": "obj-200"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      980,
      120,
      22
     ],
     "id": "obj-201"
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
      1020,
      120,
      22
     ],
     "id": "obj-202"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 127.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1020,
      120,
      22
     ],
     "id": "obj-203"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip 1. 127.",
     "numinlets": 3,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1020,
      120,
      22
     ],
     "id": "obj-204"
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
      530,
      1020,
      120,
      22
     ],
     "id": "obj-205"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      700,
      1020,
      120,
      22
     ],
     "id": "obj-206"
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
      870,
      1020,
      120,
      22
     ],
     "id": "obj-207"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1040,
      1020,
      120,
      22
     ],
     "id": "obj-208"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "split 1 127",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      1020,
      120,
      22
     ],
     "id": "obj-209"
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
      1060,
      120,
      22
     ],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      190,
      1060,
      120,
      22
     ],
     "id": "obj-211"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "split 1 127",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      1060,
      120,
      22
     ],
     "id": "obj-212"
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
      530,
      1060,
      120,
      22
     ],
     "id": "obj-213"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      700,
      1060,
      120,
      22
     ],
     "id": "obj-214"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "split 1 127",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      1060,
      120,
      22
     ],
     "id": "obj-215"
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
      1060,
      120,
      22
     ],
     "id": "obj-216"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1210,
      1060,
      120,
      22
     ],
     "id": "obj-217"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "split 1 127",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1100,
      120,
      22
     ],
     "id": "obj-218"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1100,
      120,
      22
     ],
     "id": "obj-219"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "midiformat 3",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      360,
      1100,
      120,
      22
     ],
     "id": "obj-220"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($i1==0)*3 + ($i1!=0)*1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1100,
      120,
      22
     ],
     "id": "obj-221"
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
      700,
      1100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      81.0,
      44.0,
      18.0
     ],
     "varname": "pg0_link",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Link To NACHTBUS",
       "parameter_shortname": "Link",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-222"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      870,
      1100,
      46.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      852.0,
      82.0,
      46.0,
      16.0
     ],
     "varname": "pg0_linkbus",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Link Bus",
       "parameter_shortname": "Bus",
       "parameter_mmin": 0.0,
       "parameter_mmax": 7.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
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
       ]
      }
     },
     "id": "obj-223"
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
      1040,
      1100,
      120,
      22
     ],
     "id": "obj-224"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route 0 1 2 3 4 5 6 7",
     "numinlets": 1,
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
      1210,
      1100,
      120,
      22
     ],
     "id": "obj-225"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "switch 8 1",
     "numinlets": 9,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1140,
      120,
      22
     ],
     "id": "obj-226"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1140,
      120,
      22
     ],
     "id": "obj-227"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t i i",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "int"
     ],
     "patching_rect": [
      360,
      1140,
      120,
      22
     ],
     "id": "obj-228"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route linkpat linkroot linkscale linkswing linkhumanize linkvoicing linksub_note",
     "numinlets": 1,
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
      530,
      1140,
      120,
      22
     ],
     "id": "obj-229"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkpat",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1140,
      120,
      22
     ],
     "id": "obj-230"
    }
   },
   {
    "box": {
     "maxclass": "live.menu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "float",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      870,
      1140,
      92.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1131.0,
      106.0,
      92.0,
      15.0
     ],
     "varname": "pg0_suboct",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Octave",
       "parameter_shortname": "Sub Oct",
       "parameter_mmin": 0.0,
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "SUB OCT -2",
        "SUB OCT -1",
        "SUB OCT 0",
        "SUB OCT +1",
        "SUB OCT +2"
       ]
      }
     },
     "id": "obj-231"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i 38",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1040,
      1140,
      120,
      22
     ],
     "id": "obj-232"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b i",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "int"
     ],
     "patching_rect": [
      1210,
      1140,
      120,
      22
     ],
     "id": "obj-233"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 + ($i2 - 2) * 12",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1180,
      120,
      22
     ],
     "id": "obj-234"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1180,
      120,
      22
     ],
     "id": "obj-235"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      360,
      1180,
      120,
      22
     ],
     "id": "obj-236"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      1180,
      120,
      22
     ],
     "id": "obj-237"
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
      700,
      1180,
      120,
      22
     ],
     "id": "obj-238"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "RND MEL",
     "texton": "RND MEL",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      1180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1177.0,
      66.0,
      46.0,
      15.0
     ],
     "varname": "pg0_submel",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Rnd Melody",
       "parameter_shortname": "Sub Mel",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-239"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "regrey",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1180,
      80,
      22
     ],
     "id": "obj-240"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1180,
      120,
      22
     ],
     "id": "obj-241"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkmode",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1220,
      120,
      22
     ],
     "id": "obj-242"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      190,
      1220,
      120,
      22
     ],
     "id": "obj-243"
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
      1220,
      120,
      22
     ],
     "id": "obj-244"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      530,
      1220,
      120,
      22
     ],
     "id": "obj-245"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b i i",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "patching_rect": [
      700,
      1220,
      120,
      22
     ],
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "+ 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      870,
      1220,
      120,
      22
     ],
     "id": "obj-247"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1220,
      120,
      22
     ],
     "id": "obj-248"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      1210,
      1220,
      120,
      22
     ],
     "id": "obj-249"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_dancer.js",
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      20,
      1260,
      104,
      158
     ],
     "presentation": 1,
     "presentation_rect": [
      1296.0,
      4.0,
      104.0,
      158.0
     ],
     "varname": "dancer",
     "id": "obj-250"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 20",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      190,
      1260,
      120,
      22
     ],
     "id": "obj-251"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend tick",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1260,
      120,
      22
     ],
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend tickpos",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1260,
      120,
      22
     ],
     "id": "obj-253"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      1260,
      120,
      22
     ],
     "id": "obj-254"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "kickenv 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      1260,
      80,
      22
     ],
     "id": "obj-255"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1040,
      1260,
      120,
      22
     ],
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "kickenv 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1260,
      80,
      22
     ],
     "id": "obj-257"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hit 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1300,
      80,
      22
     ],
     "id": "obj-258"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hit 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1300,
      80,
      22
     ],
     "id": "obj-259"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hit 2",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1300,
      80,
      22
     ],
     "id": "obj-260"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hit 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1300,
      80,
      22
     ],
     "id": "obj-261"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "hit 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1300,
      80,
      22
     ],
     "id": "obj-262"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      870,
      1300,
      120,
      22
     ],
     "id": "obj-263"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "shuffle",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1300,
      80,
      22
     ],
     "id": "obj-264"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend playstate",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1300,
      120,
      22
     ],
     "id": "obj-265"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "i",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20,
      1340,
      120,
      22
     ],
     "id": "obj-266"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      190,
      1340,
      120,
      22
     ],
     "id": "obj-267"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      360,
      1340,
      120,
      22
     ],
     "id": "obj-268"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "stop",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1340,
      80,
      22
     ],
     "id": "obj-269"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 2000",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      700,
      1340,
      120,
      22
     ],
     "id": "obj-270"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      870,
      1340,
      120,
      22
     ],
     "id": "obj-271"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "start",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1340,
      80,
      22
     ],
     "id": "obj-272"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "stop",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1340,
      80,
      22
     ],
     "id": "obj-273"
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
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      1
     ],
     "destination": [
      "obj-6",
      0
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
      0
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
      "obj-8",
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
      5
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
      "obj-11",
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
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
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
      "obj-16",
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
      "obj-16",
      5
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
      "obj-16",
      0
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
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
      "obj-19",
      0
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
      1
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
      "obj-16",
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
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      1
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
      "obj-16",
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
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      1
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
      "obj-16",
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      1
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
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
      "obj-16",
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
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      1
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
      "obj-16",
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
      "obj-16",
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
      1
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
      "obj-16",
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
      "obj-16",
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
      "obj-47",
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
      "obj-48",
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
      "obj-16",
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
      1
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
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
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      1
     ],
     "destination": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      3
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
      "obj-62",
      0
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
      "obj-63",
      1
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
      "obj-16",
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
      "obj-86",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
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
      "obj-89",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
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
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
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
      "obj-5",
      0
     ],
     "destination": [
      "obj-99",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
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
      "obj-89",
      0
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
      "obj-102",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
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
      "obj-101",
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
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      11
     ],
     "destination": [
      "obj-107",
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
      "obj-16",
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
      "obj-5",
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
      "obj-1",
      0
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
      "obj-108",
      0
     ],
     "destination": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-113",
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
      "obj-113",
      1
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
      "obj-114",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-115",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      20
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      1
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-117",
      0
     ],
     "destination": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-118",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      0
     ],
     "destination": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
      0
     ],
     "destination": [
      "obj-115",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-115",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      1
     ],
     "destination": [
      "obj-120",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
      0
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-122",
      0
     ],
     "destination": [
      "obj-121",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-124",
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
      "obj-125",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-126",
      1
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
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-128",
      1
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
      "obj-129",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-128",
      0
     ],
     "destination": [
      "obj-131",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      16
     ],
     "destination": [
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      1
     ],
     "destination": [
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-132",
      0
     ],
     "destination": [
      "obj-133",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-129",
      0
     ],
     "destination": [
      "obj-133",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-133",
      0
     ],
     "destination": [
      "obj-130",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      21
     ],
     "destination": [
      "obj-135",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      1
     ],
     "destination": [
      "obj-135",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-135",
      0
     ],
     "destination": [
      "obj-136",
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
      "obj-136",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
      0
     ],
     "destination": [
      "obj-130",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-129",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-130",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      1
     ],
     "destination": [
      "obj-138",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-138",
      0
     ],
     "destination": [
      "obj-139",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-140",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-140",
      0
     ],
     "destination": [
      "obj-139",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      15
     ],
     "destination": [
      "obj-141",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
      1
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
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-143",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-142",
      0
     ],
     "destination": [
      "obj-144",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-145",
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
      "obj-146",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      0
     ],
     "destination": [
      "obj-146",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      16
     ],
     "destination": [
      "obj-147",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      1
     ],
     "destination": [
      "obj-147",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-147",
      0
     ],
     "destination": [
      "obj-148",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      0
     ],
     "destination": [
      "obj-148",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-149",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      21
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      2
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-150",
      0
     ],
     "destination": [
      "obj-151",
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
      "obj-151",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-153",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-153",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      17
     ],
     "destination": [
      "obj-154",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-155",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      0
     ],
     "destination": [
      "obj-155",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      1
     ],
     "destination": [
      "obj-155",
      1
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
      "obj-156",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      0
     ],
     "destination": [
      "obj-157",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-155",
      0
     ],
     "destination": [
      "obj-157",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-158",
      1
     ],
     "destination": [
      "obj-149",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-158",
      0
     ],
     "destination": [
      "obj-145",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-153",
      0
     ],
     "destination": [
      "obj-159",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-159",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      0
     ],
     "destination": [
      "obj-159",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      1
     ],
     "destination": [
      "obj-149",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-161",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-162",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-163",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-163",
      0
     ],
     "destination": [
      "obj-162",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-165",
      1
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
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-124",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-155",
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
      "obj-166",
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
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-168",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-169",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-168",
      0
     ],
     "destination": [
      "obj-171",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      12
     ],
     "destination": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      1
     ],
     "destination": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-173",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-174",
      0
     ],
     "destination": [
      "obj-170",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      0
     ],
     "destination": [
      "obj-169",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-170",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      0
     ],
     "destination": [
      "obj-175",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      1
     ],
     "destination": [
      "obj-175",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-175",
      0
     ],
     "destination": [
      "obj-176",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-176",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      0
     ],
     "destination": [
      "obj-176",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      9
     ],
     "destination": [
      "obj-178",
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
      "obj-179",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-179",
      0
     ],
     "destination": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-178",
      0
     ],
     "destination": [
      "obj-180",
      1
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
      "obj-181",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-181",
      0
     ],
     "destination": [
      "obj-182",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-180",
      0
     ],
     "destination": [
      "obj-183",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      13
     ],
     "destination": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-183",
      1
     ],
     "destination": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-184",
      0
     ],
     "destination": [
      "obj-185",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-185",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-185",
      0
     ],
     "destination": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-186",
      0
     ],
     "destination": [
      "obj-182",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-183",
      0
     ],
     "destination": [
      "obj-181",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-182",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-182",
      0
     ],
     "destination": [
      "obj-187",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-182",
      1
     ],
     "destination": [
      "obj-187",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      0
     ],
     "destination": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-188",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-189",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-189",
      0
     ],
     "destination": [
      "obj-188",
      6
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
      "obj-190",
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
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-191",
      0
     ],
     "destination": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-190",
      0
     ],
     "destination": [
      "obj-192",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-195",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-195",
      1
     ],
     "destination": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-195",
      0
     ],
     "destination": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-193",
      0
     ],
     "destination": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-197",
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
      "obj-1",
      19
     ],
     "destination": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-198",
      1
     ],
     "destination": [
      "obj-194",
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
      "obj-199",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-199",
      0
     ],
     "destination": [
      "obj-194",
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
      "obj-200",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-200",
      0
     ],
     "destination": [
      "obj-194",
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
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      5
     ],
     "destination": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-202",
      0
     ],
     "destination": [
      "obj-203",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-203",
      0
     ],
     "destination": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-204",
      0
     ],
     "destination": [
      "obj-201",
      1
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
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      4
     ],
     "destination": [
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-205",
      0
     ],
     "destination": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-206",
      0
     ],
     "destination": [
      "obj-201",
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
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      3
     ],
     "destination": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-207",
      0
     ],
     "destination": [
      "obj-208",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      0
     ],
     "destination": [
      "obj-209",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-209",
      0
     ],
     "destination": [
      "obj-201",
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
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      2
     ],
     "destination": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-210",
      0
     ],
     "destination": [
      "obj-211",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-211",
      0
     ],
     "destination": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-212",
      0
     ],
     "destination": [
      "obj-201",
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
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      1
     ],
     "destination": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-213",
      0
     ],
     "destination": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-214",
      0
     ],
     "destination": [
      "obj-215",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-215",
      0
     ],
     "destination": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      14
     ],
     "destination": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      0
     ],
     "destination": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-216",
      0
     ],
     "destination": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-217",
      0
     ],
     "destination": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-218",
      0
     ],
     "destination": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-201",
      0
     ],
     "destination": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-194",
      0
     ],
     "destination": [
      "obj-219",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-194",
      1
     ],
     "destination": [
      "obj-219",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-219",
      0
     ],
     "destination": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-220",
      0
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
      "obj-110",
      0
     ],
     "destination": [
      "obj-221",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      0
     ],
     "destination": [
      "obj-220",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-224",
      0
     ],
     "destination": [
      "obj-225",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      0
     ],
     "destination": [
      "obj-226",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      1
     ],
     "destination": [
      "obj-226",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      2
     ],
     "destination": [
      "obj-226",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      3
     ],
     "destination": [
      "obj-226",
      4
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      4
     ],
     "destination": [
      "obj-226",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      5
     ],
     "destination": [
      "obj-226",
      6
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      6
     ],
     "destination": [
      "obj-226",
      7
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-225",
      7
     ],
     "destination": [
      "obj-226",
      8
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-222",
      0
     ],
     "destination": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      1
     ],
     "destination": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-226",
      0
     ],
     "destination": [
      "obj-227",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-227",
      0
     ],
     "destination": [
      "obj-229",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-229",
      0
     ],
     "destination": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-230",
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
      "obj-229",
      1
     ],
     "destination": [
      "obj-89",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-229",
      2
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
      "obj-229",
      3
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
      "obj-229",
      4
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
      "obj-229",
      5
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
      "obj-229",
      6
     ],
     "destination": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-231",
      0
     ],
     "destination": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      1
     ],
     "destination": [
      "obj-234",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      0
     ],
     "destination": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-232",
      0
     ],
     "destination": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-234",
      0
     ],
     "destination": [
      "obj-235",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-235",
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
      "obj-228",
      0
     ],
     "destination": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      1
     ],
     "destination": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-237",
      0
     ],
     "destination": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-238",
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
      "obj-238",
      0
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
      "obj-238",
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
      "obj-238",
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
      "obj-238",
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
      "obj-238",
      0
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
      "obj-238",
      0
     ],
     "destination": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-238",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-238",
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
      "obj-238",
      0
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
      "obj-238",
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
      "obj-238",
      0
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
      "obj-238",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-240",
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
      "obj-123",
      0
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-193",
      0
     ],
     "destination": [
      "obj-240",
      0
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
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      1
     ],
     "destination": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-237",
      0
     ],
     "destination": [
      "obj-241",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-222",
      0
     ],
     "destination": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-242",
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
      "obj-222",
      0
     ],
     "destination": [
      "obj-243",
      1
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
      "obj-243",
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
      "obj-241",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-241",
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
      "obj-243",
      0
     ],
     "destination": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-243",
      0
     ],
     "destination": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-243",
      0
     ],
     "destination": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-245",
      0
     ],
     "destination": [
      "obj-244",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-236",
      0
     ],
     "destination": [
      "obj-245",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-223",
      0
     ],
     "destination": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      2
     ],
     "destination": [
      "obj-247",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-247",
      0
     ],
     "destination": [
      "obj-226",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      1
     ],
     "destination": [
      "obj-245",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-228",
      1
     ],
     "destination": [
      "obj-248",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-243",
      0
     ],
     "destination": [
      "obj-248",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-246",
      0
     ],
     "destination": [
      "obj-248",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-248",
      0
     ],
     "destination": [
      "obj-245",
      0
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
      "obj-249",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-249",
      1
     ],
     "destination": [
      "obj-243",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-249",
      0
     ],
     "destination": [
      "obj-223",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      10
     ],
     "destination": [
      "obj-251",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-251",
      0
     ],
     "destination": [
      "obj-252",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-252",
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
      "obj-251",
      0
     ],
     "destination": [
      "obj-253",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-253",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-254",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-254",
      1
     ],
     "destination": [
      "obj-255",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-255",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-254",
      0
     ],
     "destination": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-256",
      0
     ],
     "destination": [
      "obj-257",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-257",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-258",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-258",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-164",
      0
     ],
     "destination": [
      "obj-259",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-260",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-168",
      0
     ],
     "destination": [
      "obj-261",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-261",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-180",
      0
     ],
     "destination": [
      "obj-262",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-262",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      3
     ],
     "destination": [
      "obj-250",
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
      "obj-263",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-263",
      1
     ],
     "destination": [
      "obj-264",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-264",
      0
     ],
     "destination": [
      "obj-250",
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
      "obj-265",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-265",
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
      "obj-265",
      0
     ],
     "destination": [
      "obj-250",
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
      "obj-266",
      1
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
      "obj-266",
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
      "obj-267",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-266",
      0
     ],
     "destination": [
      "obj-267",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-267",
      0
     ],
     "destination": [
      "obj-268",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-268",
      1
     ],
     "destination": [
      "obj-269",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-269",
      0
     ],
     "destination": [
      "obj-270",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-267",
      1
     ],
     "destination": [
      "obj-271",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-271",
      0
     ],
     "destination": [
      "obj-270",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-268",
      0
     ],
     "destination": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-270",
      0
     ],
     "destination": [
      "obj-273",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-272",
      0
     ],
     "destination": [
      "obj-251",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-273",
      0
     ],
     "destination": [
      "obj-251",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-17": [
    "Pattern Data",
    "Pattern",
    0
   ],
   "obj-19": [
    "Roll",
    "ROLL",
    0
   ],
   "obj-20": [
    "Back",
    "BACK",
    0
   ],
   "obj-21": [
    "Init",
    "INIT",
    0
   ],
   "obj-28": [
    "Mute Kick",
    "M Kick",
    0
   ],
   "obj-30": [
    "Dice Kick",
    "D Kick",
    0
   ],
   "obj-33": [
    "Mute Sub",
    "M Sub",
    0
   ],
   "obj-35": [
    "Dice Sub",
    "D Sub",
    0
   ],
   "obj-38": [
    "Mute Chord",
    "M Chord",
    0
   ],
   "obj-40": [
    "Dice Chord",
    "D Chord",
    0
   ],
   "obj-43": [
    "Mute Pitch",
    "M Pitch",
    0
   ],
   "obj-45": [
    "Dice Pitch",
    "D Pitch",
    0
   ],
   "obj-48": [
    "Mute Open Hat",
    "M Open",
    0
   ],
   "obj-50": [
    "Dice Open Hat",
    "D Open",
    0
   ],
   "obj-53": [
    "Mute Closed Hat",
    "M Cls",
    0
   ],
   "obj-55": [
    "Dice Closed Hat",
    "D Cls",
    0
   ],
   "obj-60": [
    "Pattern Slot",
    "Pattern",
    0
   ],
   "obj-65": [
    "Humanize",
    "Humanize",
    0
   ],
   "obj-66": [
    "Chord Density",
    "Density",
    0
   ],
   "obj-84": [
    "Swing",
    "Swing",
    0
   ],
   "obj-86": [
    "Gate Length",
    "Gate",
    0
   ],
   "obj-88": [
    "Drum Velocity",
    "Velocity",
    0
   ],
   "obj-89": [
    "Key",
    "Key",
    0
   ],
   "obj-91": [
    "Chord Octave",
    "Chord Oct",
    0
   ],
   "obj-93": [
    "Kick Note",
    "Kick Note",
    0
   ],
   "obj-94": [
    "Sub Note",
    "Sub Note",
    0
   ],
   "obj-95": [
    "Open Hat Note",
    "Open Note",
    0
   ],
   "obj-96": [
    "Closed Hat Note",
    "Closed Note",
    0
   ],
   "obj-97": [
    "Sub Velocity",
    "Sub Vel",
    0
   ],
   "obj-101": [
    "Sub Follows Key",
    "Sub=Key",
    0
   ],
   "obj-102": [
    "Scale",
    "Scale",
    0
   ],
   "obj-104": [
    "Chord Voicing",
    "Voicing",
    0
   ],
   "obj-108": [
    "Output Lane",
    "Out",
    0
   ],
   "obj-123": [
    "Sub Tie",
    "Sub Tie",
    0
   ],
   "obj-193": [
    "Chord Length",
    "Chord Len",
    0
   ],
   "obj-222": [
    "Link To NACHTBUS",
    "Link",
    0
   ],
   "obj-223": [
    "Link Bus",
    "Bus",
    0
   ],
   "obj-231": [
    "Sub Octave",
    "Sub Oct",
    0
   ],
   "obj-239": [
    "Sub Rnd Melody",
    "Sub Mel",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "GROOVE",
     "parameters": [
      "Link To NACHTBUS",
      "Link Bus",
      "Output Lane",
      "Pattern Slot",
      "Humanize",
      "Swing",
      "Scale",
      "Chord Voicing"
     ]
    },
    "1": {
     "index": 1,
     "name": "SETTINGS",
     "parameters": [
      "Swing",
      "Gate Length",
      "Drum Velocity",
      "Key",
      "Chord Octave",
      "Kick Note",
      "Sub Note",
      "Open Hat Note"
     ]
    },
    "2": {
     "index": 2,
     "name": "LANE DICE",
     "parameters": [
      "Dice Kick",
      "Dice Sub",
      "Dice Chord",
      "Dice Pitch",
      "Dice Open Hat",
      "Dice Closed Hat",
      "Roll",
      "Back"
     ]
    },
    "3": {
     "index": 3,
     "name": "MUTES",
     "parameters": [
      "Mute Kick",
      "Mute Sub",
      "Mute Chord",
      "Mute Pitch",
      "Mute Open Hat",
      "Mute Closed Hat",
      "Init",
      "Closed Hat Note"
     ]
    }
   },
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "nb_seq.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "nb_dancer.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "nb_follow.js",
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
   "amxdtype": 1835887981,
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