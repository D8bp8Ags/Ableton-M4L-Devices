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
   1012.0,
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
  "devicewidth": 1012.0,
  "description": "NACHTBUS - dub techno groove box",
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
     "numinlets": 2,
     "numoutlets": 26,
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
         "code": "\nblep(t, dt) {\n\tbx1 = t / dt;\n\tbx2 = (t - 1) / dt;\n\treturn (t < dt) ? (bx1 + bx1 - bx1 * bx1 - 1) : ((t > 1 - dt) ? (bx2 * bx2 + bx2 + bx2 + 1) : 0);\n}\n\nlanepos(n, lnin, dr) {\n\tlnn = max(1, floor(lnin + 0.5));\n\tfw = n - floor((n + 0.5) / lnn) * lnn;   // +0.5: whole-number division must not come out as 0.9999 in gen~\n\tper = max(1, 2 * lnn - 2);\n\tpp = n - floor((n + 0.5) / per) * per;\n\tpg = (pp < lnn) ? pp : per - pp;\n\treturn (dr < 0.5) ? fw : ((dr < 1.5) ? (lnn - 1 - fw) : pg);\n}\n\nbitof(m, i) {\n\tba = floor(m / pow(2, i) + 0.000001);\n\treturn ba - 2 * floor((ba + 0.5) / 2);\n}\n\ndegsemi(d, sc) {\n\toc = floor((floor(d + 0.5) + 0.5) / 7);   // +0.5: 7/7 can come out as 0.9999 in gen~ (gave E instead of F# an octave up)\n\tdi = floor(d + 0.5) - 7 * oc;\n\ts1 = (sc > 1.5) ? 1 : 2;\n\ts5 = (sc > 0.5 && sc < 1.5) ? 9 : 8;\n\tst = (di < 0.5) ? 0 : (di < 1.5) ? s1 : (di < 2.5) ? 3 : (di < 3.5) ? 5 : (di < 4.5) ? 7 : (di < 5.5) ? s5 : 10;\n\treturn st + 12 * oc;\n}\n\ndbgain(db) {\n\treturn (db <= -69.9) ? 0 : dbtoa(db);\n}\n\nParam p_k0(4369.0);\nParam p_k1(4369.0);\nParam p_k2(4369.0);\nParam p_k3(4369.0);\nParam p_s0(65535.0);\nParam p_s1(65535.0);\nParam p_s2(65535.0);\nParam p_s3(65535.0);\nParam p_o0(17476.0);\nParam p_o1(17476.0);\nParam p_o2(17476.0);\nParam p_o3(17476.0);\nParam p_h0(65535.0);\nParam p_h1(65535.0);\nParam p_h2(65535.0);\nParam p_h3(65535.0);\nParam p_cl0(0.0);\nParam p_cl1(0.0);\nParam p_cl2(0.0);\nParam p_cl3(0.85);\nParam p_cl4(0.0);\nParam p_cl5(0.0);\nParam p_cl6(0.0);\nParam p_cl7(0.0);\nParam p_cl8(0.0);\nParam p_cl9(0.0);\nParam p_cl10(0.6);\nParam p_cl11(0.0);\nParam p_cl12(0.0);\nParam p_cl13(0.0);\nParam p_cl14(0.45);\nParam p_cl15(0.0);\nParam p_cl16(0.0);\nParam p_cl17(0.0);\nParam p_cl18(0.0);\nParam p_cl19(0.85);\nParam p_cl20(0.0);\nParam p_cl21(0.0);\nParam p_cl22(0.0);\nParam p_cl23(0.0);\nParam p_cl24(0.0);\nParam p_cl25(0.0);\nParam p_cl26(0.6);\nParam p_cl27(0.0);\nParam p_cl28(0.0);\nParam p_cl29(0.0);\nParam p_cl30(0.45);\nParam p_cl31(0.0);\nParam p_cl32(0.0);\nParam p_cl33(0.0);\nParam p_cl34(0.0);\nParam p_cl35(0.85);\nParam p_cl36(0.0);\nParam p_cl37(0.0);\nParam p_cl38(0.0);\nParam p_cl39(0.0);\nParam p_cl40(0.0);\nParam p_cl41(0.0);\nParam p_cl42(0.6);\nParam p_cl43(0.0);\nParam p_cl44(0.0);\nParam p_cl45(0.0);\nParam p_cl46(0.45);\nParam p_cl47(0.0);\nParam p_cl48(0.0);\nParam p_cl49(0.0);\nParam p_cl50(0.0);\nParam p_cl51(0.85);\nParam p_cl52(0.0);\nParam p_cl53(0.0);\nParam p_cl54(0.0);\nParam p_cl55(0.0);\nParam p_cl56(0.0);\nParam p_cl57(0.0);\nParam p_cl58(0.6);\nParam p_cl59(0.0);\nParam p_cl60(0.0);\nParam p_cl61(0.0);\nParam p_cl62(0.45);\nParam p_cl63(0.0);\nParam p_pt0(0.0);\nParam p_pt1(0.0);\nParam p_pt2(0.0);\nParam p_pt3(0.0);\nParam p_pt4(0.0);\nParam p_pt5(0.0);\nParam p_pt6(0.0);\nParam p_pt7(0.0);\nParam p_pt8(0.0);\nParam p_pt9(0.0);\nParam p_pt10(0.0);\nParam p_pt11(0.0);\nParam p_pt12(0.0);\nParam p_pt13(0.0);\nParam p_pt14(0.0);\nParam p_pt15(0.0);\nParam p_pt16(0.0);\nParam p_pt17(0.0);\nParam p_pt18(0.0);\nParam p_pt19(0.0);\nParam p_pt20(0.0);\nParam p_pt21(0.0);\nParam p_pt22(0.0);\nParam p_pt23(0.0);\nParam p_pt24(0.0);\nParam p_pt25(0.0);\nParam p_pt26(0.0);\nParam p_pt27(0.0);\nParam p_pt28(0.0);\nParam p_pt29(0.0);\nParam p_pt30(0.0);\nParam p_pt31(0.0);\nParam p_pt32(0.0);\nParam p_pt33(0.0);\nParam p_pt34(0.0);\nParam p_pt35(0.0);\nParam p_pt36(0.0);\nParam p_pt37(0.0);\nParam p_pt38(0.0);\nParam p_pt39(0.0);\nParam p_pt40(0.0);\nParam p_pt41(0.0);\nParam p_pt42(0.0);\nParam p_pt43(0.0);\nParam p_pt44(0.0);\nParam p_pt45(0.0);\nParam p_pt46(0.0);\nParam p_pt47(0.0);\nParam p_pt48(0.0);\nParam p_pt49(0.0);\nParam p_pt50(0.0);\nParam p_pt51(0.0);\nParam p_pt52(0.0);\nParam p_pt53(0.0);\nParam p_pt54(0.0);\nParam p_pt55(0.0);\nParam p_pt56(0.0);\nParam p_pt57(0.0);\nParam p_pt58(0.0);\nParam p_pt59(0.0);\nParam p_pt60(0.0);\nParam p_pt61(0.0);\nParam p_pt62(0.0);\nParam p_pt63(0.0);\nParam p_sd0(0.0);\nParam p_sd1(0.0);\nParam p_sd2(0.0);\nParam p_sd3(0.0);\nParam p_sd4(0.0);\nParam p_sd5(0.0);\nParam p_sd6(0.0);\nParam p_sd7(0.0);\nParam p_sd8(0.0);\nParam p_sd9(0.0);\nParam p_sd10(0.0);\nParam p_sd11(0.0);\nParam p_sd12(0.0);\nParam p_sd13(0.0);\nParam p_sd14(0.0);\nParam p_sd15(0.0);\nParam p_sd16(0.0);\nParam p_sd17(0.0);\nParam p_sd18(0.0);\nParam p_sd19(0.0);\nParam p_sd20(0.0);\nParam p_sd21(0.0);\nParam p_sd22(0.0);\nParam p_sd23(0.0);\nParam p_sd24(0.0);\nParam p_sd25(0.0);\nParam p_sd26(0.0);\nParam p_sd27(0.0);\nParam p_sd28(0.0);\nParam p_sd29(0.0);\nParam p_sd30(0.0);\nParam p_sd31(0.0);\nParam p_sd32(0.0);\nParam p_sd33(0.0);\nParam p_sd34(0.0);\nParam p_sd35(0.0);\nParam p_sd36(0.0);\nParam p_sd37(0.0);\nParam p_sd38(0.0);\nParam p_sd39(0.0);\nParam p_sd40(0.0);\nParam p_sd41(0.0);\nParam p_sd42(0.0);\nParam p_sd43(0.0);\nParam p_sd44(0.0);\nParam p_sd45(0.0);\nParam p_sd46(0.0);\nParam p_sd47(0.0);\nParam p_sd48(0.0);\nParam p_sd49(0.0);\nParam p_sd50(0.0);\nParam p_sd51(0.0);\nParam p_sd52(0.0);\nParam p_sd53(0.0);\nParam p_sd54(0.0);\nParam p_sd55(0.0);\nParam p_sd56(0.0);\nParam p_sd57(0.0);\nParam p_sd58(0.0);\nParam p_sd59(0.0);\nParam p_sd60(0.0);\nParam p_sd61(0.0);\nParam p_sd62(0.0);\nParam p_sd63(0.0);\nParam p_cd0(0.0);\nParam p_cd1(0.0);\nParam p_cd2(0.0);\nParam p_cd3(0.0);\nParam p_cd4(0.0);\nParam p_cd5(0.0);\nParam p_cd6(0.0);\nParam p_cd7(0.0);\nParam p_cd8(0.0);\nParam p_cd9(0.0);\nParam p_cd10(0.0);\nParam p_cd11(0.0);\nParam p_cd12(0.0);\nParam p_cd13(0.0);\nParam p_cd14(0.0);\nParam p_cd15(0.0);\nParam p_cd16(0.0);\nParam p_cd17(0.0);\nParam p_cd18(0.0);\nParam p_cd19(0.0);\nParam p_cd20(0.0);\nParam p_cd21(0.0);\nParam p_cd22(0.0);\nParam p_cd23(0.0);\nParam p_cd24(0.0);\nParam p_cd25(0.0);\nParam p_cd26(0.0);\nParam p_cd27(0.0);\nParam p_cd28(0.0);\nParam p_cd29(0.0);\nParam p_cd30(0.0);\nParam p_cd31(0.0);\nParam p_cd32(0.0);\nParam p_cd33(0.0);\nParam p_cd34(0.0);\nParam p_cd35(0.0);\nParam p_cd36(0.0);\nParam p_cd37(0.0);\nParam p_cd38(0.0);\nParam p_cd39(0.0);\nParam p_cd40(0.0);\nParam p_cd41(0.0);\nParam p_cd42(0.0);\nParam p_cd43(0.0);\nParam p_cd44(0.0);\nParam p_cd45(0.0);\nParam p_cd46(0.0);\nParam p_cd47(0.0);\nParam p_cd48(0.0);\nParam p_cd49(0.0);\nParam p_cd50(0.0);\nParam p_cd51(0.0);\nParam p_cd52(0.0);\nParam p_cd53(0.0);\nParam p_cd54(0.0);\nParam p_cd55(0.0);\nParam p_cd56(0.0);\nParam p_cd57(0.0);\nParam p_cd58(0.0);\nParam p_cd59(0.0);\nParam p_cd60(0.0);\nParam p_cd61(0.0);\nParam p_cd62(0.0);\nParam p_cd63(0.0);\nParam p_kv0(1.0);\nParam p_kv1(1.0);\nParam p_kv2(1.0);\nParam p_kv3(1.0);\nParam p_kv4(1.0);\nParam p_kv5(1.0);\nParam p_kv6(1.0);\nParam p_kv7(1.0);\nParam p_kv8(1.0);\nParam p_kv9(1.0);\nParam p_kv10(1.0);\nParam p_kv11(1.0);\nParam p_kv12(1.0);\nParam p_kv13(1.0);\nParam p_kv14(1.0);\nParam p_kv15(1.0);\nParam p_kv16(1.0);\nParam p_kv17(1.0);\nParam p_kv18(1.0);\nParam p_kv19(1.0);\nParam p_kv20(1.0);\nParam p_kv21(1.0);\nParam p_kv22(1.0);\nParam p_kv23(1.0);\nParam p_kv24(1.0);\nParam p_kv25(1.0);\nParam p_kv26(1.0);\nParam p_kv27(1.0);\nParam p_kv28(1.0);\nParam p_kv29(1.0);\nParam p_kv30(1.0);\nParam p_kv31(1.0);\nParam p_kv32(1.0);\nParam p_kv33(1.0);\nParam p_kv34(1.0);\nParam p_kv35(1.0);\nParam p_kv36(1.0);\nParam p_kv37(1.0);\nParam p_kv38(1.0);\nParam p_kv39(1.0);\nParam p_kv40(1.0);\nParam p_kv41(1.0);\nParam p_kv42(1.0);\nParam p_kv43(1.0);\nParam p_kv44(1.0);\nParam p_kv45(1.0);\nParam p_kv46(1.0);\nParam p_kv47(1.0);\nParam p_kv48(1.0);\nParam p_kv49(1.0);\nParam p_kv50(1.0);\nParam p_kv51(1.0);\nParam p_kv52(1.0);\nParam p_kv53(1.0);\nParam p_kv54(1.0);\nParam p_kv55(1.0);\nParam p_kv56(1.0);\nParam p_kv57(1.0);\nParam p_kv58(1.0);\nParam p_kv59(1.0);\nParam p_kv60(1.0);\nParam p_kv61(1.0);\nParam p_kv62(1.0);\nParam p_kv63(1.0);\nParam p_sv0(1.0);\nParam p_sv1(1.0);\nParam p_sv2(1.0);\nParam p_sv3(1.0);\nParam p_sv4(1.0);\nParam p_sv5(1.0);\nParam p_sv6(1.0);\nParam p_sv7(1.0);\nParam p_sv8(1.0);\nParam p_sv9(1.0);\nParam p_sv10(1.0);\nParam p_sv11(1.0);\nParam p_sv12(1.0);\nParam p_sv13(1.0);\nParam p_sv14(1.0);\nParam p_sv15(1.0);\nParam p_sv16(1.0);\nParam p_sv17(1.0);\nParam p_sv18(1.0);\nParam p_sv19(1.0);\nParam p_sv20(1.0);\nParam p_sv21(1.0);\nParam p_sv22(1.0);\nParam p_sv23(1.0);\nParam p_sv24(1.0);\nParam p_sv25(1.0);\nParam p_sv26(1.0);\nParam p_sv27(1.0);\nParam p_sv28(1.0);\nParam p_sv29(1.0);\nParam p_sv30(1.0);\nParam p_sv31(1.0);\nParam p_sv32(1.0);\nParam p_sv33(1.0);\nParam p_sv34(1.0);\nParam p_sv35(1.0);\nParam p_sv36(1.0);\nParam p_sv37(1.0);\nParam p_sv38(1.0);\nParam p_sv39(1.0);\nParam p_sv40(1.0);\nParam p_sv41(1.0);\nParam p_sv42(1.0);\nParam p_sv43(1.0);\nParam p_sv44(1.0);\nParam p_sv45(1.0);\nParam p_sv46(1.0);\nParam p_sv47(1.0);\nParam p_sv48(1.0);\nParam p_sv49(1.0);\nParam p_sv50(1.0);\nParam p_sv51(1.0);\nParam p_sv52(1.0);\nParam p_sv53(1.0);\nParam p_sv54(1.0);\nParam p_sv55(1.0);\nParam p_sv56(1.0);\nParam p_sv57(1.0);\nParam p_sv58(1.0);\nParam p_sv59(1.0);\nParam p_sv60(1.0);\nParam p_sv61(1.0);\nParam p_sv62(1.0);\nParam p_sv63(1.0);\nParam p_ov0(1.0);\nParam p_ov1(1.0);\nParam p_ov2(1.0);\nParam p_ov3(1.0);\nParam p_ov4(1.0);\nParam p_ov5(1.0);\nParam p_ov6(1.0);\nParam p_ov7(1.0);\nParam p_ov8(1.0);\nParam p_ov9(1.0);\nParam p_ov10(1.0);\nParam p_ov11(1.0);\nParam p_ov12(1.0);\nParam p_ov13(1.0);\nParam p_ov14(1.0);\nParam p_ov15(1.0);\nParam p_ov16(1.0);\nParam p_ov17(1.0);\nParam p_ov18(1.0);\nParam p_ov19(1.0);\nParam p_ov20(1.0);\nParam p_ov21(1.0);\nParam p_ov22(1.0);\nParam p_ov23(1.0);\nParam p_ov24(1.0);\nParam p_ov25(1.0);\nParam p_ov26(1.0);\nParam p_ov27(1.0);\nParam p_ov28(1.0);\nParam p_ov29(1.0);\nParam p_ov30(1.0);\nParam p_ov31(1.0);\nParam p_ov32(1.0);\nParam p_ov33(1.0);\nParam p_ov34(1.0);\nParam p_ov35(1.0);\nParam p_ov36(1.0);\nParam p_ov37(1.0);\nParam p_ov38(1.0);\nParam p_ov39(1.0);\nParam p_ov40(1.0);\nParam p_ov41(1.0);\nParam p_ov42(1.0);\nParam p_ov43(1.0);\nParam p_ov44(1.0);\nParam p_ov45(1.0);\nParam p_ov46(1.0);\nParam p_ov47(1.0);\nParam p_ov48(1.0);\nParam p_ov49(1.0);\nParam p_ov50(1.0);\nParam p_ov51(1.0);\nParam p_ov52(1.0);\nParam p_ov53(1.0);\nParam p_ov54(1.0);\nParam p_ov55(1.0);\nParam p_ov56(1.0);\nParam p_ov57(1.0);\nParam p_ov58(1.0);\nParam p_ov59(1.0);\nParam p_ov60(1.0);\nParam p_ov61(1.0);\nParam p_ov62(1.0);\nParam p_ov63(1.0);\nParam p_hv0(1.0);\nParam p_hv1(1.0);\nParam p_hv2(1.0);\nParam p_hv3(1.0);\nParam p_hv4(1.0);\nParam p_hv5(1.0);\nParam p_hv6(1.0);\nParam p_hv7(1.0);\nParam p_hv8(1.0);\nParam p_hv9(1.0);\nParam p_hv10(1.0);\nParam p_hv11(1.0);\nParam p_hv12(1.0);\nParam p_hv13(1.0);\nParam p_hv14(1.0);\nParam p_hv15(1.0);\nParam p_hv16(1.0);\nParam p_hv17(1.0);\nParam p_hv18(1.0);\nParam p_hv19(1.0);\nParam p_hv20(1.0);\nParam p_hv21(1.0);\nParam p_hv22(1.0);\nParam p_hv23(1.0);\nParam p_hv24(1.0);\nParam p_hv25(1.0);\nParam p_hv26(1.0);\nParam p_hv27(1.0);\nParam p_hv28(1.0);\nParam p_hv29(1.0);\nParam p_hv30(1.0);\nParam p_hv31(1.0);\nParam p_hv32(1.0);\nParam p_hv33(1.0);\nParam p_hv34(1.0);\nParam p_hv35(1.0);\nParam p_hv36(1.0);\nParam p_hv37(1.0);\nParam p_hv38(1.0);\nParam p_hv39(1.0);\nParam p_hv40(1.0);\nParam p_hv41(1.0);\nParam p_hv42(1.0);\nParam p_hv43(1.0);\nParam p_hv44(1.0);\nParam p_hv45(1.0);\nParam p_hv46(1.0);\nParam p_hv47(1.0);\nParam p_hv48(1.0);\nParam p_hv49(1.0);\nParam p_hv50(1.0);\nParam p_hv51(1.0);\nParam p_hv52(1.0);\nParam p_hv53(1.0);\nParam p_hv54(1.0);\nParam p_hv55(1.0);\nParam p_hv56(1.0);\nParam p_hv57(1.0);\nParam p_hv58(1.0);\nParam p_hv59(1.0);\nParam p_hv60(1.0);\nParam p_hv61(1.0);\nParam p_hv62(1.0);\nParam p_hv63(1.0);\nParam p_len0(16.0, min=1.0, max=64.0);\nParam p_len1(16.0, min=1.0, max=64.0);\nParam p_len2(16.0, min=1.0, max=64.0);\nParam p_len3(16.0, min=1.0, max=64.0);\nParam p_len4(16.0, min=1.0, max=64.0);\nParam p_len5(16.0, min=1.0, max=64.0);\nParam p_dir0(0.0, min=0.0, max=2.0);\nParam p_dir1(0.0, min=0.0, max=2.0);\nParam p_dir2(0.0, min=0.0, max=2.0);\nParam p_dir3(0.0, min=0.0, max=2.0);\nParam p_dir4(0.0, min=0.0, max=2.0);\nParam p_dir5(0.0, min=0.0, max=2.0);\nParam p_pr0_0(100.0, min=0.0, max=100.0);\nParam p_pr0_1(100.0, min=0.0, max=100.0);\nParam p_pr0_2(100.0, min=0.0, max=100.0);\nParam p_pr0_3(100.0, min=0.0, max=100.0);\nParam p_pr0_4(100.0, min=0.0, max=100.0);\nParam p_pr0_5(100.0, min=0.0, max=100.0);\nParam p_pr0_6(100.0, min=0.0, max=100.0);\nParam p_pr0_7(100.0, min=0.0, max=100.0);\nParam p_pr0_8(100.0, min=0.0, max=100.0);\nParam p_pr0_9(100.0, min=0.0, max=100.0);\nParam p_pr0_10(100.0, min=0.0, max=100.0);\nParam p_pr0_11(100.0, min=0.0, max=100.0);\nParam p_pr0_12(100.0, min=0.0, max=100.0);\nParam p_pr0_13(100.0, min=0.0, max=100.0);\nParam p_pr0_14(100.0, min=0.0, max=100.0);\nParam p_pr0_15(100.0, min=0.0, max=100.0);\nParam p_pr0_16(100.0, min=0.0, max=100.0);\nParam p_pr0_17(100.0, min=0.0, max=100.0);\nParam p_pr0_18(100.0, min=0.0, max=100.0);\nParam p_pr0_19(100.0, min=0.0, max=100.0);\nParam p_pr0_20(100.0, min=0.0, max=100.0);\nParam p_pr0_21(100.0, min=0.0, max=100.0);\nParam p_pr0_22(100.0, min=0.0, max=100.0);\nParam p_pr0_23(100.0, min=0.0, max=100.0);\nParam p_pr0_24(100.0, min=0.0, max=100.0);\nParam p_pr0_25(100.0, min=0.0, max=100.0);\nParam p_pr0_26(100.0, min=0.0, max=100.0);\nParam p_pr0_27(100.0, min=0.0, max=100.0);\nParam p_pr0_28(100.0, min=0.0, max=100.0);\nParam p_pr0_29(100.0, min=0.0, max=100.0);\nParam p_pr0_30(100.0, min=0.0, max=100.0);\nParam p_pr0_31(100.0, min=0.0, max=100.0);\nParam p_pr0_32(100.0, min=0.0, max=100.0);\nParam p_pr0_33(100.0, min=0.0, max=100.0);\nParam p_pr0_34(100.0, min=0.0, max=100.0);\nParam p_pr0_35(100.0, min=0.0, max=100.0);\nParam p_pr0_36(100.0, min=0.0, max=100.0);\nParam p_pr0_37(100.0, min=0.0, max=100.0);\nParam p_pr0_38(100.0, min=0.0, max=100.0);\nParam p_pr0_39(100.0, min=0.0, max=100.0);\nParam p_pr0_40(100.0, min=0.0, max=100.0);\nParam p_pr0_41(100.0, min=0.0, max=100.0);\nParam p_pr0_42(100.0, min=0.0, max=100.0);\nParam p_pr0_43(100.0, min=0.0, max=100.0);\nParam p_pr0_44(100.0, min=0.0, max=100.0);\nParam p_pr0_45(100.0, min=0.0, max=100.0);\nParam p_pr0_46(100.0, min=0.0, max=100.0);\nParam p_pr0_47(100.0, min=0.0, max=100.0);\nParam p_pr0_48(100.0, min=0.0, max=100.0);\nParam p_pr0_49(100.0, min=0.0, max=100.0);\nParam p_pr0_50(100.0, min=0.0, max=100.0);\nParam p_pr0_51(100.0, min=0.0, max=100.0);\nParam p_pr0_52(100.0, min=0.0, max=100.0);\nParam p_pr0_53(100.0, min=0.0, max=100.0);\nParam p_pr0_54(100.0, min=0.0, max=100.0);\nParam p_pr0_55(100.0, min=0.0, max=100.0);\nParam p_pr0_56(100.0, min=0.0, max=100.0);\nParam p_pr0_57(100.0, min=0.0, max=100.0);\nParam p_pr0_58(100.0, min=0.0, max=100.0);\nParam p_pr0_59(100.0, min=0.0, max=100.0);\nParam p_pr0_60(100.0, min=0.0, max=100.0);\nParam p_pr0_61(100.0, min=0.0, max=100.0);\nParam p_pr0_62(100.0, min=0.0, max=100.0);\nParam p_pr0_63(100.0, min=0.0, max=100.0);\nParam p_pr1_0(100.0, min=0.0, max=100.0);\nParam p_pr1_1(100.0, min=0.0, max=100.0);\nParam p_pr1_2(100.0, min=0.0, max=100.0);\nParam p_pr1_3(100.0, min=0.0, max=100.0);\nParam p_pr1_4(100.0, min=0.0, max=100.0);\nParam p_pr1_5(100.0, min=0.0, max=100.0);\nParam p_pr1_6(100.0, min=0.0, max=100.0);\nParam p_pr1_7(100.0, min=0.0, max=100.0);\nParam p_pr1_8(100.0, min=0.0, max=100.0);\nParam p_pr1_9(100.0, min=0.0, max=100.0);\nParam p_pr1_10(100.0, min=0.0, max=100.0);\nParam p_pr1_11(100.0, min=0.0, max=100.0);\nParam p_pr1_12(100.0, min=0.0, max=100.0);\nParam p_pr1_13(100.0, min=0.0, max=100.0);\nParam p_pr1_14(100.0, min=0.0, max=100.0);\nParam p_pr1_15(100.0, min=0.0, max=100.0);\nParam p_pr1_16(100.0, min=0.0, max=100.0);\nParam p_pr1_17(100.0, min=0.0, max=100.0);\nParam p_pr1_18(100.0, min=0.0, max=100.0);\nParam p_pr1_19(100.0, min=0.0, max=100.0);\nParam p_pr1_20(100.0, min=0.0, max=100.0);\nParam p_pr1_21(100.0, min=0.0, max=100.0);\nParam p_pr1_22(100.0, min=0.0, max=100.0);\nParam p_pr1_23(100.0, min=0.0, max=100.0);\nParam p_pr1_24(100.0, min=0.0, max=100.0);\nParam p_pr1_25(100.0, min=0.0, max=100.0);\nParam p_pr1_26(100.0, min=0.0, max=100.0);\nParam p_pr1_27(100.0, min=0.0, max=100.0);\nParam p_pr1_28(100.0, min=0.0, max=100.0);\nParam p_pr1_29(100.0, min=0.0, max=100.0);\nParam p_pr1_30(100.0, min=0.0, max=100.0);\nParam p_pr1_31(100.0, min=0.0, max=100.0);\nParam p_pr1_32(100.0, min=0.0, max=100.0);\nParam p_pr1_33(100.0, min=0.0, max=100.0);\nParam p_pr1_34(100.0, min=0.0, max=100.0);\nParam p_pr1_35(100.0, min=0.0, max=100.0);\nParam p_pr1_36(100.0, min=0.0, max=100.0);\nParam p_pr1_37(100.0, min=0.0, max=100.0);\nParam p_pr1_38(100.0, min=0.0, max=100.0);\nParam p_pr1_39(100.0, min=0.0, max=100.0);\nParam p_pr1_40(100.0, min=0.0, max=100.0);\nParam p_pr1_41(100.0, min=0.0, max=100.0);\nParam p_pr1_42(100.0, min=0.0, max=100.0);\nParam p_pr1_43(100.0, min=0.0, max=100.0);\nParam p_pr1_44(100.0, min=0.0, max=100.0);\nParam p_pr1_45(100.0, min=0.0, max=100.0);\nParam p_pr1_46(100.0, min=0.0, max=100.0);\nParam p_pr1_47(100.0, min=0.0, max=100.0);\nParam p_pr1_48(100.0, min=0.0, max=100.0);\nParam p_pr1_49(100.0, min=0.0, max=100.0);\nParam p_pr1_50(100.0, min=0.0, max=100.0);\nParam p_pr1_51(100.0, min=0.0, max=100.0);\nParam p_pr1_52(100.0, min=0.0, max=100.0);\nParam p_pr1_53(100.0, min=0.0, max=100.0);\nParam p_pr1_54(100.0, min=0.0, max=100.0);\nParam p_pr1_55(100.0, min=0.0, max=100.0);\nParam p_pr1_56(100.0, min=0.0, max=100.0);\nParam p_pr1_57(100.0, min=0.0, max=100.0);\nParam p_pr1_58(100.0, min=0.0, max=100.0);\nParam p_pr1_59(100.0, min=0.0, max=100.0);\nParam p_pr1_60(100.0, min=0.0, max=100.0);\nParam p_pr1_61(100.0, min=0.0, max=100.0);\nParam p_pr1_62(100.0, min=0.0, max=100.0);\nParam p_pr1_63(100.0, min=0.0, max=100.0);\nParam p_pr2_0(100.0, min=0.0, max=100.0);\nParam p_pr2_1(100.0, min=0.0, max=100.0);\nParam p_pr2_2(100.0, min=0.0, max=100.0);\nParam p_pr2_3(100.0, min=0.0, max=100.0);\nParam p_pr2_4(100.0, min=0.0, max=100.0);\nParam p_pr2_5(100.0, min=0.0, max=100.0);\nParam p_pr2_6(100.0, min=0.0, max=100.0);\nParam p_pr2_7(100.0, min=0.0, max=100.0);\nParam p_pr2_8(100.0, min=0.0, max=100.0);\nParam p_pr2_9(100.0, min=0.0, max=100.0);\nParam p_pr2_10(100.0, min=0.0, max=100.0);\nParam p_pr2_11(100.0, min=0.0, max=100.0);\nParam p_pr2_12(100.0, min=0.0, max=100.0);\nParam p_pr2_13(100.0, min=0.0, max=100.0);\nParam p_pr2_14(100.0, min=0.0, max=100.0);\nParam p_pr2_15(100.0, min=0.0, max=100.0);\nParam p_pr2_16(100.0, min=0.0, max=100.0);\nParam p_pr2_17(100.0, min=0.0, max=100.0);\nParam p_pr2_18(100.0, min=0.0, max=100.0);\nParam p_pr2_19(100.0, min=0.0, max=100.0);\nParam p_pr2_20(100.0, min=0.0, max=100.0);\nParam p_pr2_21(100.0, min=0.0, max=100.0);\nParam p_pr2_22(100.0, min=0.0, max=100.0);\nParam p_pr2_23(100.0, min=0.0, max=100.0);\nParam p_pr2_24(100.0, min=0.0, max=100.0);\nParam p_pr2_25(100.0, min=0.0, max=100.0);\nParam p_pr2_26(100.0, min=0.0, max=100.0);\nParam p_pr2_27(100.0, min=0.0, max=100.0);\nParam p_pr2_28(100.0, min=0.0, max=100.0);\nParam p_pr2_29(100.0, min=0.0, max=100.0);\nParam p_pr2_30(100.0, min=0.0, max=100.0);\nParam p_pr2_31(100.0, min=0.0, max=100.0);\nParam p_pr2_32(100.0, min=0.0, max=100.0);\nParam p_pr2_33(100.0, min=0.0, max=100.0);\nParam p_pr2_34(100.0, min=0.0, max=100.0);\nParam p_pr2_35(100.0, min=0.0, max=100.0);\nParam p_pr2_36(100.0, min=0.0, max=100.0);\nParam p_pr2_37(100.0, min=0.0, max=100.0);\nParam p_pr2_38(100.0, min=0.0, max=100.0);\nParam p_pr2_39(100.0, min=0.0, max=100.0);\nParam p_pr2_40(100.0, min=0.0, max=100.0);\nParam p_pr2_41(100.0, min=0.0, max=100.0);\nParam p_pr2_42(100.0, min=0.0, max=100.0);\nParam p_pr2_43(100.0, min=0.0, max=100.0);\nParam p_pr2_44(100.0, min=0.0, max=100.0);\nParam p_pr2_45(100.0, min=0.0, max=100.0);\nParam p_pr2_46(100.0, min=0.0, max=100.0);\nParam p_pr2_47(100.0, min=0.0, max=100.0);\nParam p_pr2_48(100.0, min=0.0, max=100.0);\nParam p_pr2_49(100.0, min=0.0, max=100.0);\nParam p_pr2_50(100.0, min=0.0, max=100.0);\nParam p_pr2_51(100.0, min=0.0, max=100.0);\nParam p_pr2_52(100.0, min=0.0, max=100.0);\nParam p_pr2_53(100.0, min=0.0, max=100.0);\nParam p_pr2_54(100.0, min=0.0, max=100.0);\nParam p_pr2_55(100.0, min=0.0, max=100.0);\nParam p_pr2_56(100.0, min=0.0, max=100.0);\nParam p_pr2_57(100.0, min=0.0, max=100.0);\nParam p_pr2_58(100.0, min=0.0, max=100.0);\nParam p_pr2_59(100.0, min=0.0, max=100.0);\nParam p_pr2_60(100.0, min=0.0, max=100.0);\nParam p_pr2_61(100.0, min=0.0, max=100.0);\nParam p_pr2_62(100.0, min=0.0, max=100.0);\nParam p_pr2_63(100.0, min=0.0, max=100.0);\nParam p_pr4_0(100.0, min=0.0, max=100.0);\nParam p_pr4_1(100.0, min=0.0, max=100.0);\nParam p_pr4_2(100.0, min=0.0, max=100.0);\nParam p_pr4_3(100.0, min=0.0, max=100.0);\nParam p_pr4_4(100.0, min=0.0, max=100.0);\nParam p_pr4_5(100.0, min=0.0, max=100.0);\nParam p_pr4_6(100.0, min=0.0, max=100.0);\nParam p_pr4_7(100.0, min=0.0, max=100.0);\nParam p_pr4_8(100.0, min=0.0, max=100.0);\nParam p_pr4_9(100.0, min=0.0, max=100.0);\nParam p_pr4_10(100.0, min=0.0, max=100.0);\nParam p_pr4_11(100.0, min=0.0, max=100.0);\nParam p_pr4_12(100.0, min=0.0, max=100.0);\nParam p_pr4_13(100.0, min=0.0, max=100.0);\nParam p_pr4_14(100.0, min=0.0, max=100.0);\nParam p_pr4_15(100.0, min=0.0, max=100.0);\nParam p_pr4_16(100.0, min=0.0, max=100.0);\nParam p_pr4_17(100.0, min=0.0, max=100.0);\nParam p_pr4_18(100.0, min=0.0, max=100.0);\nParam p_pr4_19(100.0, min=0.0, max=100.0);\nParam p_pr4_20(100.0, min=0.0, max=100.0);\nParam p_pr4_21(100.0, min=0.0, max=100.0);\nParam p_pr4_22(100.0, min=0.0, max=100.0);\nParam p_pr4_23(100.0, min=0.0, max=100.0);\nParam p_pr4_24(100.0, min=0.0, max=100.0);\nParam p_pr4_25(100.0, min=0.0, max=100.0);\nParam p_pr4_26(100.0, min=0.0, max=100.0);\nParam p_pr4_27(100.0, min=0.0, max=100.0);\nParam p_pr4_28(100.0, min=0.0, max=100.0);\nParam p_pr4_29(100.0, min=0.0, max=100.0);\nParam p_pr4_30(100.0, min=0.0, max=100.0);\nParam p_pr4_31(100.0, min=0.0, max=100.0);\nParam p_pr4_32(100.0, min=0.0, max=100.0);\nParam p_pr4_33(100.0, min=0.0, max=100.0);\nParam p_pr4_34(100.0, min=0.0, max=100.0);\nParam p_pr4_35(100.0, min=0.0, max=100.0);\nParam p_pr4_36(100.0, min=0.0, max=100.0);\nParam p_pr4_37(100.0, min=0.0, max=100.0);\nParam p_pr4_38(100.0, min=0.0, max=100.0);\nParam p_pr4_39(100.0, min=0.0, max=100.0);\nParam p_pr4_40(100.0, min=0.0, max=100.0);\nParam p_pr4_41(100.0, min=0.0, max=100.0);\nParam p_pr4_42(100.0, min=0.0, max=100.0);\nParam p_pr4_43(100.0, min=0.0, max=100.0);\nParam p_pr4_44(100.0, min=0.0, max=100.0);\nParam p_pr4_45(100.0, min=0.0, max=100.0);\nParam p_pr4_46(100.0, min=0.0, max=100.0);\nParam p_pr4_47(100.0, min=0.0, max=100.0);\nParam p_pr4_48(100.0, min=0.0, max=100.0);\nParam p_pr4_49(100.0, min=0.0, max=100.0);\nParam p_pr4_50(100.0, min=0.0, max=100.0);\nParam p_pr4_51(100.0, min=0.0, max=100.0);\nParam p_pr4_52(100.0, min=0.0, max=100.0);\nParam p_pr4_53(100.0, min=0.0, max=100.0);\nParam p_pr4_54(100.0, min=0.0, max=100.0);\nParam p_pr4_55(100.0, min=0.0, max=100.0);\nParam p_pr4_56(100.0, min=0.0, max=100.0);\nParam p_pr4_57(100.0, min=0.0, max=100.0);\nParam p_pr4_58(100.0, min=0.0, max=100.0);\nParam p_pr4_59(100.0, min=0.0, max=100.0);\nParam p_pr4_60(100.0, min=0.0, max=100.0);\nParam p_pr4_61(100.0, min=0.0, max=100.0);\nParam p_pr4_62(100.0, min=0.0, max=100.0);\nParam p_pr4_63(100.0, min=0.0, max=100.0);\nParam p_pr5_0(100.0, min=0.0, max=100.0);\nParam p_pr5_1(100.0, min=0.0, max=100.0);\nParam p_pr5_2(100.0, min=0.0, max=100.0);\nParam p_pr5_3(100.0, min=0.0, max=100.0);\nParam p_pr5_4(100.0, min=0.0, max=100.0);\nParam p_pr5_5(100.0, min=0.0, max=100.0);\nParam p_pr5_6(100.0, min=0.0, max=100.0);\nParam p_pr5_7(100.0, min=0.0, max=100.0);\nParam p_pr5_8(100.0, min=0.0, max=100.0);\nParam p_pr5_9(100.0, min=0.0, max=100.0);\nParam p_pr5_10(100.0, min=0.0, max=100.0);\nParam p_pr5_11(100.0, min=0.0, max=100.0);\nParam p_pr5_12(100.0, min=0.0, max=100.0);\nParam p_pr5_13(100.0, min=0.0, max=100.0);\nParam p_pr5_14(100.0, min=0.0, max=100.0);\nParam p_pr5_15(100.0, min=0.0, max=100.0);\nParam p_pr5_16(100.0, min=0.0, max=100.0);\nParam p_pr5_17(100.0, min=0.0, max=100.0);\nParam p_pr5_18(100.0, min=0.0, max=100.0);\nParam p_pr5_19(100.0, min=0.0, max=100.0);\nParam p_pr5_20(100.0, min=0.0, max=100.0);\nParam p_pr5_21(100.0, min=0.0, max=100.0);\nParam p_pr5_22(100.0, min=0.0, max=100.0);\nParam p_pr5_23(100.0, min=0.0, max=100.0);\nParam p_pr5_24(100.0, min=0.0, max=100.0);\nParam p_pr5_25(100.0, min=0.0, max=100.0);\nParam p_pr5_26(100.0, min=0.0, max=100.0);\nParam p_pr5_27(100.0, min=0.0, max=100.0);\nParam p_pr5_28(100.0, min=0.0, max=100.0);\nParam p_pr5_29(100.0, min=0.0, max=100.0);\nParam p_pr5_30(100.0, min=0.0, max=100.0);\nParam p_pr5_31(100.0, min=0.0, max=100.0);\nParam p_pr5_32(100.0, min=0.0, max=100.0);\nParam p_pr5_33(100.0, min=0.0, max=100.0);\nParam p_pr5_34(100.0, min=0.0, max=100.0);\nParam p_pr5_35(100.0, min=0.0, max=100.0);\nParam p_pr5_36(100.0, min=0.0, max=100.0);\nParam p_pr5_37(100.0, min=0.0, max=100.0);\nParam p_pr5_38(100.0, min=0.0, max=100.0);\nParam p_pr5_39(100.0, min=0.0, max=100.0);\nParam p_pr5_40(100.0, min=0.0, max=100.0);\nParam p_pr5_41(100.0, min=0.0, max=100.0);\nParam p_pr5_42(100.0, min=0.0, max=100.0);\nParam p_pr5_43(100.0, min=0.0, max=100.0);\nParam p_pr5_44(100.0, min=0.0, max=100.0);\nParam p_pr5_45(100.0, min=0.0, max=100.0);\nParam p_pr5_46(100.0, min=0.0, max=100.0);\nParam p_pr5_47(100.0, min=0.0, max=100.0);\nParam p_pr5_48(100.0, min=0.0, max=100.0);\nParam p_pr5_49(100.0, min=0.0, max=100.0);\nParam p_pr5_50(100.0, min=0.0, max=100.0);\nParam p_pr5_51(100.0, min=0.0, max=100.0);\nParam p_pr5_52(100.0, min=0.0, max=100.0);\nParam p_pr5_53(100.0, min=0.0, max=100.0);\nParam p_pr5_54(100.0, min=0.0, max=100.0);\nParam p_pr5_55(100.0, min=0.0, max=100.0);\nParam p_pr5_56(100.0, min=0.0, max=100.0);\nParam p_pr5_57(100.0, min=0.0, max=100.0);\nParam p_pr5_58(100.0, min=0.0, max=100.0);\nParam p_pr5_59(100.0, min=0.0, max=100.0);\nParam p_pr5_60(100.0, min=0.0, max=100.0);\nParam p_pr5_61(100.0, min=0.0, max=100.0);\nParam p_pr5_62(100.0, min=0.0, max=100.0);\nParam p_pr5_63(100.0, min=0.0, max=100.0);\nParam p_voicing(0.0, min=0.0, max=8.0);\nParam p_prate(0.0, min=0.0, max=1.0);\nParam p_m0(0.0, min=0.0, max=1.0);\nParam p_m1(0.0, min=0.0, max=1.0);\nParam p_m2(0.0, min=0.0, max=1.0);\nParam p_m3(0.0, min=0.0, max=1.0);\nParam p_m4(0.0, min=0.0, max=1.0);\nParam p_m5(0.0, min=0.0, max=1.0);\nParam p_m6(0.0, min=0.0, max=1.0);\nParam p_hcol(0.0, min=0.0, max=2.0);\nParam p_hmot(0.0, min=0.0, max=3.0);\nParam p_hbr(4.0, min=2.0, max=4.0);\nParam p_hum(0.0, min=0.0, max=100.0);\nParam p_throw(0.0, min=0.0, max=1.0);\nParam p_subdec(2000.0, min=20.0, max=2000.0);\nParam p_scale(0.0, min=0.0, max=2.0);\nParam p_sbeat(-1.0);\nParam p_spb(22050.0);\nParam p_play(0.0, min=0.0, max=1.0);\nParam p_ktune(46.0, min=30.0, max=80.0);\nParam p_ksweep(110.0, min=60.0, max=300.0);\nParam p_kdec(170.0, min=60.0, max=600.0);\nParam p_knock(-18.0, min=-48.0, max=-6.0);\nParam p_subnote(38.0, min=24.0, max=43.0);\nParam p_drive(1.8, min=1.0, max=4.0);\nParam p_duck(70.0, min=0.0, max=100.0);\nParam p_dtime(120.0, min=20.0, max=400.0);\nParam p_root(2.0, min=0.0, max=11.0);\nParam p_detune(7.0, min=0.0, max=30.0);\nParam p_sdec(220.0, min=50.0, max=1000.0);\nParam p_cutoff(700.0, min=100.0, max=8000.0);\nParam p_res(0.25, min=0.0, max=0.6);\nParam p_lrate(3.0, min=0.0, max=5.0);\nParam p_ldepth(1.2, min=0.0, max=3.0);\nParam p_lshape(0.0, min=0.0, max=3.0);\nParam p_etime(6.0, min=0.0, max=10.0);\nParam p_fb(62.0, min=0.0, max=90.0);\nParam p_elc(250.0, min=20.0, max=1000.0);\nParam p_ehc(2000.0, min=500.0, max=8000.0);\nParam p_rdec(4.5, min=0.5, max=12.0);\nParam p_rlp(3000.0, min=800.0, max=12000.0);\nParam p_pred(30.0, min=0.0, max=120.0);\nParam p_rlc(180.0, min=20.0, max=600.0);\nParam p_odec(110.0, min=20.0, max=400.0);\nParam p_cdec(12.0, min=4.0, max=60.0);\nParam p_olvl(0.85, min=0.0, max=1.0);\nParam p_clvl(0.28, min=0.0, max=1.0);\nParam p_swing(58.0, min=50.0, max=75.0);\nParam p_hduck(60.0, min=0.0, max=100.0);\nParam p_hdtime(80.0, min=20.0, max=300.0);\nParam p_hiss(-46.0, min=-70.0, max=-30.0);\nParam p_lk(-3.0, min=-70.0, max=6.0);\nParam p_ls(-14.0, min=-70.0, max=6.0);\nParam p_lc(2.0, min=-70.0, max=6.0);\nParam p_le(-1.0, min=-70.0, max=6.0);\nParam p_lr(-4.0, min=-70.0, max=6.0);\nParam p_lh(-20.0, min=-70.0, max=6.0);\nParam p_master(-1.0, min=-36.0, max=6.0);\nParam p_ceil(-1.0, min=-24.0, max=0.0);\nParam p_limit(1.0, min=0.0, max=1.0);\nParam p_kchirp(700.0, min=0.0, max=2000.0);\nParam p_kstime(22.0, min=5.0, max=80.0);\nParam p_kbody(22.0, min=0.0, max=100.0);\nParam p_kclick(100.0, min=0.0, max=200.0);\nParam p_katt(0.4, min=0.1, max=20.0);\nParam p_khold(10.0, min=0.0, max=60.0);\nParam p_kntone(230.0, min=80.0, max=1000.0);\nParam p_kroom(0.0, min=0.0, max=50.0);\nParam p_sfine(0.0, min=-50.0, max=50.0);\nParam p_sshape(0.0, min=0.0, max=100.0);\nParam p_sharm(12.0, min=0.0, max=100.0);\nParam p_sdrv(100.0, min=0.0, max=100.0);\nParam p_satt(4.0, min=1.0, max=100.0);\nParam p_srel(4.0, min=1.0, max=200.0);\nParam p_stone(2000.0, min=40.0, max=2000.0);\nParam p_sduck(100.0, min=0.0, max=100.0);\nParam p_choct(0.0, min=-2.0, max=2.0);\nParam p_cvoices(2.0, min=0.0, max=2.0);\nParam p_fdec(55.0, min=10.0, max=150.0);\nParam p_cdrive(1.4, min=0.5, max=5.0);\nParam p_catt(2.0, min=0.5, max=200.0);\nParam p_famt(2.2, min=0.0, max=5.0);\nParam p_cslope(1.0, min=0.0, max=1.0);\nParam p_cwidth(100.0, min=0.0, max=150.0);\nParam p_hpitch(1.0, min=0.5, max=2.0);\nParam p_hmetal(10.0, min=0.0, max=100.0);\nParam p_hsiz(9800.0, min=5000.0, max=16000.0);\nParam p_hdrv(1.0, min=1.0, max=4.0);\nParam p_hatt(0.0, min=0.0, max=20.0);\nParam p_hchoke(0.0, min=0.0, max=100.0);\nParam p_htone(7200.0, min=3000.0, max=12000.0);\nParam p_hroom(100.0, min=0.0, max=200.0);\nParam p_ewrate(0.31, min=0.05, max=5.0);\nParam p_ewow(20.0, min=0.0, max=100.0);\nParam p_epp(100.0, min=0.0, max=100.0);\nParam p_edrv(1.0, min=0.5, max=4.0);\nParam p_rdiff(100.0, min=0.0, max=100.0);\nParam p_rsize(1.3, min=0.5, max=2.0);\nParam p_rmod(25.0, min=0.0, max=100.0);\nParam p_ehat(100.0, min=0.0, max=200.0);\nParam p_stems(0.0, min=0.0, max=1.0);\nParam p_gthr(-16.0, min=-40.0, max=0.0);\nParam p_gratio(2.0, min=1.0, max=10.0);\nParam p_gatt(10.0, min=0.1, max=100.0);\nParam p_grel(200.0, min=10.0, max=1500.0);\nParam p_gmake(0.0, min=0.0, max=18.0);\nParam p_tilt(0.0, min=-6.0, max=6.0);\nParam p_sat(0.0, min=0.0, max=100.0);\nParam p_width(100.0, min=0.0, max=200.0);\nHistory c_lsb(-1);\nHistory c_l2prev(0);\nHistory c_lconf(0);\nHistory c_pcnt(0);\nHistory c_spbest(0);\nHistory c_beat(0);\nHistory c_prevph(0);\nHistory c_lfoprev(0);\nHistory c_sh(0);\nHistory c_lidx(0);\nHistory kk_ph(0);\nHistory kk_lp(0);\nHistory su_ph(0);\nHistory su_g(0);\nHistory ch_lv(0);\nHistory ch_f0(0);\nHistory ch_f1(0);\nHistory ch_f2(0);\nHistory ch_f3(0);\nHistory ch_f4(0);\nHistory ch_g4(0);\nHistory oh_on(0);\nHistory dk_g(0);\nHistory hd_g(0);\nHistory pu_g(0);\nHistory cr_a(0);\nHistory cr_s(0);\nHistory ec_wow(0);\nHistory fc_sm(0);\nHistory su_semi(0);\nHistory su_sm(0);\nHistory lu_bsum(0);\nHistory lu_bcnt(0);\nHistory lu_idx(0);\nHistory lu_val(0);\nHistory pk_hold(0);\nHistory pk_cnt(0);\nHistory gl_gr(0);\nHistory su_tg(0);\nHistory rm_mph(0);\nHistory kk_v(1);\nHistory su_v(1);\nHistory su_vs(1);\nHistory c_prevstep(-1);\nHistory oh_pend(-1);\nHistory oh_v(1);\nHistory cl_v(1);\nHistory oh_vn(1);\nHistory cl_vn(1);\nHistory su_t(0);\nHistory su_e(1);\nHistory th_g(0);\nHistory kk_t(1000000000.0);\nHistory ch_t(1000000000.0);\nHistory oh_t(1000000000.0);\nHistory cl_t(1000000000.0);\nHistory cl_pend(-1);\nHistory oh_ck(1);\nHistory ch_g3(1);\nHistory ch_g1(1);\nHistory ch_g2(1);\nHistory oh_cks(1);\nHistory su_lp(0);\nHistory ec_t(12000);\nHistory li_env(1);\nHistory co0a(0);\nHistory co0b(0.37);\nHistory co0c(0.71);\nHistory co1a(0);\nHistory co1b(0.48);\nHistory co1c(0.58);\nHistory co2a(0);\nHistory co2b(0.59);\nHistory co2c(0.44999999999999996);\nHistory co3a(0);\nHistory co3b(0.7);\nHistory co3c(0.31999999999999995);\nHistory co4a(0);\nHistory co4b(0.81);\nHistory co4c(0.18999999999999995);\nHistory hm_ph0(0.0);\nHistory hm_ph1(0.13);\nHistory hm_ph2(0.26);\nHistory hm_ph3(0.39);\nHistory hm_ph4(0.52);\nHistory hm_ph5(0.65);\nHistory xb_e0(0);\nHistory xb_e1(0);\nHistory xb_e2(0);\nHistory xb_e3(0);\nHistory ec_hl(0);\nHistory ec_hr(0);\nHistory ec_ll(0);\nHistory ec_lr(0);\nHistory rm_lc(0);\nHistory rm_z0(0);\nHistory rm_z1(0);\nHistory rm_z2(0);\nHistory rm_z3(0);\nHistory rm_z4(0);\nHistory rm_z5(0);\nHistory rm_z6(0);\nHistory rm_z7(0);\nDelay ec_dl(400000);\nDelay ec_dr(400000);\nDelay rm_pre(30000);\nDelay rm_d0(20000);\nDelay rm_d1(20000);\nDelay rm_d2(20000);\nDelay rm_d3(20000);\nDelay rm_d4(20000);\nDelay rm_d5(20000);\nDelay rm_d6(20000);\nDelay rm_d7(20000);\nDelay li_dl(600);\nDelay li_dr(600);\nData li_buf(600, 1);\nData lu_ring(30, 1);\nHistory hi_tl(0);\nHistory hi_tr(0);\nHistory kb_a(0);\nHistory kb_b(0);\nHistory fl_a(0);\nHistory fl_b(0);\nHistory fr_a(0);\nHistory fr_b(0);\nHistory gl_a(0);\nHistory gl_b(0);\nHistory gr_a(0);\nHistory gr_b(0);\nHistory hh_a(0);\nHistory hh_b(0);\nHistory hz_a(0);\nHistory hz_b(0);\nHistory hl_a(0);\nHistory hl_b(0);\nHistory hr_a(0);\nHistory hr_b(0);\nDelay ap_d0(2048);\nDelay ap_d1(2048);\nDelay ap_d2(2048);\nDelay ap_d3(2048);\nHistory bhl_a(0);\nHistory bhl_b(0);\nHistory bhr_a(0);\nHistory bhr_b(0);\nHistory bll_a(0);\nHistory bll_b(0);\nHistory blr_a(0);\nHistory blr_b(0);\nHistory xa_a(0);\nHistory xa_b(0);\nHistory xb_a(0);\nHistory xb_b(0);\nHistory xc_a(0);\nHistory xc_b(0);\nHistory xd_a(0);\nHistory xd_b(0);\nHistory xe_a(0);\nHistory xe_b(0);\nHistory xf_a(0);\nHistory xf_b(0);\nHistory xh_a(0);\nHistory xh_b(0);\nHistory xi_a(0);\nHistory xi_b(0);\nHistory xj_a(0);\nHistory xj_b(0);\nHistory kwl1_x1(0);\nHistory kwl1_x2(0);\nHistory kwl1_y1(0);\nHistory kwl1_y2(0);\nHistory kwr1_x1(0);\nHistory kwr1_x2(0);\nHistory kwr1_y1(0);\nHistory kwr1_y2(0);\nHistory kwl2_x1(0);\nHistory kwl2_x2(0);\nHistory kwl2_y1(0);\nHistory kwl2_y2(0);\nHistory kwr2_x1(0);\nHistory kwr2_x2(0);\nHistory kwr2_y1(0);\nHistory kwr2_y2(0);\n\nsr = samplerate;\nph = in1;\ndph = ph - c_prevph;\ndph = (dph < -0.5) ? dph + 1 : dph;\ndinv = 1 / max(dph, 0.000001);\ndok = (dph > 0.000001 && dph < 0.005) ? 1 : 0;\ndfirst = (c_spbest < 1) ? 1 : 0;\nc_spbest = c_spbest + dok * (dfirst * (dinv - c_spbest) + (1 - dfirst) * (dinv - c_spbest) * 0.002);\n// samples per beat: measured from the beat phasor (plugsync~ tempo can be missing in Live), else plugsync~\nspbfb = max(2000, p_spb);\nspbok = (c_spbest > 2000) ? 1 : 0;\nspb = spbok * c_spbest + (1 - spbok) * spbfb;\n// ---------------------------------------------------------------- clock\nif (ph - c_prevph < -0.5) {\n\tc_beat = c_beat + 1;\n}\nc_beat = (ph - c_prevph > 0.5 && c_prevph > 0.000001) ? c_beat - 1 : c_beat;   // clock wobbled back over the beat edge\nc_prevph = ph;\n// absolute song position: in2 = phasor~ over 64 bars (locked to Live's transport). Live's plugsync~\n// beat count can be missing, then c_beat only counted beats since loading and the pattern sat at the\n// wrong place in the bar. When in2 agrees with the beat phasor, it decides which beat we are on.\nlb = in2 * 256;\nldf = lb - floor(lb) - ph;\nldf = ldf - floor(ldf + 0.5);\nlagree = (abs(ldf) < 0.02 && in2 != c_l2prev) ? 1 : 0;      // moving and in step with the beat phasor\nc_l2prev = in2;\nc_lconf = lagree * min(c_lconf + 1, 100000);                 // only trusted after 256 samples in a row\nlbok = (p_play > 0.5 && c_lconf > 256) ? 1 : 0;\nlbeat = floor(lb - ph + 0.5);\nlbeat = lbeat - 256 * floor((lbeat + 0.5) / 256);\nc_beat = lbok * lbeat + (1 - lbok) * c_beat;\n// without that phasor: Live's song time (p_sbeat, current_song_time read by the grid script) says which beat\n// it is. Only used when it is more than half a beat off, so a late value never moves the count back and forth.\nsbnew = (p_sbeat != c_lsb && p_sbeat >= 0) ? 1 : 0;\nsbcb = floor(p_sbeat - ph + 0.5);\nsboff = abs(p_sbeat - (c_beat + ph));\nsbfix = (sbnew > 0.5 && lbok < 0.5 && sboff > 0.5) ? 1 : 0;\nc_beat = sbfix * sbcb + (1 - sbfix) * c_beat;\nc_lsb = p_sbeat;\nbeats = c_beat + ph;\npos16 = beats * 4;\ns16 = floor(pos16 + 0.0005);\nplaying = p_play > 0.5;\n// a step fires only when the playhead moves FORWARD to a new 16th, or jumps back a long way (loop / relocate).\n// A tiny backward wobble of the clock across a step edge must not replay the same step (= double note).\nstfwd = (s16 > c_prevstep) ? 1 : 0;\nstjump = (s16 < c_prevstep - 1.5) ? 1 : 0;\nc_pcnt = (p_play > 0.5) ? min(c_pcnt + 1, 1000000) : 0;\nlwait = (lbok < 0.5 && c_pcnt < 600) ? 1 : 0;   // after Play: wait at most 600 samples for the song position, then play anyway\nstepev = (playing && lwait < 0.5 && (stfwd > 0.5 || stjump > 0.5)) ? 1 : 0;\nc_prevstep = (playing) ? ((stepev > 0.5) ? s16 : c_prevstep) : -1;\nsamp16 = spb * 0.25;\n\n// ---------------------------------------------------------------- sequencer\npk_pos = lanepos(s16, p_len0, p_dir0);\nps_pos = lanepos(s16, p_len1, p_dir1);\npc_pos = lanepos(s16, p_len2, p_dir2);\npp_n = (p_prate < 0.5) ? floor((s16 + 0.5) / 16) : s16;\npp_pos = lanepos(pp_n, p_len3, p_dir3);\npo_pos = lanepos(s16, p_len4, p_dir4);\nph_pos = lanepos(s16, p_len5, p_dir5);\npk_pos_q = floor(pk_pos / 16);\nps_pos_q = floor(ps_pos / 16);\npo_pos_q = floor(po_pos / 16);\nph_pos_q = floor(ph_pos / 16);\nch_lvnow = ((pc_pos < 31.5) ? ((pc_pos < 15.5) ? ((pc_pos < 7.5) ? ((pc_pos < 3.5) ? ((pc_pos < 1.5) ? ((pc_pos < 0.5) ? p_cl0 : p_cl1) : ((pc_pos < 2.5) ? p_cl2 : p_cl3)) : ((pc_pos < 5.5) ? ((pc_pos < 4.5) ? p_cl4 : p_cl5) : ((pc_pos < 6.5) ? p_cl6 : p_cl7))) : ((pc_pos < 11.5) ? ((pc_pos < 9.5) ? ((pc_pos < 8.5) ? p_cl8 : p_cl9) : ((pc_pos < 10.5) ? p_cl10 : p_cl11)) : ((pc_pos < 13.5) ? ((pc_pos < 12.5) ? p_cl12 : p_cl13) : ((pc_pos < 14.5) ? p_cl14 : p_cl15)))) : ((pc_pos < 23.5) ? ((pc_pos < 19.5) ? ((pc_pos < 17.5) ? ((pc_pos < 16.5) ? p_cl16 : p_cl17) : ((pc_pos < 18.5) ? p_cl18 : p_cl19)) : ((pc_pos < 21.5) ? ((pc_pos < 20.5) ? p_cl20 : p_cl21) : ((pc_pos < 22.5) ? p_cl22 : p_cl23))) : ((pc_pos < 27.5) ? ((pc_pos < 25.5) ? ((pc_pos < 24.5) ? p_cl24 : p_cl25) : ((pc_pos < 26.5) ? p_cl26 : p_cl27)) : ((pc_pos < 29.5) ? ((pc_pos < 28.5) ? p_cl28 : p_cl29) : ((pc_pos < 30.5) ? p_cl30 : p_cl31))))) : ((pc_pos < 47.5) ? ((pc_pos < 39.5) ? ((pc_pos < 35.5) ? ((pc_pos < 33.5) ? ((pc_pos < 32.5) ? p_cl32 : p_cl33) : ((pc_pos < 34.5) ? p_cl34 : p_cl35)) : ((pc_pos < 37.5) ? ((pc_pos < 36.5) ? p_cl36 : p_cl37) : ((pc_pos < 38.5) ? p_cl38 : p_cl39))) : ((pc_pos < 43.5) ? ((pc_pos < 41.5) ? ((pc_pos < 40.5) ? p_cl40 : p_cl41) : ((pc_pos < 42.5) ? p_cl42 : p_cl43)) : ((pc_pos < 45.5) ? ((pc_pos < 44.5) ? p_cl44 : p_cl45) : ((pc_pos < 46.5) ? p_cl46 : p_cl47)))) : ((pc_pos < 55.5) ? ((pc_pos < 51.5) ? ((pc_pos < 49.5) ? ((pc_pos < 48.5) ? p_cl48 : p_cl49) : ((pc_pos < 50.5) ? p_cl50 : p_cl51)) : ((pc_pos < 53.5) ? ((pc_pos < 52.5) ? p_cl52 : p_cl53) : ((pc_pos < 54.5) ? p_cl54 : p_cl55))) : ((pc_pos < 59.5) ? ((pc_pos < 57.5) ? ((pc_pos < 56.5) ? p_cl56 : p_cl57) : ((pc_pos < 58.5) ? p_cl58 : p_cl59)) : ((pc_pos < 61.5) ? ((pc_pos < 60.5) ? p_cl60 : p_cl61) : ((pc_pos < 62.5) ? p_cl62 : p_cl63))))));\npt_now = ((pp_pos < 31.5) ? ((pp_pos < 15.5) ? ((pp_pos < 7.5) ? ((pp_pos < 3.5) ? ((pp_pos < 1.5) ? ((pp_pos < 0.5) ? p_pt0 : p_pt1) : ((pp_pos < 2.5) ? p_pt2 : p_pt3)) : ((pp_pos < 5.5) ? ((pp_pos < 4.5) ? p_pt4 : p_pt5) : ((pp_pos < 6.5) ? p_pt6 : p_pt7))) : ((pp_pos < 11.5) ? ((pp_pos < 9.5) ? ((pp_pos < 8.5) ? p_pt8 : p_pt9) : ((pp_pos < 10.5) ? p_pt10 : p_pt11)) : ((pp_pos < 13.5) ? ((pp_pos < 12.5) ? p_pt12 : p_pt13) : ((pp_pos < 14.5) ? p_pt14 : p_pt15)))) : ((pp_pos < 23.5) ? ((pp_pos < 19.5) ? ((pp_pos < 17.5) ? ((pp_pos < 16.5) ? p_pt16 : p_pt17) : ((pp_pos < 18.5) ? p_pt18 : p_pt19)) : ((pp_pos < 21.5) ? ((pp_pos < 20.5) ? p_pt20 : p_pt21) : ((pp_pos < 22.5) ? p_pt22 : p_pt23))) : ((pp_pos < 27.5) ? ((pp_pos < 25.5) ? ((pp_pos < 24.5) ? p_pt24 : p_pt25) : ((pp_pos < 26.5) ? p_pt26 : p_pt27)) : ((pp_pos < 29.5) ? ((pp_pos < 28.5) ? p_pt28 : p_pt29) : ((pp_pos < 30.5) ? p_pt30 : p_pt31))))) : ((pp_pos < 47.5) ? ((pp_pos < 39.5) ? ((pp_pos < 35.5) ? ((pp_pos < 33.5) ? ((pp_pos < 32.5) ? p_pt32 : p_pt33) : ((pp_pos < 34.5) ? p_pt34 : p_pt35)) : ((pp_pos < 37.5) ? ((pp_pos < 36.5) ? p_pt36 : p_pt37) : ((pp_pos < 38.5) ? p_pt38 : p_pt39))) : ((pp_pos < 43.5) ? ((pp_pos < 41.5) ? ((pp_pos < 40.5) ? p_pt40 : p_pt41) : ((pp_pos < 42.5) ? p_pt42 : p_pt43)) : ((pp_pos < 45.5) ? ((pp_pos < 44.5) ? p_pt44 : p_pt45) : ((pp_pos < 46.5) ? p_pt46 : p_pt47)))) : ((pp_pos < 55.5) ? ((pp_pos < 51.5) ? ((pp_pos < 49.5) ? ((pp_pos < 48.5) ? p_pt48 : p_pt49) : ((pp_pos < 50.5) ? p_pt50 : p_pt51)) : ((pp_pos < 53.5) ? ((pp_pos < 52.5) ? p_pt52 : p_pt53) : ((pp_pos < 54.5) ? p_pt54 : p_pt55))) : ((pp_pos < 59.5) ? ((pp_pos < 57.5) ? ((pp_pos < 56.5) ? p_pt56 : p_pt57) : ((pp_pos < 58.5) ? p_pt58 : p_pt59)) : ((pp_pos < 61.5) ? ((pp_pos < 60.5) ? p_pt60 : p_pt61) : ((pp_pos < 62.5) ? p_pt62 : p_pt63))))));\nsd_now = ((ps_pos < 31.5) ? ((ps_pos < 15.5) ? ((ps_pos < 7.5) ? ((ps_pos < 3.5) ? ((ps_pos < 1.5) ? ((ps_pos < 0.5) ? p_sd0 : p_sd1) : ((ps_pos < 2.5) ? p_sd2 : p_sd3)) : ((ps_pos < 5.5) ? ((ps_pos < 4.5) ? p_sd4 : p_sd5) : ((ps_pos < 6.5) ? p_sd6 : p_sd7))) : ((ps_pos < 11.5) ? ((ps_pos < 9.5) ? ((ps_pos < 8.5) ? p_sd8 : p_sd9) : ((ps_pos < 10.5) ? p_sd10 : p_sd11)) : ((ps_pos < 13.5) ? ((ps_pos < 12.5) ? p_sd12 : p_sd13) : ((ps_pos < 14.5) ? p_sd14 : p_sd15)))) : ((ps_pos < 23.5) ? ((ps_pos < 19.5) ? ((ps_pos < 17.5) ? ((ps_pos < 16.5) ? p_sd16 : p_sd17) : ((ps_pos < 18.5) ? p_sd18 : p_sd19)) : ((ps_pos < 21.5) ? ((ps_pos < 20.5) ? p_sd20 : p_sd21) : ((ps_pos < 22.5) ? p_sd22 : p_sd23))) : ((ps_pos < 27.5) ? ((ps_pos < 25.5) ? ((ps_pos < 24.5) ? p_sd24 : p_sd25) : ((ps_pos < 26.5) ? p_sd26 : p_sd27)) : ((ps_pos < 29.5) ? ((ps_pos < 28.5) ? p_sd28 : p_sd29) : ((ps_pos < 30.5) ? p_sd30 : p_sd31))))) : ((ps_pos < 47.5) ? ((ps_pos < 39.5) ? ((ps_pos < 35.5) ? ((ps_pos < 33.5) ? ((ps_pos < 32.5) ? p_sd32 : p_sd33) : ((ps_pos < 34.5) ? p_sd34 : p_sd35)) : ((ps_pos < 37.5) ? ((ps_pos < 36.5) ? p_sd36 : p_sd37) : ((ps_pos < 38.5) ? p_sd38 : p_sd39))) : ((ps_pos < 43.5) ? ((ps_pos < 41.5) ? ((ps_pos < 40.5) ? p_sd40 : p_sd41) : ((ps_pos < 42.5) ? p_sd42 : p_sd43)) : ((ps_pos < 45.5) ? ((ps_pos < 44.5) ? p_sd44 : p_sd45) : ((ps_pos < 46.5) ? p_sd46 : p_sd47)))) : ((ps_pos < 55.5) ? ((ps_pos < 51.5) ? ((ps_pos < 49.5) ? ((ps_pos < 48.5) ? p_sd48 : p_sd49) : ((ps_pos < 50.5) ? p_sd50 : p_sd51)) : ((ps_pos < 53.5) ? ((ps_pos < 52.5) ? p_sd52 : p_sd53) : ((ps_pos < 54.5) ? p_sd54 : p_sd55))) : ((ps_pos < 59.5) ? ((ps_pos < 57.5) ? ((ps_pos < 56.5) ? p_sd56 : p_sd57) : ((ps_pos < 58.5) ? p_sd58 : p_sd59)) : ((ps_pos < 61.5) ? ((ps_pos < 60.5) ? p_sd60 : p_sd61) : ((ps_pos < 62.5) ? p_sd62 : p_sd63))))));\ncd_now = ((pc_pos < 31.5) ? ((pc_pos < 15.5) ? ((pc_pos < 7.5) ? ((pc_pos < 3.5) ? ((pc_pos < 1.5) ? ((pc_pos < 0.5) ? p_cd0 : p_cd1) : ((pc_pos < 2.5) ? p_cd2 : p_cd3)) : ((pc_pos < 5.5) ? ((pc_pos < 4.5) ? p_cd4 : p_cd5) : ((pc_pos < 6.5) ? p_cd6 : p_cd7))) : ((pc_pos < 11.5) ? ((pc_pos < 9.5) ? ((pc_pos < 8.5) ? p_cd8 : p_cd9) : ((pc_pos < 10.5) ? p_cd10 : p_cd11)) : ((pc_pos < 13.5) ? ((pc_pos < 12.5) ? p_cd12 : p_cd13) : ((pc_pos < 14.5) ? p_cd14 : p_cd15)))) : ((pc_pos < 23.5) ? ((pc_pos < 19.5) ? ((pc_pos < 17.5) ? ((pc_pos < 16.5) ? p_cd16 : p_cd17) : ((pc_pos < 18.5) ? p_cd18 : p_cd19)) : ((pc_pos < 21.5) ? ((pc_pos < 20.5) ? p_cd20 : p_cd21) : ((pc_pos < 22.5) ? p_cd22 : p_cd23))) : ((pc_pos < 27.5) ? ((pc_pos < 25.5) ? ((pc_pos < 24.5) ? p_cd24 : p_cd25) : ((pc_pos < 26.5) ? p_cd26 : p_cd27)) : ((pc_pos < 29.5) ? ((pc_pos < 28.5) ? p_cd28 : p_cd29) : ((pc_pos < 30.5) ? p_cd30 : p_cd31))))) : ((pc_pos < 47.5) ? ((pc_pos < 39.5) ? ((pc_pos < 35.5) ? ((pc_pos < 33.5) ? ((pc_pos < 32.5) ? p_cd32 : p_cd33) : ((pc_pos < 34.5) ? p_cd34 : p_cd35)) : ((pc_pos < 37.5) ? ((pc_pos < 36.5) ? p_cd36 : p_cd37) : ((pc_pos < 38.5) ? p_cd38 : p_cd39))) : ((pc_pos < 43.5) ? ((pc_pos < 41.5) ? ((pc_pos < 40.5) ? p_cd40 : p_cd41) : ((pc_pos < 42.5) ? p_cd42 : p_cd43)) : ((pc_pos < 45.5) ? ((pc_pos < 44.5) ? p_cd44 : p_cd45) : ((pc_pos < 46.5) ? p_cd46 : p_cd47)))) : ((pc_pos < 55.5) ? ((pc_pos < 51.5) ? ((pc_pos < 49.5) ? ((pc_pos < 48.5) ? p_cd48 : p_cd49) : ((pc_pos < 50.5) ? p_cd50 : p_cd51)) : ((pc_pos < 53.5) ? ((pc_pos < 52.5) ? p_cd52 : p_cd53) : ((pc_pos < 54.5) ? p_cd54 : p_cd55))) : ((pc_pos < 59.5) ? ((pc_pos < 57.5) ? ((pc_pos < 56.5) ? p_cd56 : p_cd57) : ((pc_pos < 58.5) ? p_cd58 : p_cd59)) : ((pc_pos < 61.5) ? ((pc_pos < 60.5) ? p_cd60 : p_cd61) : ((pc_pos < 62.5) ? p_cd62 : p_cd63))))));\nkv_now = ((pk_pos < 31.5) ? ((pk_pos < 15.5) ? ((pk_pos < 7.5) ? ((pk_pos < 3.5) ? ((pk_pos < 1.5) ? ((pk_pos < 0.5) ? p_kv0 : p_kv1) : ((pk_pos < 2.5) ? p_kv2 : p_kv3)) : ((pk_pos < 5.5) ? ((pk_pos < 4.5) ? p_kv4 : p_kv5) : ((pk_pos < 6.5) ? p_kv6 : p_kv7))) : ((pk_pos < 11.5) ? ((pk_pos < 9.5) ? ((pk_pos < 8.5) ? p_kv8 : p_kv9) : ((pk_pos < 10.5) ? p_kv10 : p_kv11)) : ((pk_pos < 13.5) ? ((pk_pos < 12.5) ? p_kv12 : p_kv13) : ((pk_pos < 14.5) ? p_kv14 : p_kv15)))) : ((pk_pos < 23.5) ? ((pk_pos < 19.5) ? ((pk_pos < 17.5) ? ((pk_pos < 16.5) ? p_kv16 : p_kv17) : ((pk_pos < 18.5) ? p_kv18 : p_kv19)) : ((pk_pos < 21.5) ? ((pk_pos < 20.5) ? p_kv20 : p_kv21) : ((pk_pos < 22.5) ? p_kv22 : p_kv23))) : ((pk_pos < 27.5) ? ((pk_pos < 25.5) ? ((pk_pos < 24.5) ? p_kv24 : p_kv25) : ((pk_pos < 26.5) ? p_kv26 : p_kv27)) : ((pk_pos < 29.5) ? ((pk_pos < 28.5) ? p_kv28 : p_kv29) : ((pk_pos < 30.5) ? p_kv30 : p_kv31))))) : ((pk_pos < 47.5) ? ((pk_pos < 39.5) ? ((pk_pos < 35.5) ? ((pk_pos < 33.5) ? ((pk_pos < 32.5) ? p_kv32 : p_kv33) : ((pk_pos < 34.5) ? p_kv34 : p_kv35)) : ((pk_pos < 37.5) ? ((pk_pos < 36.5) ? p_kv36 : p_kv37) : ((pk_pos < 38.5) ? p_kv38 : p_kv39))) : ((pk_pos < 43.5) ? ((pk_pos < 41.5) ? ((pk_pos < 40.5) ? p_kv40 : p_kv41) : ((pk_pos < 42.5) ? p_kv42 : p_kv43)) : ((pk_pos < 45.5) ? ((pk_pos < 44.5) ? p_kv44 : p_kv45) : ((pk_pos < 46.5) ? p_kv46 : p_kv47)))) : ((pk_pos < 55.5) ? ((pk_pos < 51.5) ? ((pk_pos < 49.5) ? ((pk_pos < 48.5) ? p_kv48 : p_kv49) : ((pk_pos < 50.5) ? p_kv50 : p_kv51)) : ((pk_pos < 53.5) ? ((pk_pos < 52.5) ? p_kv52 : p_kv53) : ((pk_pos < 54.5) ? p_kv54 : p_kv55))) : ((pk_pos < 59.5) ? ((pk_pos < 57.5) ? ((pk_pos < 56.5) ? p_kv56 : p_kv57) : ((pk_pos < 58.5) ? p_kv58 : p_kv59)) : ((pk_pos < 61.5) ? ((pk_pos < 60.5) ? p_kv60 : p_kv61) : ((pk_pos < 62.5) ? p_kv62 : p_kv63))))));\nsv_now = ((ps_pos < 31.5) ? ((ps_pos < 15.5) ? ((ps_pos < 7.5) ? ((ps_pos < 3.5) ? ((ps_pos < 1.5) ? ((ps_pos < 0.5) ? p_sv0 : p_sv1) : ((ps_pos < 2.5) ? p_sv2 : p_sv3)) : ((ps_pos < 5.5) ? ((ps_pos < 4.5) ? p_sv4 : p_sv5) : ((ps_pos < 6.5) ? p_sv6 : p_sv7))) : ((ps_pos < 11.5) ? ((ps_pos < 9.5) ? ((ps_pos < 8.5) ? p_sv8 : p_sv9) : ((ps_pos < 10.5) ? p_sv10 : p_sv11)) : ((ps_pos < 13.5) ? ((ps_pos < 12.5) ? p_sv12 : p_sv13) : ((ps_pos < 14.5) ? p_sv14 : p_sv15)))) : ((ps_pos < 23.5) ? ((ps_pos < 19.5) ? ((ps_pos < 17.5) ? ((ps_pos < 16.5) ? p_sv16 : p_sv17) : ((ps_pos < 18.5) ? p_sv18 : p_sv19)) : ((ps_pos < 21.5) ? ((ps_pos < 20.5) ? p_sv20 : p_sv21) : ((ps_pos < 22.5) ? p_sv22 : p_sv23))) : ((ps_pos < 27.5) ? ((ps_pos < 25.5) ? ((ps_pos < 24.5) ? p_sv24 : p_sv25) : ((ps_pos < 26.5) ? p_sv26 : p_sv27)) : ((ps_pos < 29.5) ? ((ps_pos < 28.5) ? p_sv28 : p_sv29) : ((ps_pos < 30.5) ? p_sv30 : p_sv31))))) : ((ps_pos < 47.5) ? ((ps_pos < 39.5) ? ((ps_pos < 35.5) ? ((ps_pos < 33.5) ? ((ps_pos < 32.5) ? p_sv32 : p_sv33) : ((ps_pos < 34.5) ? p_sv34 : p_sv35)) : ((ps_pos < 37.5) ? ((ps_pos < 36.5) ? p_sv36 : p_sv37) : ((ps_pos < 38.5) ? p_sv38 : p_sv39))) : ((ps_pos < 43.5) ? ((ps_pos < 41.5) ? ((ps_pos < 40.5) ? p_sv40 : p_sv41) : ((ps_pos < 42.5) ? p_sv42 : p_sv43)) : ((ps_pos < 45.5) ? ((ps_pos < 44.5) ? p_sv44 : p_sv45) : ((ps_pos < 46.5) ? p_sv46 : p_sv47)))) : ((ps_pos < 55.5) ? ((ps_pos < 51.5) ? ((ps_pos < 49.5) ? ((ps_pos < 48.5) ? p_sv48 : p_sv49) : ((ps_pos < 50.5) ? p_sv50 : p_sv51)) : ((ps_pos < 53.5) ? ((ps_pos < 52.5) ? p_sv52 : p_sv53) : ((ps_pos < 54.5) ? p_sv54 : p_sv55))) : ((ps_pos < 59.5) ? ((ps_pos < 57.5) ? ((ps_pos < 56.5) ? p_sv56 : p_sv57) : ((ps_pos < 58.5) ? p_sv58 : p_sv59)) : ((ps_pos < 61.5) ? ((ps_pos < 60.5) ? p_sv60 : p_sv61) : ((ps_pos < 62.5) ? p_sv62 : p_sv63))))));\nov_now = ((po_pos < 31.5) ? ((po_pos < 15.5) ? ((po_pos < 7.5) ? ((po_pos < 3.5) ? ((po_pos < 1.5) ? ((po_pos < 0.5) ? p_ov0 : p_ov1) : ((po_pos < 2.5) ? p_ov2 : p_ov3)) : ((po_pos < 5.5) ? ((po_pos < 4.5) ? p_ov4 : p_ov5) : ((po_pos < 6.5) ? p_ov6 : p_ov7))) : ((po_pos < 11.5) ? ((po_pos < 9.5) ? ((po_pos < 8.5) ? p_ov8 : p_ov9) : ((po_pos < 10.5) ? p_ov10 : p_ov11)) : ((po_pos < 13.5) ? ((po_pos < 12.5) ? p_ov12 : p_ov13) : ((po_pos < 14.5) ? p_ov14 : p_ov15)))) : ((po_pos < 23.5) ? ((po_pos < 19.5) ? ((po_pos < 17.5) ? ((po_pos < 16.5) ? p_ov16 : p_ov17) : ((po_pos < 18.5) ? p_ov18 : p_ov19)) : ((po_pos < 21.5) ? ((po_pos < 20.5) ? p_ov20 : p_ov21) : ((po_pos < 22.5) ? p_ov22 : p_ov23))) : ((po_pos < 27.5) ? ((po_pos < 25.5) ? ((po_pos < 24.5) ? p_ov24 : p_ov25) : ((po_pos < 26.5) ? p_ov26 : p_ov27)) : ((po_pos < 29.5) ? ((po_pos < 28.5) ? p_ov28 : p_ov29) : ((po_pos < 30.5) ? p_ov30 : p_ov31))))) : ((po_pos < 47.5) ? ((po_pos < 39.5) ? ((po_pos < 35.5) ? ((po_pos < 33.5) ? ((po_pos < 32.5) ? p_ov32 : p_ov33) : ((po_pos < 34.5) ? p_ov34 : p_ov35)) : ((po_pos < 37.5) ? ((po_pos < 36.5) ? p_ov36 : p_ov37) : ((po_pos < 38.5) ? p_ov38 : p_ov39))) : ((po_pos < 43.5) ? ((po_pos < 41.5) ? ((po_pos < 40.5) ? p_ov40 : p_ov41) : ((po_pos < 42.5) ? p_ov42 : p_ov43)) : ((po_pos < 45.5) ? ((po_pos < 44.5) ? p_ov44 : p_ov45) : ((po_pos < 46.5) ? p_ov46 : p_ov47)))) : ((po_pos < 55.5) ? ((po_pos < 51.5) ? ((po_pos < 49.5) ? ((po_pos < 48.5) ? p_ov48 : p_ov49) : ((po_pos < 50.5) ? p_ov50 : p_ov51)) : ((po_pos < 53.5) ? ((po_pos < 52.5) ? p_ov52 : p_ov53) : ((po_pos < 54.5) ? p_ov54 : p_ov55))) : ((po_pos < 59.5) ? ((po_pos < 57.5) ? ((po_pos < 56.5) ? p_ov56 : p_ov57) : ((po_pos < 58.5) ? p_ov58 : p_ov59)) : ((po_pos < 61.5) ? ((po_pos < 60.5) ? p_ov60 : p_ov61) : ((po_pos < 62.5) ? p_ov62 : p_ov63))))));\nhv_now = ((ph_pos < 31.5) ? ((ph_pos < 15.5) ? ((ph_pos < 7.5) ? ((ph_pos < 3.5) ? ((ph_pos < 1.5) ? ((ph_pos < 0.5) ? p_hv0 : p_hv1) : ((ph_pos < 2.5) ? p_hv2 : p_hv3)) : ((ph_pos < 5.5) ? ((ph_pos < 4.5) ? p_hv4 : p_hv5) : ((ph_pos < 6.5) ? p_hv6 : p_hv7))) : ((ph_pos < 11.5) ? ((ph_pos < 9.5) ? ((ph_pos < 8.5) ? p_hv8 : p_hv9) : ((ph_pos < 10.5) ? p_hv10 : p_hv11)) : ((ph_pos < 13.5) ? ((ph_pos < 12.5) ? p_hv12 : p_hv13) : ((ph_pos < 14.5) ? p_hv14 : p_hv15)))) : ((ph_pos < 23.5) ? ((ph_pos < 19.5) ? ((ph_pos < 17.5) ? ((ph_pos < 16.5) ? p_hv16 : p_hv17) : ((ph_pos < 18.5) ? p_hv18 : p_hv19)) : ((ph_pos < 21.5) ? ((ph_pos < 20.5) ? p_hv20 : p_hv21) : ((ph_pos < 22.5) ? p_hv22 : p_hv23))) : ((ph_pos < 27.5) ? ((ph_pos < 25.5) ? ((ph_pos < 24.5) ? p_hv24 : p_hv25) : ((ph_pos < 26.5) ? p_hv26 : p_hv27)) : ((ph_pos < 29.5) ? ((ph_pos < 28.5) ? p_hv28 : p_hv29) : ((ph_pos < 30.5) ? p_hv30 : p_hv31))))) : ((ph_pos < 47.5) ? ((ph_pos < 39.5) ? ((ph_pos < 35.5) ? ((ph_pos < 33.5) ? ((ph_pos < 32.5) ? p_hv32 : p_hv33) : ((ph_pos < 34.5) ? p_hv34 : p_hv35)) : ((ph_pos < 37.5) ? ((ph_pos < 36.5) ? p_hv36 : p_hv37) : ((ph_pos < 38.5) ? p_hv38 : p_hv39))) : ((ph_pos < 43.5) ? ((ph_pos < 41.5) ? ((ph_pos < 40.5) ? p_hv40 : p_hv41) : ((ph_pos < 42.5) ? p_hv42 : p_hv43)) : ((ph_pos < 45.5) ? ((ph_pos < 44.5) ? p_hv44 : p_hv45) : ((ph_pos < 46.5) ? p_hv46 : p_hv47)))) : ((ph_pos < 55.5) ? ((ph_pos < 51.5) ? ((ph_pos < 49.5) ? ((ph_pos < 48.5) ? p_hv48 : p_hv49) : ((ph_pos < 50.5) ? p_hv50 : p_hv51)) : ((ph_pos < 53.5) ? ((ph_pos < 52.5) ? p_hv52 : p_hv53) : ((ph_pos < 54.5) ? p_hv54 : p_hv55))) : ((ph_pos < 59.5) ? ((ph_pos < 57.5) ? ((ph_pos < 56.5) ? p_hv56 : p_hv57) : ((ph_pos < 58.5) ? p_hv58 : p_hv59)) : ((ph_pos < 61.5) ? ((ph_pos < 60.5) ? p_hv60 : p_hv61) : ((ph_pos < 62.5) ? p_hv62 : p_hv63))))));\npr0 = ((pk_pos < 31.5) ? ((pk_pos < 15.5) ? ((pk_pos < 7.5) ? ((pk_pos < 3.5) ? ((pk_pos < 1.5) ? ((pk_pos < 0.5) ? p_pr0_0 : p_pr0_1) : ((pk_pos < 2.5) ? p_pr0_2 : p_pr0_3)) : ((pk_pos < 5.5) ? ((pk_pos < 4.5) ? p_pr0_4 : p_pr0_5) : ((pk_pos < 6.5) ? p_pr0_6 : p_pr0_7))) : ((pk_pos < 11.5) ? ((pk_pos < 9.5) ? ((pk_pos < 8.5) ? p_pr0_8 : p_pr0_9) : ((pk_pos < 10.5) ? p_pr0_10 : p_pr0_11)) : ((pk_pos < 13.5) ? ((pk_pos < 12.5) ? p_pr0_12 : p_pr0_13) : ((pk_pos < 14.5) ? p_pr0_14 : p_pr0_15)))) : ((pk_pos < 23.5) ? ((pk_pos < 19.5) ? ((pk_pos < 17.5) ? ((pk_pos < 16.5) ? p_pr0_16 : p_pr0_17) : ((pk_pos < 18.5) ? p_pr0_18 : p_pr0_19)) : ((pk_pos < 21.5) ? ((pk_pos < 20.5) ? p_pr0_20 : p_pr0_21) : ((pk_pos < 22.5) ? p_pr0_22 : p_pr0_23))) : ((pk_pos < 27.5) ? ((pk_pos < 25.5) ? ((pk_pos < 24.5) ? p_pr0_24 : p_pr0_25) : ((pk_pos < 26.5) ? p_pr0_26 : p_pr0_27)) : ((pk_pos < 29.5) ? ((pk_pos < 28.5) ? p_pr0_28 : p_pr0_29) : ((pk_pos < 30.5) ? p_pr0_30 : p_pr0_31))))) : ((pk_pos < 47.5) ? ((pk_pos < 39.5) ? ((pk_pos < 35.5) ? ((pk_pos < 33.5) ? ((pk_pos < 32.5) ? p_pr0_32 : p_pr0_33) : ((pk_pos < 34.5) ? p_pr0_34 : p_pr0_35)) : ((pk_pos < 37.5) ? ((pk_pos < 36.5) ? p_pr0_36 : p_pr0_37) : ((pk_pos < 38.5) ? p_pr0_38 : p_pr0_39))) : ((pk_pos < 43.5) ? ((pk_pos < 41.5) ? ((pk_pos < 40.5) ? p_pr0_40 : p_pr0_41) : ((pk_pos < 42.5) ? p_pr0_42 : p_pr0_43)) : ((pk_pos < 45.5) ? ((pk_pos < 44.5) ? p_pr0_44 : p_pr0_45) : ((pk_pos < 46.5) ? p_pr0_46 : p_pr0_47)))) : ((pk_pos < 55.5) ? ((pk_pos < 51.5) ? ((pk_pos < 49.5) ? ((pk_pos < 48.5) ? p_pr0_48 : p_pr0_49) : ((pk_pos < 50.5) ? p_pr0_50 : p_pr0_51)) : ((pk_pos < 53.5) ? ((pk_pos < 52.5) ? p_pr0_52 : p_pr0_53) : ((pk_pos < 54.5) ? p_pr0_54 : p_pr0_55))) : ((pk_pos < 59.5) ? ((pk_pos < 57.5) ? ((pk_pos < 56.5) ? p_pr0_56 : p_pr0_57) : ((pk_pos < 58.5) ? p_pr0_58 : p_pr0_59)) : ((pk_pos < 61.5) ? ((pk_pos < 60.5) ? p_pr0_60 : p_pr0_61) : ((pk_pos < 62.5) ? p_pr0_62 : p_pr0_63))))));\npr1 = ((ps_pos < 31.5) ? ((ps_pos < 15.5) ? ((ps_pos < 7.5) ? ((ps_pos < 3.5) ? ((ps_pos < 1.5) ? ((ps_pos < 0.5) ? p_pr1_0 : p_pr1_1) : ((ps_pos < 2.5) ? p_pr1_2 : p_pr1_3)) : ((ps_pos < 5.5) ? ((ps_pos < 4.5) ? p_pr1_4 : p_pr1_5) : ((ps_pos < 6.5) ? p_pr1_6 : p_pr1_7))) : ((ps_pos < 11.5) ? ((ps_pos < 9.5) ? ((ps_pos < 8.5) ? p_pr1_8 : p_pr1_9) : ((ps_pos < 10.5) ? p_pr1_10 : p_pr1_11)) : ((ps_pos < 13.5) ? ((ps_pos < 12.5) ? p_pr1_12 : p_pr1_13) : ((ps_pos < 14.5) ? p_pr1_14 : p_pr1_15)))) : ((ps_pos < 23.5) ? ((ps_pos < 19.5) ? ((ps_pos < 17.5) ? ((ps_pos < 16.5) ? p_pr1_16 : p_pr1_17) : ((ps_pos < 18.5) ? p_pr1_18 : p_pr1_19)) : ((ps_pos < 21.5) ? ((ps_pos < 20.5) ? p_pr1_20 : p_pr1_21) : ((ps_pos < 22.5) ? p_pr1_22 : p_pr1_23))) : ((ps_pos < 27.5) ? ((ps_pos < 25.5) ? ((ps_pos < 24.5) ? p_pr1_24 : p_pr1_25) : ((ps_pos < 26.5) ? p_pr1_26 : p_pr1_27)) : ((ps_pos < 29.5) ? ((ps_pos < 28.5) ? p_pr1_28 : p_pr1_29) : ((ps_pos < 30.5) ? p_pr1_30 : p_pr1_31))))) : ((ps_pos < 47.5) ? ((ps_pos < 39.5) ? ((ps_pos < 35.5) ? ((ps_pos < 33.5) ? ((ps_pos < 32.5) ? p_pr1_32 : p_pr1_33) : ((ps_pos < 34.5) ? p_pr1_34 : p_pr1_35)) : ((ps_pos < 37.5) ? ((ps_pos < 36.5) ? p_pr1_36 : p_pr1_37) : ((ps_pos < 38.5) ? p_pr1_38 : p_pr1_39))) : ((ps_pos < 43.5) ? ((ps_pos < 41.5) ? ((ps_pos < 40.5) ? p_pr1_40 : p_pr1_41) : ((ps_pos < 42.5) ? p_pr1_42 : p_pr1_43)) : ((ps_pos < 45.5) ? ((ps_pos < 44.5) ? p_pr1_44 : p_pr1_45) : ((ps_pos < 46.5) ? p_pr1_46 : p_pr1_47)))) : ((ps_pos < 55.5) ? ((ps_pos < 51.5) ? ((ps_pos < 49.5) ? ((ps_pos < 48.5) ? p_pr1_48 : p_pr1_49) : ((ps_pos < 50.5) ? p_pr1_50 : p_pr1_51)) : ((ps_pos < 53.5) ? ((ps_pos < 52.5) ? p_pr1_52 : p_pr1_53) : ((ps_pos < 54.5) ? p_pr1_54 : p_pr1_55))) : ((ps_pos < 59.5) ? ((ps_pos < 57.5) ? ((ps_pos < 56.5) ? p_pr1_56 : p_pr1_57) : ((ps_pos < 58.5) ? p_pr1_58 : p_pr1_59)) : ((ps_pos < 61.5) ? ((ps_pos < 60.5) ? p_pr1_60 : p_pr1_61) : ((ps_pos < 62.5) ? p_pr1_62 : p_pr1_63))))));\npr2 = ((pc_pos < 31.5) ? ((pc_pos < 15.5) ? ((pc_pos < 7.5) ? ((pc_pos < 3.5) ? ((pc_pos < 1.5) ? ((pc_pos < 0.5) ? p_pr2_0 : p_pr2_1) : ((pc_pos < 2.5) ? p_pr2_2 : p_pr2_3)) : ((pc_pos < 5.5) ? ((pc_pos < 4.5) ? p_pr2_4 : p_pr2_5) : ((pc_pos < 6.5) ? p_pr2_6 : p_pr2_7))) : ((pc_pos < 11.5) ? ((pc_pos < 9.5) ? ((pc_pos < 8.5) ? p_pr2_8 : p_pr2_9) : ((pc_pos < 10.5) ? p_pr2_10 : p_pr2_11)) : ((pc_pos < 13.5) ? ((pc_pos < 12.5) ? p_pr2_12 : p_pr2_13) : ((pc_pos < 14.5) ? p_pr2_14 : p_pr2_15)))) : ((pc_pos < 23.5) ? ((pc_pos < 19.5) ? ((pc_pos < 17.5) ? ((pc_pos < 16.5) ? p_pr2_16 : p_pr2_17) : ((pc_pos < 18.5) ? p_pr2_18 : p_pr2_19)) : ((pc_pos < 21.5) ? ((pc_pos < 20.5) ? p_pr2_20 : p_pr2_21) : ((pc_pos < 22.5) ? p_pr2_22 : p_pr2_23))) : ((pc_pos < 27.5) ? ((pc_pos < 25.5) ? ((pc_pos < 24.5) ? p_pr2_24 : p_pr2_25) : ((pc_pos < 26.5) ? p_pr2_26 : p_pr2_27)) : ((pc_pos < 29.5) ? ((pc_pos < 28.5) ? p_pr2_28 : p_pr2_29) : ((pc_pos < 30.5) ? p_pr2_30 : p_pr2_31))))) : ((pc_pos < 47.5) ? ((pc_pos < 39.5) ? ((pc_pos < 35.5) ? ((pc_pos < 33.5) ? ((pc_pos < 32.5) ? p_pr2_32 : p_pr2_33) : ((pc_pos < 34.5) ? p_pr2_34 : p_pr2_35)) : ((pc_pos < 37.5) ? ((pc_pos < 36.5) ? p_pr2_36 : p_pr2_37) : ((pc_pos < 38.5) ? p_pr2_38 : p_pr2_39))) : ((pc_pos < 43.5) ? ((pc_pos < 41.5) ? ((pc_pos < 40.5) ? p_pr2_40 : p_pr2_41) : ((pc_pos < 42.5) ? p_pr2_42 : p_pr2_43)) : ((pc_pos < 45.5) ? ((pc_pos < 44.5) ? p_pr2_44 : p_pr2_45) : ((pc_pos < 46.5) ? p_pr2_46 : p_pr2_47)))) : ((pc_pos < 55.5) ? ((pc_pos < 51.5) ? ((pc_pos < 49.5) ? ((pc_pos < 48.5) ? p_pr2_48 : p_pr2_49) : ((pc_pos < 50.5) ? p_pr2_50 : p_pr2_51)) : ((pc_pos < 53.5) ? ((pc_pos < 52.5) ? p_pr2_52 : p_pr2_53) : ((pc_pos < 54.5) ? p_pr2_54 : p_pr2_55))) : ((pc_pos < 59.5) ? ((pc_pos < 57.5) ? ((pc_pos < 56.5) ? p_pr2_56 : p_pr2_57) : ((pc_pos < 58.5) ? p_pr2_58 : p_pr2_59)) : ((pc_pos < 61.5) ? ((pc_pos < 60.5) ? p_pr2_60 : p_pr2_61) : ((pc_pos < 62.5) ? p_pr2_62 : p_pr2_63))))));\npr4 = ((po_pos < 31.5) ? ((po_pos < 15.5) ? ((po_pos < 7.5) ? ((po_pos < 3.5) ? ((po_pos < 1.5) ? ((po_pos < 0.5) ? p_pr4_0 : p_pr4_1) : ((po_pos < 2.5) ? p_pr4_2 : p_pr4_3)) : ((po_pos < 5.5) ? ((po_pos < 4.5) ? p_pr4_4 : p_pr4_5) : ((po_pos < 6.5) ? p_pr4_6 : p_pr4_7))) : ((po_pos < 11.5) ? ((po_pos < 9.5) ? ((po_pos < 8.5) ? p_pr4_8 : p_pr4_9) : ((po_pos < 10.5) ? p_pr4_10 : p_pr4_11)) : ((po_pos < 13.5) ? ((po_pos < 12.5) ? p_pr4_12 : p_pr4_13) : ((po_pos < 14.5) ? p_pr4_14 : p_pr4_15)))) : ((po_pos < 23.5) ? ((po_pos < 19.5) ? ((po_pos < 17.5) ? ((po_pos < 16.5) ? p_pr4_16 : p_pr4_17) : ((po_pos < 18.5) ? p_pr4_18 : p_pr4_19)) : ((po_pos < 21.5) ? ((po_pos < 20.5) ? p_pr4_20 : p_pr4_21) : ((po_pos < 22.5) ? p_pr4_22 : p_pr4_23))) : ((po_pos < 27.5) ? ((po_pos < 25.5) ? ((po_pos < 24.5) ? p_pr4_24 : p_pr4_25) : ((po_pos < 26.5) ? p_pr4_26 : p_pr4_27)) : ((po_pos < 29.5) ? ((po_pos < 28.5) ? p_pr4_28 : p_pr4_29) : ((po_pos < 30.5) ? p_pr4_30 : p_pr4_31))))) : ((po_pos < 47.5) ? ((po_pos < 39.5) ? ((po_pos < 35.5) ? ((po_pos < 33.5) ? ((po_pos < 32.5) ? p_pr4_32 : p_pr4_33) : ((po_pos < 34.5) ? p_pr4_34 : p_pr4_35)) : ((po_pos < 37.5) ? ((po_pos < 36.5) ? p_pr4_36 : p_pr4_37) : ((po_pos < 38.5) ? p_pr4_38 : p_pr4_39))) : ((po_pos < 43.5) ? ((po_pos < 41.5) ? ((po_pos < 40.5) ? p_pr4_40 : p_pr4_41) : ((po_pos < 42.5) ? p_pr4_42 : p_pr4_43)) : ((po_pos < 45.5) ? ((po_pos < 44.5) ? p_pr4_44 : p_pr4_45) : ((po_pos < 46.5) ? p_pr4_46 : p_pr4_47)))) : ((po_pos < 55.5) ? ((po_pos < 51.5) ? ((po_pos < 49.5) ? ((po_pos < 48.5) ? p_pr4_48 : p_pr4_49) : ((po_pos < 50.5) ? p_pr4_50 : p_pr4_51)) : ((po_pos < 53.5) ? ((po_pos < 52.5) ? p_pr4_52 : p_pr4_53) : ((po_pos < 54.5) ? p_pr4_54 : p_pr4_55))) : ((po_pos < 59.5) ? ((po_pos < 57.5) ? ((po_pos < 56.5) ? p_pr4_56 : p_pr4_57) : ((po_pos < 58.5) ? p_pr4_58 : p_pr4_59)) : ((po_pos < 61.5) ? ((po_pos < 60.5) ? p_pr4_60 : p_pr4_61) : ((po_pos < 62.5) ? p_pr4_62 : p_pr4_63))))));\npr5 = ((ph_pos < 31.5) ? ((ph_pos < 15.5) ? ((ph_pos < 7.5) ? ((ph_pos < 3.5) ? ((ph_pos < 1.5) ? ((ph_pos < 0.5) ? p_pr5_0 : p_pr5_1) : ((ph_pos < 2.5) ? p_pr5_2 : p_pr5_3)) : ((ph_pos < 5.5) ? ((ph_pos < 4.5) ? p_pr5_4 : p_pr5_5) : ((ph_pos < 6.5) ? p_pr5_6 : p_pr5_7))) : ((ph_pos < 11.5) ? ((ph_pos < 9.5) ? ((ph_pos < 8.5) ? p_pr5_8 : p_pr5_9) : ((ph_pos < 10.5) ? p_pr5_10 : p_pr5_11)) : ((ph_pos < 13.5) ? ((ph_pos < 12.5) ? p_pr5_12 : p_pr5_13) : ((ph_pos < 14.5) ? p_pr5_14 : p_pr5_15)))) : ((ph_pos < 23.5) ? ((ph_pos < 19.5) ? ((ph_pos < 17.5) ? ((ph_pos < 16.5) ? p_pr5_16 : p_pr5_17) : ((ph_pos < 18.5) ? p_pr5_18 : p_pr5_19)) : ((ph_pos < 21.5) ? ((ph_pos < 20.5) ? p_pr5_20 : p_pr5_21) : ((ph_pos < 22.5) ? p_pr5_22 : p_pr5_23))) : ((ph_pos < 27.5) ? ((ph_pos < 25.5) ? ((ph_pos < 24.5) ? p_pr5_24 : p_pr5_25) : ((ph_pos < 26.5) ? p_pr5_26 : p_pr5_27)) : ((ph_pos < 29.5) ? ((ph_pos < 28.5) ? p_pr5_28 : p_pr5_29) : ((ph_pos < 30.5) ? p_pr5_30 : p_pr5_31))))) : ((ph_pos < 47.5) ? ((ph_pos < 39.5) ? ((ph_pos < 35.5) ? ((ph_pos < 33.5) ? ((ph_pos < 32.5) ? p_pr5_32 : p_pr5_33) : ((ph_pos < 34.5) ? p_pr5_34 : p_pr5_35)) : ((ph_pos < 37.5) ? ((ph_pos < 36.5) ? p_pr5_36 : p_pr5_37) : ((ph_pos < 38.5) ? p_pr5_38 : p_pr5_39))) : ((ph_pos < 43.5) ? ((ph_pos < 41.5) ? ((ph_pos < 40.5) ? p_pr5_40 : p_pr5_41) : ((ph_pos < 42.5) ? p_pr5_42 : p_pr5_43)) : ((ph_pos < 45.5) ? ((ph_pos < 44.5) ? p_pr5_44 : p_pr5_45) : ((ph_pos < 46.5) ? p_pr5_46 : p_pr5_47)))) : ((ph_pos < 55.5) ? ((ph_pos < 51.5) ? ((ph_pos < 49.5) ? ((ph_pos < 48.5) ? p_pr5_48 : p_pr5_49) : ((ph_pos < 50.5) ? p_pr5_50 : p_pr5_51)) : ((ph_pos < 53.5) ? ((ph_pos < 52.5) ? p_pr5_52 : p_pr5_53) : ((ph_pos < 54.5) ? p_pr5_54 : p_pr5_55))) : ((ph_pos < 59.5) ? ((ph_pos < 57.5) ? ((ph_pos < 56.5) ? p_pr5_56 : p_pr5_57) : ((ph_pos < 58.5) ? p_pr5_58 : p_pr5_59)) : ((ph_pos < 61.5) ? ((ph_pos < 60.5) ? p_pr5_60 : p_pr5_61) : ((ph_pos < 62.5) ? p_pr5_62 : p_pr5_63))))));\nbk_m = ((pk_pos_q < 1.5) ? ((pk_pos_q < 0.5) ? p_k0 : p_k1) : ((pk_pos_q < 2.5) ? p_k2 : p_k3));\nbs_m = ((ps_pos_q < 1.5) ? ((ps_pos_q < 0.5) ? p_s0 : p_s1) : ((ps_pos_q < 2.5) ? p_s2 : p_s3));\nbo_m = ((po_pos_q < 1.5) ? ((po_pos_q < 0.5) ? p_o0 : p_o1) : ((po_pos_q < 2.5) ? p_o2 : p_o3));\nbh_m = ((ph_pos_q < 1.5) ? ((ph_pos_q < 0.5) ? p_h0 : p_h1) : ((ph_pos_q < 2.5) ? p_h2 : p_h3));\nbk = bitof(bk_m, pk_pos - 16 * pk_pos_q);\nbs = bitof(bs_m, ps_pos - 16 * ps_pos_q);\nbo = bitof(bo_m, po_pos - 16 * po_pos_q);\nbh = bitof(bh_m, ph_pos - 16 * ph_pos_q);\n\nlu_tot = 0;\ndeg = ((p_m3 > 0.5) ? 0 : floor(pt_now + 0.5)) + floor(cd_now + 0.5);   // PITCH lane + tone of this chord step\nkeyst = floor(p_root + 0.5) - 2;\nkeyst = (keyst > 5) ? keyst - 12 : keyst;\ncbase = 50 + keyst + 12 * floor(p_choct + 0.5);\nd0 = degsemi(deg, p_scale);\nd1 = degsemi(deg + 2, p_scale);\nd2 = degsemi(deg + 4, p_scale);\nd3 = degsemi(deg + 6, p_scale);\nn0 = cbase + d0;\nn1 = cbase + d1;\nn2 = cbase + d2;\nn3 = cbase + d3;\nn0 = (n0 > cbase + 14) ? n0 - 12 : n0;\nn1 = (n1 > cbase + 17) ? n1 - 12 : n1;\nn2 = (n2 > cbase + 19) ? n2 - 12 : n2;\nn3 = (n3 > cbase + 22) ? n3 - 12 : n3;\n// voicing: 0-2 = 4 notes (root / 1st / 2nd inversion), 3-5 = 3 notes (same inversions),\n// 6 = 2 notes (root + 5th), 7 = 1 note (root), 8 = 5 notes (4 notes + the 9th on top)\nvo = floor(p_voicing + 0.5);\nvinv = (vo < 5.5) ? vo - 3 * floor((vo + 0.5) / 3) : 0;\nn1on = (vo < 5.5 || vo > 7.5) ? 1 : 0;\nn2on = (vo < 6.5 || vo > 7.5) ? 1 : 0;\nn4on = (vo < 2.5 || vo > 7.5) ? 1 : 0;\nn5on = (vo > 7.5) ? 1 : 0;\nn4 = cbase + degsemi(deg + 8, p_scale);\nn4 = (n4 > cbase + 26) ? n4 - 12 : n4;\nn0 = (vinv > 0.5 && vinv < 1.5) ? n0 + 12 : n0;\nn2 = (vinv > 1.5) ? n2 - 12 : n2;\n// tone of the current sub step (semitones above Sub Note, in the scale)\nsdsemi = degsemi(floor(sd_now + 0.5), p_scale);\n\nmf0 = mtof(n0);\nmf1 = mtof(n1);\nmf2 = mtof(n2);\nmf3 = mtof(n3);\nmf4 = mtof(n4);\noddstep = s16 - 2 * floor((s16 + 0.5) / 2);\nswdel = max(1, floor(samp16 * (p_swing * 0.01 - 0.5) * 2));\nrk = noise() * 50 + 50;\nrs = noise() * 50 + 50;\nrc = noise() * 50 + 50;\nro = noise() * 50 + 50;\nrh = noise() * 50 + 50;\nhj1 = noise() * 0.5 + 0.5;\nhj2 = noise() * 0.5 + 0.5;\nhj3 = noise() * 0.5 + 0.5;\nhj4 = noise() * 0.5 + 0.5;\nhj5 = noise() * 0.5 + 0.5;\nhumf = p_hum * 0.01;\njit_o = floor(humf * 0.006 * sr * hj1);\njit_c = floor(humf * 0.006 * sr * hj2);\nif (stepev) {\n\tif (bk > 0.5 && p_m0 < 0.5 && rk < pr0) {\n\t\tkk_t = 0;\n\t\tkk_ph = 0;\n\t\tkk_v = kv_now;\n\t}\n\tsu_tg = (bs > 0.5 && p_m1 < 0.5 && rs < pr1) ? 1 : 0;\n\tif (su_tg > 0.5) {\n\t\tsu_t = 0;\n\t\tsu_semi = sdsemi;\n\t\tsu_v = sv_now;\n\t}\n\tif (ch_lvnow > 0.001 && p_m2 < 0.5 && rc < pr2) {\n\t\tch_t = 0;\n\t\tch_lv = ch_lvnow * (1 - humf * 0.25 * hj3);\n\t\tch_f0 = mf0;\n\t\tch_f1 = mf1;\n\t\tch_f2 = mf2;\n\t\tch_f3 = mf3;\n\t\tch_f4 = mf4;\n\t\tch_g1 = n1on;\n\t\tch_g2 = n2on;\n\t\tch_g3 = n4on;\n\t\tch_g4 = n5on;\n\t}\n\tif (bo > 0.5 && p_m4 < 0.5 && ro < pr4) {\n\t\toh_pend = 1 + jit_o;\n\t\toh_vn = ov_now * (1 - humf * 0.45 * hj4);\n\t}\n\tif (bh > 0.5 && p_m5 < 0.5 && rh < pr5) {\n\t\tcl_pend = ((oddstep > 0.5) ? swdel : 1) + jit_c;\n\t\tcl_vn = hv_now * (1 - humf * 0.45 * hj5);\n\t}\n}\nif (!playing) {\n\tsu_tg = 0;\n}\nif (cl_pend > 0) {\n\tcl_pend = cl_pend - 1;\n\tif (cl_pend <= 0) {\n\t\tcl_t = 0;\n\t\tcl_pend = -1;\n\t\toh_ck = 1 - p_hchoke * 0.01;\n\t\tcl_v = cl_vn;\n\t}\n}\nif (oh_pend > 0) {\n\toh_pend = oh_pend - 1;\n\tif (oh_pend <= 0) {\n\t\toh_t = 0;\n\t\toh_pend = -1;\n\t\toh_ck = 1;\n\t\toh_v = oh_vn;\n\t}\n}\n\n// ---------------------------------------------------------------- kick\nkt = kk_t / sr;\n// body: pitch sweep from Sweep down to Tune, plus a fast chirp for the attack\nkf = p_ktune + (p_ksweep - p_ktune) * exp(-kt / max(0.001, p_kstime * 0.001)) + p_kchirp * exp(-kt / 0.0016);\nkk_ph = kk_ph + kf / sr;\nkk_ph = kk_ph - floor(kk_ph);\nkhold = p_khold * 0.001;\nkenv = min(1, kt / max(0.00002, p_katt * 0.001)) * ((kt < khold) ? 1 : exp(-(kt - khold) * 4.6 / max(0.02, p_kdec * 0.001 - khold)));\nkbody = sin(twopi * kk_ph);\nkbody = kbody + p_kbody * 0.01 * kbody * kbody * kenv;\n// knock: woody mid thump (resonant band-pass noise) + a short click\nkn = noise();\nkk_lp = kk_lp + (kn - kk_lp) * 0.35;\nkbg = tan(pi * min(p_kntone, sr * 0.45) / sr);\n\nkb_a1 = 1/(1+kbg*(kbg+0.25));\nkb_a2 = kbg*kb_a1;\nkb_a3 = kbg*kb_a2;\nkb_v3 = kn - kb_b;\nkb_v1 = kb_a1*kb_a + kb_a2*kb_v3;\nkb_v2 = kb_b + kb_a2*kb_a + kb_a3*kb_v3;\nkb_a = 2*kb_v1 - kb_a;\nkb_b = 2*kb_v2 - kb_b;\nkb_lp = kb_v2;\nkb_bp = kb_v1;\nkb_hp = kn - 0.25*kb_v1 - kb_v2;\n\nknockg = dbtoa(p_knock);\nknock = (kb_bp * 2.2 * exp(-kt / 0.03) + (kn - kk_lp) * exp(-kt / 0.0011) * p_kclick * 0.01) * knockg;\nkraw = (kbody * kenv + knock) * kk_v;   // step velocity\nkdrv = max(1, p_drive);\nkick = tanh(kraw * kdrv) / tanh(kdrv);\nkk_t = min(kk_t + 1, 1000000000);\n\n// ducking envelopes (kick driven)\ndk_e = exp(-kt / max(0.001, p_dtime * 0.001));\nhd_e = exp(-kt / max(0.001, p_hdtime * 0.001));\ndslew = 1 - exp(-1 / (0.0015 * sr));\ndk_g = dk_g + ((1 - p_duck * 0.01 * dk_e) - dk_g) * dslew;\nhd_g = hd_g + ((1 - p_hduck * 0.01 * hd_e) - hd_g) * dslew;\npu_g = pu_g + ((1 - 0.85 * hd_e) - pu_g) * dslew;\n\n// ---------------------------------------------------------------- sub\nsu_sm = su_sm + (su_semi - su_sm) * (1 - exp(-1 / (0.004 * sr)));   // 4 ms glide between tones\nsu_ph = su_ph + mtof(p_subnote + su_sm + p_sfine * 0.01) / sr;\nsu_ph = su_ph - floor(su_ph);\nsu_slew = (su_tg > su_g) ? max(0.001, p_satt * 0.001) : max(0.001, p_srel * 0.001);\nsu_g = su_g + (su_tg - su_g) * (1 - exp(-1 / (su_slew * sr)));\nsu_tri = abs(4 * (su_ph + 0.75 - floor(su_ph + 0.75)) - 2) - 1;\nsu_sh = p_sshape * 0.01;\nsubraw = sin(twopi * su_ph) * (1 - su_sh) + su_tri * su_sh + p_sharm * 0.01 * sin(2 * twopi * su_ph);\nsu_tgt = (p_subdec >= 1990) ? 1 : exp(-(su_t / sr) * 4.6 / (p_subdec * 0.001));\nsu_e = su_e + (su_tgt - su_e) * (1 - exp(-1 / (0.002 * sr)));\nsu_t = min(su_t + 1, 1000000000);\nsu_drv = 1 + (kdrv - 1) * p_sdrv * 0.01;\nsu_lp = su_lp + (tanh(subraw * su_drv) / tanh(su_drv) - su_lp) * (1 - exp(-twopi * min(p_stone, sr * 0.45) / sr));\nsu_vs = su_vs + (su_v - su_vs) * (1 - exp(-1 / (0.002 * sr)));   // step velocity, 2 ms glide (no clicks)\nsubsig = su_lp * su_g * su_e * su_vs * (1 - p_sduck * 0.01 * (1 - dk_g));\n\n// ---------------------------------------------------------------- chord\nct = ch_t / sr;\ncenv = ch_lv * exp(-ct * 4.6 / (p_sdec * 0.001)) * min(1, ct / max(0.0002, p_catt * 0.001));\nch_t = min(ch_t + 1, 1000000000);\ndtr = pow(2, p_detune / 2400);\n\nco0a_dt = min(0.45, ch_f0 * dtr / sr);\nco0a = co0a + co0a_dt;\nco0a = co0a - floor(co0a);\nco0a_s = 2 * co0a - 1 - blep(co0a, co0a_dt);\n\nco0b_dt = min(0.45, ch_f0 * (1/dtr) / sr);\nco0b = co0b + co0b_dt;\nco0b = co0b - floor(co0b);\nco0b_s = 2 * co0b - 1 - blep(co0b, co0b_dt);\n\nco0c_dt = min(0.45, ch_f0 * 1 / sr);\nco0c = co0c + co0c_dt;\nco0c = co0c - floor(co0c);\nco0c_s = 2 * co0c - 1 - blep(co0c, co0c_dt);\n\nco1a_dt = min(0.45, ch_f1 * dtr / sr);\nco1a = co1a + co1a_dt;\nco1a = co1a - floor(co1a);\nco1a_s = 2 * co1a - 1 - blep(co1a, co1a_dt);\n\nco1b_dt = min(0.45, ch_f1 * (1/dtr) / sr);\nco1b = co1b + co1b_dt;\nco1b = co1b - floor(co1b);\nco1b_s = 2 * co1b - 1 - blep(co1b, co1b_dt);\n\nco1c_dt = min(0.45, ch_f1 * 1 / sr);\nco1c = co1c + co1c_dt;\nco1c = co1c - floor(co1c);\nco1c_s = 2 * co1c - 1 - blep(co1c, co1c_dt);\n\nco2a_dt = min(0.45, ch_f2 * dtr / sr);\nco2a = co2a + co2a_dt;\nco2a = co2a - floor(co2a);\nco2a_s = 2 * co2a - 1 - blep(co2a, co2a_dt);\n\nco2b_dt = min(0.45, ch_f2 * (1/dtr) / sr);\nco2b = co2b + co2b_dt;\nco2b = co2b - floor(co2b);\nco2b_s = 2 * co2b - 1 - blep(co2b, co2b_dt);\n\nco2c_dt = min(0.45, ch_f2 * 1 / sr);\nco2c = co2c + co2c_dt;\nco2c = co2c - floor(co2c);\nco2c_s = 2 * co2c - 1 - blep(co2c, co2c_dt);\n\nco3a_dt = min(0.45, ch_f3 * dtr / sr);\nco3a = co3a + co3a_dt;\nco3a = co3a - floor(co3a);\nco3a_s = 2 * co3a - 1 - blep(co3a, co3a_dt);\n\nco3b_dt = min(0.45, ch_f3 * (1/dtr) / sr);\nco3b = co3b + co3b_dt;\nco3b = co3b - floor(co3b);\nco3b_s = 2 * co3b - 1 - blep(co3b, co3b_dt);\n\nco3c_dt = min(0.45, ch_f3 * 1 / sr);\nco3c = co3c + co3c_dt;\nco3c = co3c - floor(co3c);\nco3c_s = 2 * co3c - 1 - blep(co3c, co3c_dt);\n\nco4a_dt = min(0.45, ch_f4 * dtr / sr);\nco4a = co4a + co4a_dt;\nco4a = co4a - floor(co4a);\nco4a_s = 2 * co4a - 1 - blep(co4a, co4a_dt);\n\nco4b_dt = min(0.45, ch_f4 * (1/dtr) / sr);\nco4b = co4b + co4b_dt;\nco4b = co4b - floor(co4b);\nco4b_s = 2 * co4b - 1 - blep(co4b, co4b_dt);\n\nco4c_dt = min(0.45, ch_f4 * 1 / sr);\nco4c = co4c + co4c_dt;\nco4c = co4c - floor(co4c);\nco4c_s = 2 * co4c - 1 - blep(co4c, co4c_dt);\n\n// voicing: voices 2-5 can be silent; fewer voices = a bit louder each (5 voices = a bit softer)\nchv = pow(4 / (1 + ch_g1 + ch_g2 + ch_g3 + ch_g4), 0.6);\nchC = (co0c_s + co1c_s * ch_g1 + co2c_s * ch_g2 + co3c_s * ch_g3 + co4c_s * ch_g4) * chv;\n// Voices: 1 osc = centre saw only, 2 osc = left/right detuned pair, 3 osc = all\nwab = (p_cvoices > 0.5) ? 1 : 0;\nwc = (p_cvoices < 0.5) ? 1.7 : ((p_cvoices > 1.5) ? 0.7 : 0);\nchL0 = ((co0a_s + co1a_s * ch_g1 + co2a_s * ch_g2 + co3a_s * ch_g3 + co4a_s * ch_g4) * chv * wab + chC * wc) * 0.16;\nchR0 = ((co0b_s + co1b_s * ch_g1 + co2b_s * ch_g2 + co3b_s * ch_g3 + co4b_s * ch_g4) * chv * wab + chC * wc) * 0.16;\nchM = (chL0 + chR0) * 0.5;\nchS = (chL0 - chR0) * 0.5 * p_cwidth * 0.01;\nchL = chM + chS;\nchR = chM - chS;\nlbars = (p_lrate < 0.5) ? 0.5 : (p_lrate < 1.5) ? 1 : (p_lrate < 2.5) ? 2 : (p_lrate < 3.5) ? 4 : (p_lrate < 4.5) ? 8 : 16;\nlph = beats / (4 * lbars);\nlph = lph - floor(lph);\nshn = noise() * 0.5 + 0.5;\nc_sh = (lph < c_lfoprev) ? shn : c_sh;\nc_lfoprev = lph;\nlfo = (p_lshape < 0.5) ? (1 - abs(2 * lph - 1)) : (p_lshape < 1.5) ? (0.5 - 0.5 * cos(twopi * lph)) : (p_lshape < 2.5) ? lph : c_sh;\nfc_target = log2(max(20, p_cutoff)) + p_ldepth * lfo;\nfc_sm = fc_sm + (fc_target - fc_sm) * (1 - exp(-1 / (0.006 * sr)));\n// filter envelope: each stab opens the filter and closes faster than the amp (dub pluck)\nfenv = exp(-ct * 4.6 / max(0.001, p_sdec * 0.001 * p_fdec * 0.01));\ncf = clamp(pow(2, fc_sm + p_famt * fenv * (0.5 + 0.5 * ch_lv)), 20, sr * 0.45);\ncg = tan(pi * cf / sr);\nck = 2 - 3.3 * p_res;\ncdL = tanh(chL * p_cdrive);\ncdR = tanh(chR * p_cdrive);\n\nfl_a1 = 1/(1+cg*(cg+1.4));\nfl_a2 = cg*fl_a1;\nfl_a3 = cg*fl_a2;\nfl_v3 = cdL - fl_b;\nfl_v1 = fl_a1*fl_a + fl_a2*fl_v3;\nfl_v2 = fl_b + fl_a2*fl_a + fl_a3*fl_v3;\nfl_a = 2*fl_v1 - fl_a;\nfl_b = 2*fl_v2 - fl_b;\nfl_lp = fl_v2;\nfl_bp = fl_v1;\nfl_hp = cdL - 1.4*fl_v1 - fl_v2;\n\nfr_a1 = 1/(1+cg*(cg+1.4));\nfr_a2 = cg*fr_a1;\nfr_a3 = cg*fr_a2;\nfr_v3 = cdR - fr_b;\nfr_v1 = fr_a1*fr_a + fr_a2*fr_v3;\nfr_v2 = fr_b + fr_a2*fr_a + fr_a3*fr_v3;\nfr_a = 2*fr_v1 - fr_a;\nfr_b = 2*fr_v2 - fr_b;\nfr_lp = fr_v2;\nfr_bp = fr_v1;\nfr_hp = cdR - 1.4*fr_v1 - fr_v2;\nglinL = (p_cslope > 0.5) ? fl_lp : cdL;\nglinR = (p_cslope > 0.5) ? fr_lp : cdR;\n\ngl_a1 = 1/(1+cg*(cg+ck));\ngl_a2 = cg*gl_a1;\ngl_a3 = cg*gl_a2;\ngl_v3 = glinL - gl_b;\ngl_v1 = gl_a1*gl_a + gl_a2*gl_v3;\ngl_v2 = gl_b + gl_a2*gl_a + gl_a3*gl_v3;\ngl_a = 2*gl_v1 - gl_a;\ngl_b = 2*gl_v2 - gl_b;\ngl_lp = gl_v2;\ngl_bp = gl_v1;\ngl_hp = glinL - ck*gl_v1 - gl_v2;\n\ngr_a1 = 1/(1+cg*(cg+ck));\ngr_a2 = cg*gr_a1;\ngr_a3 = cg*gr_a2;\ngr_v3 = glinR - gr_b;\ngr_v1 = gr_a1*gr_a + gr_a2*gr_v3;\ngr_v2 = gr_b + gr_a2*gr_a + gr_a3*gr_v3;\ngr_a = 2*gr_v1 - gr_a;\ngr_b = 2*gr_v2 - gr_b;\ngr_lp = gr_v2;\ngr_bp = gr_v1;\ngr_hp = glinR - ck*gr_v1 - gr_v2;\n\nchordL = tanh(gl_lp * cenv * 1.5) * dk_g * 1.6;\nchordR = tanh(gr_lp * cenv * 1.5) * dk_g * 1.6;\n\n// ---------------------------------------------------------------- hats\nhm_ph0 = hm_ph0 + 317.0 * p_hpitch / sr; hm_ph0 = hm_ph0 - floor(hm_ph0);\nhm_ph1 = hm_ph1 + 465.3 * p_hpitch / sr; hm_ph1 = hm_ph1 - floor(hm_ph1);\nhm_ph2 = hm_ph2 + 571.9 * p_hpitch / sr; hm_ph2 = hm_ph2 - floor(hm_ph2);\nhm_ph3 = hm_ph3 + 703.2 * p_hpitch / sr; hm_ph3 = hm_ph3 - floor(hm_ph3);\nhm_ph4 = hm_ph4 + 841.7 * p_hpitch / sr; hm_ph4 = hm_ph4 - floor(hm_ph4);\nhm_ph5 = hm_ph5 + 1077.4 * p_hpitch / sr; hm_ph5 = hm_ph5 - floor(hm_ph5);\nmetal = ((hm_ph0 < 0.5) ? 1 : -1) + ((hm_ph1 < 0.5) ? 1 : -1) + ((hm_ph2 < 0.5) ? 1 : -1) + ((hm_ph3 < 0.5) ? 1 : -1) + ((hm_ph4 < 0.5) ? 1 : -1) + ((hm_ph5 < 0.5) ? 1 : -1);\nhsrc = metal * p_hmetal * 0.01 + noise() * 0.7;\nhg = tan(pi * min(p_htone, sr * 0.45) / sr);\n\nhh_a1 = 1/(1+hg*(hg+0.9));\nhh_a2 = hg*hh_a1;\nhh_a3 = hg*hh_a2;\nhh_v3 = hsrc - hh_b;\nhh_v1 = hh_a1*hh_a + hh_a2*hh_v3;\nhh_v2 = hh_b + hh_a2*hh_a + hh_a3*hh_v3;\nhh_a = 2*hh_v1 - hh_a;\nhh_b = 2*hh_v2 - hh_b;\nhh_lp = hh_v2;\nhh_bp = hh_v1;\nhh_hp = hsrc - 0.9*hh_v1 - hh_v2;\nhbg = tan(pi * min(p_hsiz, sr * 0.45) / sr);\n\nhz_a1 = 1/(1+hbg*(hbg+0.6));\nhz_a2 = hbg*hz_a1;\nhz_a3 = hbg*hz_a2;\nhz_v3 = hsrc - hz_b;\nhz_v1 = hz_a1*hz_a + hz_a2*hz_v3;\nhz_v2 = hz_b + hz_a2*hz_a + hz_a3*hz_v3;\nhz_a = 2*hz_v1 - hz_a;\nhz_b = 2*hz_v2 - hz_b;\nhz_lp = hz_v2;\nhz_bp = hz_v1;\nhz_hp = hsrc - 0.6*hz_v1 - hz_v2;\n\not = oh_t / sr;\ncl_tt = cl_t / sr;\nhatt = max(0.00002, p_hatt * 0.001);\noh_cks = oh_cks + (oh_ck - oh_cks) * (1 - exp(-1 / (0.003 * sr)));\nohs = (hh_hp * 0.8 + hz_bp * 0.6) * exp(-ot * 4.6 / (p_odec * 0.001)) * min(1, ot / hatt) * p_olvl * oh_v * oh_cks;\nchs = (hh_hp * 0.5 + hz_bp * 0.9) * exp(-cl_tt * 4.6 / (p_cdec * 0.001)) * min(1, cl_tt / hatt) * p_clvl * cl_v;\noh_t = min(oh_t + 1, 1000000000);\ncl_t = min(cl_t + 1, 1000000000);\nhpre = ohs + chs;\nhdm = clamp((p_hdrv - 1) / 3, 0, 1);\nhats = (hpre * (1 - hdm) + tanh(hpre * p_hdrv) / sqrt(p_hdrv) * hdm) * hd_g * 2.8;\n\n// ---------------------------------------------------------------- hiss\nhcf = (p_hcol < 0.5) ? 3500 : (p_hcol < 1.5) ? 2500 : 1200;\nhig = tan(pi * min(hcf, sr * 0.45) / sr);\nhik = (p_hcol < 0.5) ? 1.2 : (p_hcol < 1.5) ? 1.0 : 1.2;\nhnl = noise();\nhnr = noise();\n\nhl_a1 = 1/(1+hig*(hig+hik));\nhl_a2 = hig*hl_a1;\nhl_a3 = hig*hl_a2;\nhl_v3 = hnl - hl_b;\nhl_v1 = hl_a1*hl_a + hl_a2*hl_v3;\nhl_v2 = hl_b + hl_a2*hl_a + hl_a3*hl_v3;\nhl_a = 2*hl_v1 - hl_a;\nhl_b = 2*hl_v2 - hl_b;\nhl_lp = hl_v2;\nhl_bp = hl_v1;\nhl_hp = hnl - hik*hl_v1 - hl_v2;\n\nhr_a1 = 1/(1+hig*(hig+hik));\nhr_a2 = hig*hr_a1;\nhr_a3 = hig*hr_a2;\nhr_v3 = hnr - hr_b;\nhr_v1 = hr_a1*hr_a + hr_a2*hr_v3;\nhr_v2 = hr_b + hr_a2*hr_a + hr_a3*hr_v3;\nhr_a = 2*hr_v1 - hr_a;\nhr_b = 2*hr_v2 - hr_b;\nhr_lp = hr_v2;\nhr_bp = hr_v1;\nhr_hp = hnr - hik*hr_v1 - hr_v2;\n\nhiL = (p_hcol < 0.5) ? hl_hp : (p_hcol < 1.5) ? hl_bp * 2.6 : hl_lp * 4.0;\nhiR = (p_hcol < 0.5) ? hr_hp : (p_hcol < 1.5) ? hr_bp * 2.6 : hr_lp * 4.0;\nhmot = (p_hmot < 0.5) ? 1 : (p_hmot < 1.5) ? dbtoa(3 * sin(twopi * beats / (4 * p_hbr))) : (p_hmot < 2.5) ? pu_g : 1;\ncrn1 = noise() * 0.5 + 0.5;\ncrn2 = noise() * 0.5 + 0.5;\ncrn3 = noise();\ncr_trig = (p_hmot > 2.5) && (crn1 < (6 / sr));\ncr_a = cr_trig ? (0.3 + 0.7 * crn2) : cr_a;\ncr_s = cr_trig ? ((crn3 > 0) ? 1 : -1) : cr_s;\ncrk = cr_a * cr_s * 6;\ncr_a = cr_a * 0.8;\nhgain = dbgain(p_hiss) * (1 - p_m6);\nhissL = (hiL * hmot + crk) * hgain;\nhissR = (hiR * hmot - crk * 0.7) * hgain;\n\n// ---------------------------------------------------------------- echo (tempo-synced ping-pong, filtered feedback)\neb = (p_etime < 0.5) ? (1/6) : (p_etime < 1.5) ? 0.25 : (p_etime < 2.5) ? (1/3) : (p_etime < 3.5) ? 0.375 : (p_etime < 4.5) ? 0.5 : (p_etime < 5.5) ? (2/3) : (p_etime < 6.5) ? 0.75 : (p_etime < 7.5) ? 1 : (p_etime < 8.5) ? (4/3) : (p_etime < 9.5) ? 1.5 : 2;\nec_tgt = clamp(eb * spb, 1, 390000);\nec_t = ec_t + (ec_tgt - ec_t) * (1 - exp(-1 / (0.08 * sr)));\nec_wow = ec_wow + p_ewrate / sr;\nec_wow = ec_wow - floor(ec_wow);\nec_rt = clamp(ec_t * (1 + p_ewow * 0.00006 * sin(twopi * ec_wow)), 1, 399000);\nerL = ec_dl.read(ec_rt);\nerR = ec_dr.read(ec_rt);\nelc = 1 - exp(-twopi * p_elc / sr);\nehc = 1 - exp(-twopi * min(p_ehc, sr * 0.45) / sr);\nec_hl = ec_hl + (erL - ec_hl) * elc;\nec_hr = ec_hr + (erR - ec_hr) * elc;\nec_ll = ec_ll + ((erL - ec_hl) - ec_ll) * ehc;\nec_lr = ec_lr + ((erR - ec_hr) - ec_lr) * ehc;\nth_g = th_g + (p_throw - th_g) * (1 - exp(-1 / (0.03 * sr)));\nefb0 = p_fb * 0.01;\nefb = efb0 + (max(efb0, 0.86) - efb0) * th_g;\nein = (chordL + chordR) * 0.5 * (1 + 1.5 * th_g) + (ohs * 0.12 + chs * 0.05) * p_ehat * 0.01 * hd_g * (1 + 8 * th_g) + kick * 0.35 * th_g;\nedv = max(0.5, p_edrv);\nepp = p_epp * 0.01;\nec_dl.write(tanh((ein + ec_lr * efb) * edv) / edv);\nec_dr.write(tanh((ec_ll * efb + ein * (1 - epp)) * edv) / edv);\nechoL = erL;\nechoR = erR;\n\n// ---------------------------------------------------------------- room (8-line FDN)\nrin = (chordL + chordR) * 0.15 + (echoL + echoR) * 0.25 + (ohs * 0.35 + chs * 0.1) * p_hroom * 0.01 + kick * p_kroom * 0.005;\nrm_pre.write(rin);\nrpre = rm_pre.read(max(1, p_pred * 0.001 * sr));\nrm_lc = rm_lc + (rpre - rm_lc) * (1 - exp(-twopi * p_rlc / sr));\nrinf0 = (rpre - rm_lc) * 0.35;\nap_s = sr / 48000;\napk = p_rdiff * 0.01;\nap_o0 = ap_d0.read(min(2000, 142 * ap_s));\nap_w0 = rinf0 + 0.72 * apk * ap_o0;\nap_y0 = ap_o0 - 0.72 * apk * ap_w0;\nap_d0.write(ap_w0);\nap_o1 = ap_d1.read(min(2000, 107 * ap_s));\nap_w1 = ap_y0 + 0.72 * apk * ap_o1;\nap_y1 = ap_o1 - 0.72 * apk * ap_w1;\nap_d1.write(ap_w1);\nap_o2 = ap_d2.read(min(2000, 379 * ap_s));\nap_w2 = ap_y1 + 0.66 * apk * ap_o2;\nap_y2 = ap_o2 - 0.66 * apk * ap_w2;\nap_d2.write(ap_w2);\nap_o3 = ap_d3.read(min(2000, 277 * ap_s));\nap_w3 = ap_y2 + 0.66 * apk * ap_o3;\nap_y3 = ap_o3 - 0.66 * apk * ap_w3;\nap_d3.write(ap_w3);\nrinf = ap_y3;\nrm_mph = rm_mph + 0.43 / sr;\nrm_mph = rm_mph - floor(rm_mph);\nrmod0 = 1 + p_rmod * 0.000044 * sin(twopi * rm_mph);\nrmod3 = 1 + p_rmod * 0.000044 * cos(twopi * rm_mph);\n\nrdamp = 1 - exp(-twopi * min(p_rlp, sr * 0.45) / sr);\nrsc = sr / 48000 * p_rsize;\nrl0 = min(19000, 1433 * rsc * rmod0);\nry0 = rm_d0.read(rl0);\nrm_z0 = rm_z0 + (ry0 - rm_z0) * rdamp;\nrv0 = rm_z0 * pow(10, -3 * rl0 / (p_rdec * sr));\nrl1 = min(19000, 1601 * rsc);\nry1 = rm_d1.read(rl1);\nrm_z1 = rm_z1 + (ry1 - rm_z1) * rdamp;\nrv1 = rm_z1 * pow(10, -3 * rl1 / (p_rdec * sr));\nrl2 = min(19000, 1867 * rsc);\nry2 = rm_d2.read(rl2);\nrm_z2 = rm_z2 + (ry2 - rm_z2) * rdamp;\nrv2 = rm_z2 * pow(10, -3 * rl2 / (p_rdec * sr));\nrl3 = min(19000, 2053 * rsc * rmod3);\nry3 = rm_d3.read(rl3);\nrm_z3 = rm_z3 + (ry3 - rm_z3) * rdamp;\nrv3 = rm_z3 * pow(10, -3 * rl3 / (p_rdec * sr));\nrl4 = min(19000, 2311 * rsc);\nry4 = rm_d4.read(rl4);\nrm_z4 = rm_z4 + (ry4 - rm_z4) * rdamp;\nrv4 = rm_z4 * pow(10, -3 * rl4 / (p_rdec * sr));\nrl5 = min(19000, 2539 * rsc);\nry5 = rm_d5.read(rl5);\nrm_z5 = rm_z5 + (ry5 - rm_z5) * rdamp;\nrv5 = rm_z5 * pow(10, -3 * rl5 / (p_rdec * sr));\nrl6 = min(19000, 2803 * rsc);\nry6 = rm_d6.read(rl6);\nrm_z6 = rm_z6 + (ry6 - rm_z6) * rdamp;\nrv6 = rm_z6 * pow(10, -3 * rl6 / (p_rdec * sr));\nrl7 = min(19000, 3089 * rsc);\nry7 = rm_d7.read(rl7);\nrm_z7 = rm_z7 + (ry7 - rm_z7) * rdamp;\nrv7 = rm_z7 * pow(10, -3 * rl7 / (p_rdec * sr));\n\nha0 = rv0 + rv1; ha1 = rv0 - rv1; ha2 = rv2 + rv3; ha3 = rv2 - rv3;\nha4 = rv4 + rv5; ha5 = rv4 - rv5; ha6 = rv6 + rv7; ha7 = rv6 - rv7;\nhb0 = ha0 + ha2; hb2 = ha0 - ha2; hb1 = ha1 + ha3; hb3 = ha1 - ha3;\nhb4 = ha4 + ha6; hb6 = ha4 - ha6; hb5 = ha5 + ha7; hb7 = ha5 - ha7;\nhc0 = (hb0 + hb4) * 0.353553; hc4 = (hb0 - hb4) * 0.353553;\nhc1 = (hb1 + hb5) * 0.353553; hc5 = (hb1 - hb5) * 0.353553;\nhc2 = (hb2 + hb6) * 0.353553; hc6 = (hb2 - hb6) * 0.353553;\nhc3 = (hb3 + hb7) * 0.353553; hc7 = (hb3 - hb7) * 0.353553;\nrm_d0.write(hc0 + rinf);\nrm_d1.write(hc1 - rinf);\nrm_d2.write(hc2 + rinf);\nrm_d3.write(hc3 - rinf);\nrm_d4.write(hc4 + rinf);\nrm_d5.write(hc5 - rinf);\nrm_d6.write(hc6 + rinf);\nrm_d7.write(hc7 - rinf);\n\nroomL = (ry0 + ry2 + ry4 + ry6) * 0.3;\nroomR = (ry1 + ry3 + ry5 + ry7) * 0.3;\n\n// ---------------------------------------------------------------- mix\nmk = kick * dbgain(p_lk);\nms = subsig * dbgain(p_ls);\nmcg = dbgain(p_lc);\nmeg = dbgain(p_le) * dk_g;\nmrg = dbgain(p_lr) * dk_g;\nmh = hats * dbgain(p_lh);\nmixL = mk + ms + chordL * mcg + echoL * meg + roomL * mrg + mh + hissL;\nmixR = mk + ms + chordR * mcg + echoR * meg + roomR * mrg + mh + hissR;\n\n// ---------------------------------------------------------------- master bus\nbhg = tan(pi * 25 / sr);\nblg = tan(pi * min(17000, sr * 0.45) / sr);\n\nbhl_a1 = 1/(1+bhg*(bhg+1.41421));\nbhl_a2 = bhg*bhl_a1;\nbhl_a3 = bhg*bhl_a2;\nbhl_v3 = mixL - bhl_b;\nbhl_v1 = bhl_a1*bhl_a + bhl_a2*bhl_v3;\nbhl_v2 = bhl_b + bhl_a2*bhl_a + bhl_a3*bhl_v3;\nbhl_a = 2*bhl_v1 - bhl_a;\nbhl_b = 2*bhl_v2 - bhl_b;\nbhl_lp = bhl_v2;\nbhl_bp = bhl_v1;\nbhl_hp = mixL - 1.41421*bhl_v1 - bhl_v2;\n\nbhr_a1 = 1/(1+bhg*(bhg+1.41421));\nbhr_a2 = bhg*bhr_a1;\nbhr_a3 = bhg*bhr_a2;\nbhr_v3 = mixR - bhr_b;\nbhr_v1 = bhr_a1*bhr_a + bhr_a2*bhr_v3;\nbhr_v2 = bhr_b + bhr_a2*bhr_a + bhr_a3*bhr_v3;\nbhr_a = 2*bhr_v1 - bhr_a;\nbhr_b = 2*bhr_v2 - bhr_b;\nbhr_lp = bhr_v2;\nbhr_bp = bhr_v1;\nbhr_hp = mixR - 1.41421*bhr_v1 - bhr_v2;\n\nbll_a1 = 1/(1+blg*(blg+1.41421));\nbll_a2 = blg*bll_a1;\nbll_a3 = blg*bll_a2;\nbll_v3 = bhl_hp - bll_b;\nbll_v1 = bll_a1*bll_a + bll_a2*bll_v3;\nbll_v2 = bll_b + bll_a2*bll_a + bll_a3*bll_v3;\nbll_a = 2*bll_v1 - bll_a;\nbll_b = 2*bll_v2 - bll_b;\nbll_lp = bll_v2;\nbll_bp = bll_v1;\nbll_hp = bhl_hp - 1.41421*bll_v1 - bll_v2;\n\nblr_a1 = 1/(1+blg*(blg+1.41421));\nblr_a2 = blg*blr_a1;\nblr_a3 = blg*blr_a2;\nblr_v3 = bhr_hp - blr_b;\nblr_v1 = blr_a1*blr_a + blr_a2*blr_v3;\nblr_v2 = blr_b + blr_a2*blr_a + blr_a3*blr_v3;\nblr_a = 2*blr_v1 - blr_a;\nblr_b = 2*blr_v2 - blr_b;\nblr_lp = blr_v2;\nblr_bp = blr_v1;\nblr_hp = bhr_hp - 1.41421*blr_v1 - blr_v2;\n\nmg = dbtoa(p_master);\ngL = bll_lp * mg;\ngR = blr_lp * mg;\n// glue compressor (stereo linked, dB domain)\nglvl = atodb(max(abs(gL), abs(gR)) + 0.0000001);\ngtgt = (glvl > p_gthr && p_gratio > 1.001) ? (glvl - p_gthr) * (1 - 1 / p_gratio) : 0;\ngatt = 1 - exp(-1 / (max(0.1, p_gatt) * 0.001 * sr));\ngrel = 1 - exp(-1 / (max(1, p_grel) * 0.001 * sr));\ngl_gr = gl_gr + (gtgt - gl_gr) * ((gtgt > gl_gr) ? gatt : grel);\ngg = dbtoa(p_gmake - gl_gr);\ngL = gL * gg;\ngR = gR * gg;\n// tilt EQ, pivot 800 Hz\ntcoef = 1 - exp(-twopi * 800 / sr);\nhi_tl = hi_tl + (gL - hi_tl) * tcoef;\nhi_tr = hi_tr + (gR - hi_tr) * tcoef;\ntlo = dbtoa(-p_tilt * 0.5);\nthi = dbtoa(p_tilt * 0.5);\ngL = hi_tl * tlo + (gL - hi_tl) * thi;\ngR = hi_tr * tlo + (gR - hi_tr) * thi;\n// saturation\nsat = p_sat * 0.01;\nsdrv = 1 + 2 * sat;\ngL = (1 - sat) * gL + sat * tanh(gL * sdrv) / sdrv * 1.6;\ngR = (1 - sat) * gR + sat * tanh(gR * sdrv) / sdrv * 1.6;\n// width (M/S)\nwm = (gL + gR) * 0.5;\nws = (gL - gR) * 0.5 * p_width * 0.01;\ngL = wm + ws;\ngR = wm - ws;\n// look-ahead limiter (1.5 ms)\nla = clamp(floor(0.0015 * sr), 1, 580);\nceilg = dbtoa(p_ceil);\nlpk = max(abs(gL), abs(gR));\nlneed = (p_limit > 0.5 && lpk > ceilg) ? ceilg / lpk : 1;\npoke(li_buf, lneed, c_lidx, 0);\nc_lidx = c_lidx + 1;\nif (c_lidx > la) {\n\tc_lidx = 0;\n}\nlmin = 1;\nfor (j = 0; j <= la; j += 1) {\n\tlmin = min(lmin, peek(li_buf, j, 0));\n}\nlatt = 1 - exp(-5 / la);\nlrel = 1 - exp(-1 / (0.08 * sr));\nli_env = li_env + (lmin - li_env) * ((lmin < li_env) ? latt : lrel);\ndL = li_dl.read(la);\ndR = li_dr.read(la);\nli_dl.write(gL);\nli_dr.write(gR);\noL = dL * li_env;\noR = dR * li_env;\nif (p_limit > 0.5) {\n\toL = clamp(oL, -ceilg, ceilg);\n\toR = clamp(oR, -ceilg, ceilg);\n}\n\n// ---------------------------------------------------------------- meters (output taps only)\nmono = (oL + oR) * 0.5;\nxg1 = tan(pi * 100 / sr);\nxg2 = tan(pi * 800 / sr);\nxg3 = tan(pi * 5000 / sr);\n\nxa_a1 = 1/(1+xg1*(xg1+1.41421));\nxa_a2 = xg1*xa_a1;\nxa_a3 = xg1*xa_a2;\nxa_v3 = mono - xa_b;\nxa_v1 = xa_a1*xa_a + xa_a2*xa_v3;\nxa_v2 = xa_b + xa_a2*xa_a + xa_a3*xa_v3;\nxa_a = 2*xa_v1 - xa_a;\nxa_b = 2*xa_v2 - xa_b;\nxa_lp = xa_v2;\nxa_bp = xa_v1;\nxa_hp = mono - 1.41421*xa_v1 - xa_v2;\n\nxb_a1 = 1/(1+xg1*(xg1+1.41421));\nxb_a2 = xg1*xb_a1;\nxb_a3 = xg1*xb_a2;\nxb_v3 = xa_lp - xb_b;\nxb_v1 = xb_a1*xb_a + xb_a2*xb_v3;\nxb_v2 = xb_b + xb_a2*xb_a + xb_a3*xb_v3;\nxb_a = 2*xb_v1 - xb_a;\nxb_b = 2*xb_v2 - xb_b;\nxb_lp = xb_v2;\nxb_bp = xb_v1;\nxb_hp = xa_lp - 1.41421*xb_v1 - xb_v2;\n\nxc_a1 = 1/(1+xg1*(xg1+1.41421));\nxc_a2 = xg1*xc_a1;\nxc_a3 = xg1*xc_a2;\nxc_v3 = xa_hp - xc_b;\nxc_v1 = xc_a1*xc_a + xc_a2*xc_v3;\nxc_v2 = xc_b + xc_a2*xc_a + xc_a3*xc_v3;\nxc_a = 2*xc_v1 - xc_a;\nxc_b = 2*xc_v2 - xc_b;\nxc_lp = xc_v2;\nxc_bp = xc_v1;\nxc_hp = xa_hp - 1.41421*xc_v1 - xc_v2;\n\nxd_a1 = 1/(1+xg2*(xg2+1.41421));\nxd_a2 = xg2*xd_a1;\nxd_a3 = xg2*xd_a2;\nxd_v3 = xc_hp - xd_b;\nxd_v1 = xd_a1*xd_a + xd_a2*xd_v3;\nxd_v2 = xd_b + xd_a2*xd_a + xd_a3*xd_v3;\nxd_a = 2*xd_v1 - xd_a;\nxd_b = 2*xd_v2 - xd_b;\nxd_lp = xd_v2;\nxd_bp = xd_v1;\nxd_hp = xc_hp - 1.41421*xd_v1 - xd_v2;\n\nxe_a1 = 1/(1+xg2*(xg2+1.41421));\nxe_a2 = xg2*xe_a1;\nxe_a3 = xg2*xe_a2;\nxe_v3 = xd_lp - xe_b;\nxe_v1 = xe_a1*xe_a + xe_a2*xe_v3;\nxe_v2 = xe_b + xe_a2*xe_a + xe_a3*xe_v3;\nxe_a = 2*xe_v1 - xe_a;\nxe_b = 2*xe_v2 - xe_b;\nxe_lp = xe_v2;\nxe_bp = xe_v1;\nxe_hp = xd_lp - 1.41421*xe_v1 - xe_v2;\n\nxf_a1 = 1/(1+xg2*(xg2+1.41421));\nxf_a2 = xg2*xf_a1;\nxf_a3 = xg2*xf_a2;\nxf_v3 = xd_hp - xf_b;\nxf_v1 = xf_a1*xf_a + xf_a2*xf_v3;\nxf_v2 = xf_b + xf_a2*xf_a + xf_a3*xf_v3;\nxf_a = 2*xf_v1 - xf_a;\nxf_b = 2*xf_v2 - xf_b;\nxf_lp = xf_v2;\nxf_bp = xf_v1;\nxf_hp = xd_hp - 1.41421*xf_v1 - xf_v2;\n\nxh_a1 = 1/(1+xg3*(xg3+1.41421));\nxh_a2 = xg3*xh_a1;\nxh_a3 = xg3*xh_a2;\nxh_v3 = xf_hp - xh_b;\nxh_v1 = xh_a1*xh_a + xh_a2*xh_v3;\nxh_v2 = xh_b + xh_a2*xh_a + xh_a3*xh_v3;\nxh_a = 2*xh_v1 - xh_a;\nxh_b = 2*xh_v2 - xh_b;\nxh_lp = xh_v2;\nxh_bp = xh_v1;\nxh_hp = xf_hp - 1.41421*xh_v1 - xh_v2;\n\nxi_a1 = 1/(1+xg3*(xg3+1.41421));\nxi_a2 = xg3*xi_a1;\nxi_a3 = xg3*xi_a2;\nxi_v3 = xh_lp - xi_b;\nxi_v1 = xi_a1*xi_a + xi_a2*xi_v3;\nxi_v2 = xi_b + xi_a2*xi_a + xi_a3*xi_v3;\nxi_a = 2*xi_v1 - xi_a;\nxi_b = 2*xi_v2 - xi_b;\nxi_lp = xi_v2;\nxi_bp = xi_v1;\nxi_hp = xh_lp - 1.41421*xi_v1 - xi_v2;\n\nxj_a1 = 1/(1+xg3*(xg3+1.41421));\nxj_a2 = xg3*xj_a1;\nxj_a3 = xg3*xj_a2;\nxj_v3 = xh_hp - xj_b;\nxj_v1 = xj_a1*xj_a + xj_a2*xj_v3;\nxj_v2 = xj_b + xj_a2*xj_a + xj_a3*xj_v3;\nxj_a = 2*xj_v1 - xj_a;\nxj_b = 2*xj_v2 - xj_b;\nxj_lp = xj_v2;\nxj_bp = xj_v1;\nxj_hp = xh_hp - 1.41421*xj_v1 - xj_v2;\n\nxrel = exp(-1 / (0.3 * sr));\nxb_e0 = max(abs(xb_lp), xb_e0 * xrel);\nxb_e1 = max(abs(xe_lp), xb_e1 * xrel);\nxb_e2 = max(abs(xi_lp), xb_e2 * xrel);\nxb_e3 = max(abs(xj_hp), xb_e3 * xrel);\n// peak with 1 s hold\nlvl_pk = max(abs(oL), abs(oR));\nif (lvl_pk >= pk_hold) {\n\tpk_hold = lvl_pk;\n\tpk_cnt = sr;\n} else if (pk_cnt > 0) {\n\tpk_cnt = pk_cnt - 1;\n} else {\n\tpk_hold = pk_hold * exp(-1 / (0.4 * sr));\n}\n// LUFS short-term (3 s, K-weighted, BS.1770)\nkK1 = tan(pi * 1681.974450955533 / sr);\nkVh = pow(10, 3.999843853973347 / 20);\nkVb = pow(kVh, 0.4996667741545416);\nkQ1 = 0.7071752369554196;\nka0 = 1 + kK1 / kQ1 + kK1 * kK1;\nkb0 = (kVh + kVb * kK1 / kQ1 + kK1 * kK1) / ka0;\nkb1 = 2 * (kK1 * kK1 - kVh) / ka0;\nkb2 = (kVh - kVb * kK1 / kQ1 + kK1 * kK1) / ka0;\nka1 = 2 * (kK1 * kK1 - 1) / ka0;\nka2 = (1 - kK1 / kQ1 + kK1 * kK1) / ka0;\nkK2 = tan(pi * 38.13547087602444 / sr);\nkQ2 = 0.5003270373238773;\nkd2 = 1 + kK2 / kQ2 + kK2 * kK2;\nkc1 = 2 * (kK2 * kK2 - 1) / kd2;\nkc2 = (1 - kK2 / kQ2 + kK2 * kK2) / kd2;\n\nkwl1_y = kb0*oL + kb1*kwl1_x1 + kb2*kwl1_x2 - ka1*kwl1_y1 - ka2*kwl1_y2;\nkwl1_x2 = kwl1_x1; kwl1_x1 = oL;\nkwl1_y2 = kwl1_y1; kwl1_y1 = kwl1_y;\n\nkwr1_y = kb0*oR + kb1*kwr1_x1 + kb2*kwr1_x2 - ka1*kwr1_y1 - ka2*kwr1_y2;\nkwr1_x2 = kwr1_x1; kwr1_x1 = oR;\nkwr1_y2 = kwr1_y1; kwr1_y1 = kwr1_y;\n\nkwl2_y = 1*kwl1_y + -2*kwl2_x1 + 1*kwl2_x2 - kc1*kwl2_y1 - kc2*kwl2_y2;\nkwl2_x2 = kwl2_x1; kwl2_x1 = kwl1_y;\nkwl2_y2 = kwl2_y1; kwl2_y1 = kwl2_y;\n\nkwr2_y = 1*kwr1_y + -2*kwr2_x1 + 1*kwr2_x2 - kc1*kwr2_y1 - kc2*kwr2_y2;\nkwr2_x2 = kwr2_x1; kwr2_x1 = kwr1_y;\nkwr2_y2 = kwr2_y1; kwr2_y1 = kwr2_y;\n\nlu_bsum = lu_bsum + kwl2_y * kwl2_y + kwr2_y * kwr2_y;\nlu_bcnt = lu_bcnt + 1;\nlu_blen = floor(sr * 0.1);\nif (lu_bcnt >= lu_blen) {\n\tpoke(lu_ring, lu_bsum / lu_blen, lu_idx, 0);\n\tlu_idx = lu_idx + 1;\n\tif (lu_idx >= 30) {\n\t\tlu_idx = 0;\n\t}\n\tlu_bsum = 0;\n\tlu_bcnt = 0;\n\tlu_tot = 0;\n\tfor (j = 0; j < 30; j += 1) {\n\t\tlu_tot = lu_tot + peek(lu_ring, j, 0);\n\t}\n\tlu_val = max(-70, -0.691 + 10 * log10(lu_tot / 30 + 0.0000000001));\n}\n\nout1 = oL * (1 - p_stems);\nout2 = oR * (1 - p_stems);\nout3 = (oL - oR) * 0.7071;\nout4 = (oL + oR) * 0.7071;\nout5 = mono;\nout6 = xb_e0;\nout7 = xb_e1;\nout8 = xb_e2;\nout9 = xb_e3;\nout10 = gl_gr - atodb(max(0.000001, li_env));\nout11 = lu_val;\nout12 = pk_hold;\nout13 = playing ? pos16 : -1;\nout14 = kenv * (kk_t < sr * 2);\n// separate outputs (post level + mute, pre master bus)\nout15 = mk;\nout16 = mk;\nout17 = ms;\nout18 = ms;\nout19 = chordL * mcg;\nout20 = chordR * mcg;\nout21 = echoL * meg + roomL * mrg;\nout22 = echoR * meg + roomR * mrg;\nout23 = mh;\nout24 = mh;\nout25 = hissL;\nout26 = hissR;\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "numinlets": 2,
         "numoutlets": 26,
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
       },
       {
        "box": {
         "id": "obj-32",
         "maxclass": "newobj",
         "text": "out 23",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1340.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-33",
         "maxclass": "newobj",
         "text": "out 24",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1400.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-34",
         "maxclass": "newobj",
         "text": "out 25",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1460.0,
          780.0,
          40.0,
          22.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-35",
         "maxclass": "newobj",
         "text": "out 26",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          1520.0,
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
       },
       {
        "patchline": {
         "source": [
          "obj-1",
          22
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
          "obj-1",
          23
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
          "obj-1",
          24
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
          "obj-1",
          25
         ],
         "destination": [
          "obj-35",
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
     "text": "plugout~ 1 2 3 4 5 6 7 8 9 10 11 12 13 14",
     "numinlets": 14,
     "numoutlets": 0,
     "outlettype": [],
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
     "text": "phasor~ 4n @lock 1",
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
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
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
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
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
     "text": "metro 10",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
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
     "text": "change",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "int",
      "int"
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
     "text": "prepend p_play",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "text": "change",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "int",
      "int"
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
     "text": "prepend p_spb",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "maxclass": "comment",
     "text": "NACHTBUS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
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
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v2.11.0",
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
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "num_lines_patching": 7,
     "num_lines_presentation": 7,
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
      60,
      64,
      96
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      27.0,
      64.0,
      88.0
     ],
     "varname": "pagetab",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Page",
       "parameter_shortname": "Page",
       "parameter_type": 2,
       "parameter_enum": [
        "SEQ",
        "KICK",
        "SUB",
        "CHORD",
        "HATS",
        "FX",
        "MASTER"
       ],
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_invisible": 1
      }
     },
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js nb_engine.js",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "text": "prepend page",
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
     "maxclass": "message",
     "text": "ready",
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
     "maxclass": "message",
     "text": "readmutes",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      100,
      80,
      22
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_seq.js",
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
      360,
      100,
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
     "id": "obj-20"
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
      530,
      100,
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
     "id": "obj-21"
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
      700,
      100,
      80,
      22
     ],
     "id": "obj-22"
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
      870,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      119.0,
      64.0,
      20.0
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
     "id": "obj-23"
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
      1040,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      142.0,
      31.0,
      20.0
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
     "id": "obj-24"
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
      1210,
      100,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      37.0,
      142.0,
      31.0,
      20.0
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
     "text": "roll",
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
      140,
      120,
      22
     ],
     "id": "obj-28"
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
      530,
      140,
      80,
      22
     ],
     "id": "obj-29"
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
      140,
      120,
      22
     ],
     "id": "obj-30"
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
      870,
      140,
      80,
      22
     ],
     "id": "obj-31"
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
      1040,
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
     "varname": "lane_mute0",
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
     "id": "obj-32"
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
      1210,
      140,
      120,
      22
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lanemute 0",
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
      6.0,
      26.0,
      19.0
     ],
     "varname": "lane_die0",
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
     "text": "die 0",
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
     "text": "SUB",
     "texton": "SUB",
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
      28.0,
      52.0,
      19.0
     ],
     "varname": "lane_mute1",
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
     "id": "obj-38"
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
     "maxclass": "newobj",
     "text": "prepend lanemute 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      180,
      120,
      22
     ],
     "id": "obj-40"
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
      1210,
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
     "varname": "lane_die1",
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
     "id": "obj-41"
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
      220,
      120,
      22
     ],
     "id": "obj-42"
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
      190,
      220,
      80,
      22
     ],
     "id": "obj-43"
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
      360,
      220,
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
     "varname": "lane_mute2",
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
     "id": "obj-44"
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
      530,
      220,
      120,
      22
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lanemute 2",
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
      220,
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
     "varname": "lane_die2",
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
     "id": "obj-47"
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
      220,
      120,
      22
     ],
     "id": "obj-48"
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
      1210,
      220,
      80,
      22
     ],
     "id": "obj-49"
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
      20,
      260,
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
     "varname": "lane_mute3",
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
     "id": "obj-50"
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
     "text": "prepend lanemute 3",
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
      260,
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
     "varname": "lane_die3",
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
     "id": "obj-53"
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
      260,
      120,
      22
     ],
     "id": "obj-54"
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
      260,
      80,
      22
     ],
     "id": "obj-55"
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
      260,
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
     "varname": "lane_mute4",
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
     "id": "obj-56"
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
      260,
      120,
      22
     ],
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lanemute 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      300,
      120,
      22
     ],
     "id": "obj-58"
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
      300,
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
     "varname": "lane_die4",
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
     "id": "obj-59"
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
      300,
      120,
      22
     ],
     "id": "obj-60"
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
      530,
      300,
      80,
      22
     ],
     "id": "obj-61"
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
      700,
      300,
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
     "varname": "lane_mute5",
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
     "id": "obj-62"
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
     "maxclass": "newobj",
     "text": "prepend lanemute 5",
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
      1210,
      300,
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
     "varname": "lane_die5",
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
     "id": "obj-65"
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
      340,
      120,
      22
     ],
     "id": "obj-66"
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
      190,
      340,
      80,
      22
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "HISS",
     "texton": "HISS",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      340,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      138.0,
      52.0,
      19.0
     ],
     "varname": "lane_mute6",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mute Hiss",
       "parameter_shortname": "M Hiss",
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
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend mute 6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      340,
      120,
      22
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lanemute 6",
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
      340,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      130.0,
      138.0,
      26.0,
      19.0
     ],
     "varname": "lane_die6",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dice Hiss",
       "parameter_shortname": "D Hiss",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0
      }
     },
     "id": "obj-71"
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
      340,
      120,
      22
     ],
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "die 6",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      340,
      80,
      22
     ],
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
     "id": "obj-74"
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
      380,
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
     "id": "obj-75"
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
      380,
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
     "id": "obj-76"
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
      380,
      120,
      22
     ],
     "id": "obj-77"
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
      380,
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
     "id": "obj-78"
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
      380,
      120,
      22
     ],
     "id": "obj-79"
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
      380,
      80,
      22
     ],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "DUB THROW",
     "texton": "DUB THROW",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      380,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      79.0,
      92.0,
      18.0
     ],
     "varname": "pg0_throw",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Dub Throw",
       "parameter_shortname": "Throw",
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
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_throw",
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
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      118.0,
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
      852.0,
      118.0,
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
     "id": "obj-84"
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
     "text": "js nb_follow.js pg2_sub_note 24 43",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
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
     "maxclass": "message",
     "text": "ready",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      420,
      80,
      22
     ],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      420,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      744.0,
      165.0
     ],
     "background": 1,
     "varname": "pg1_panel",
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
     "hidden": 1,
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KICK",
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
      160.0,
      3.0,
      80.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.925,
      0.357,
      0.314,
      1.0
     ],
     "varname": "pg1_title",
     "hidden": 1,
     "id": "obj-89"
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
      460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      246.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg1_die",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-90"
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
      460,
      120,
      22
     ],
     "id": "obj-91"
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
      360,
      460,
      80,
      22
     ],
     "id": "obj-92"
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
      530,
      460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      277.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg1_back",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-93"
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
      460,
      120,
      22
     ],
     "id": "obj-94"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      460,
      80,
      22
     ],
     "id": "obj-95"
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
      1040,
      460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      308.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg1_init",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-96"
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
      460,
      120,
      22
     ],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      500,
      80,
      22
     ],
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND",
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
      160.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg1_tsound",
     "hidden": 1,
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KICK OFF: grey knobs = internal sound only",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      346.0,
      4.0,
      420.0,
      15.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.8,
      0.8,
      0.8,
      1.0
     ],
     "varname": "pg1_offnote",
     "hidden": 1,
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SYNTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg1_tsynth",
     "hidden": 1,
     "id": "obj-101"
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
      500,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg1_kick_tune",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Tune",
       "parameter_shortname": "Tune",
       "parameter_mmin": 30.0,
       "parameter_mmax": 80.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        46.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3
      }
     },
     "hidden": 1,
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ktune",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      500,
      120,
      22
     ],
     "id": "obj-104"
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
      500,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg1_kick_sweep",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Sweep",
       "parameter_shortname": "Sweep",
       "parameter_mmin": 60.0,
       "parameter_mmax": 300.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        110.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ksweep",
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
      540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg1_kick_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Decay",
       "parameter_shortname": "Kick Dec",
       "parameter_mmin": 60.0,
       "parameter_mmax": 600.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        170.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kdec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      540,
      120,
      22
     ],
     "id": "obj-108"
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
      540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg1_kick_knock",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Knock",
       "parameter_shortname": "Knock",
       "parameter_mmin": -48.0,
       "parameter_mmax": -6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -18.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_knock",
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
      540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg1_kick_drive",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Sub Drive",
       "parameter_shortname": "Drive",
       "parameter_mmin": 1.0,
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.8
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f x"
      }
     },
     "hidden": 1,
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_drive",
     "numinlets": 1,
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
      540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg1_duck",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Duck Amount",
       "parameter_shortname": "Duck",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        70.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_duck",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg1_duck_time",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Duck Time",
       "parameter_shortname": "Duck Time",
       "parameter_mmin": 20.0,
       "parameter_mmax": 400.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        120.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_dtime",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_chirp",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Click Pitch",
       "parameter_shortname": "Chirp",
       "parameter_mmin": 0.0,
       "parameter_mmax": 2000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        700.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kchirp",
     "numinlets": 1,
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
      580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_stime",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Sweep Time",
       "parameter_shortname": "Sweep T",
       "parameter_mmin": 5.0,
       "parameter_mmax": 80.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        22.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kstime",
     "numinlets": 1,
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
      580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_body",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Body",
       "parameter_shortname": "Body",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        22.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kbody",
     "numinlets": 1,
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
      620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_click",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Click Level",
       "parameter_shortname": "Click",
       "parameter_mmin": 0.0,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kclick",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_att",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Attack",
       "parameter_shortname": "Attack",
       "parameter_mmin": 0.1,
       "parameter_mmax": 20.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.4
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_katt",
     "numinlets": 1,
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
      620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_hold",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Hold",
       "parameter_shortname": "Hold",
       "parameter_mmin": 0.0,
       "parameter_mmax": 60.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        10.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_khold",
     "numinlets": 1,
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
      620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_ktone",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Knock Tone",
       "parameter_shortname": "Knock T",
       "parameter_mmin": 80.0,
       "parameter_mmax": 1000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        230.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kntone",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      660,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg1_k_room",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Room Send",
       "parameter_shortname": "Room",
       "parameter_mmin": 0.0,
       "parameter_mmax": 50.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_kroom",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "maxclass": "jsui",
     "filename": "nb_view.js",
     "jsarguments": [
      0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      530,
      660,
      320,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      575.0,
      20.0,
      320.0,
      142.0
     ],
     "varname": "pg1_view",
     "hidden": 1,
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 30",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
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
     "text": "gate 1 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "text": "prepend lvl",
     "numinlets": 1,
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      660,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      744.0,
      165.0
     ],
     "background": 1,
     "varname": "pg2_panel",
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
     "hidden": 1,
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SUB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      700,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      3.0,
      80.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.278,
      0.412,
      0.694,
      1.0
     ],
     "varname": "pg2_title",
     "hidden": 1,
     "id": "obj-138"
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
      700,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      246.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg2_die",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-139"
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
      700,
      120,
      22
     ],
     "id": "obj-140"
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
      700,
      80,
      22
     ],
     "id": "obj-141"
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
      700,
      700,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      277.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg2_back",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-142"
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
      700,
      120,
      22
     ],
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      700,
      80,
      22
     ],
     "id": "obj-144"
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
      1210,
      700,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      308.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg2_init",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-145"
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
      740,
      120,
      22
     ],
     "id": "obj-146"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      740,
      80,
      22
     ],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      740,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg2_tsound",
     "hidden": 1,
     "id": "obj-148"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SUB OFF: grey knobs = internal sound only (Sub Note, SUB=KEY, RND MELODY still work)",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      740,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      346.0,
      4.0,
      420.0,
      15.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.8,
      0.8,
      0.8,
      1.0
     ],
     "varname": "pg2_offnote",
     "hidden": 1,
     "id": "obj-149"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SYNTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      740,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg2_tsynth",
     "hidden": 1,
     "id": "obj-150"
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
      740,
      120,
      22
     ],
     "id": "obj-151"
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
      740,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg2_sub_note",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Note",
       "parameter_shortname": "Sub Note",
       "parameter_mmin": 24.0,
       "parameter_mmax": 43.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        38.0
       ],
       "parameter_type": 1,
       "parameter_unitstyle": 8
      }
     },
     "hidden": 1,
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_subnote",
     "numinlets": 1,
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
      780,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg2_sub_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Decay",
       "parameter_shortname": "Sub Dec",
       "parameter_mmin": 20.0,
       "parameter_mmax": 2000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2000.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-154"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_subdec",
     "numinlets": 1,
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
      360,
      780,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      104.0,
      60.0,
      18.0
     ],
     "varname": "pg2_subfollow",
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
     "hidden": 1,
     "id": "obj-156"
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "RND MELODY",
     "texton": "RND MELODY",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      780,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      126.0,
      96.0,
      18.0
     ],
     "varname": "pg2_submel",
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
     "hidden": 1,
     "id": "obj-158"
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
      780,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_fine",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Fine Tune",
       "parameter_shortname": "Fine",
       "parameter_mmin": -50.0,
       "parameter_mmax": 50.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.0f ct"
      }
     },
     "hidden": 1,
     "id": "obj-159"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sfine",
     "numinlets": 1,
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
      780,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_shape",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Shape",
       "parameter_shortname": "Shape",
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
     "hidden": 1,
     "id": "obj-161"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sshape",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_harm",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Harmonic",
       "parameter_shortname": "Harm",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        12.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-163"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sharm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_drive",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Drive Amount",
       "parameter_shortname": "Drive",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sdrv",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_att",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Attack",
       "parameter_shortname": "Attack",
       "parameter_mmin": 1.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        4.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-167"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_satt",
     "numinlets": 1,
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
      820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_rel",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Release",
       "parameter_shortname": "Release",
       "parameter_mmin": 1.0,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        4.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-169"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_srel",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_tone",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Tone",
       "parameter_shortname": "Tone",
       "parameter_mmin": 40.0,
       "parameter_mmax": 2000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2000.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-171"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_stone",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg2_s_duck",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Duck Depth",
       "parameter_shortname": "Duck",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-173"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sduck",
     "numinlets": 1,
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
     "maxclass": "jsui",
     "filename": "nb_view.js",
     "jsarguments": [
      1
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      870,
      860,
      320,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      575.0,
      20.0,
      320.0,
      142.0
     ],
     "varname": "pg2_view",
     "hidden": 1,
     "id": "obj-175"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 30",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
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
     "text": "gate 1 0",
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
     "text": "prepend lvl",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      900,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      744.0,
      165.0
     ],
     "background": 1,
     "varname": "pg3_panel",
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
     "hidden": 1,
     "id": "obj-179"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CHORD",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      900,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      3.0,
      80.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.725,
      0.863,
      0.914,
      1.0
     ],
     "varname": "pg3_title",
     "hidden": 1,
     "id": "obj-180"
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
      900,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      246.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg3_die",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-181"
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
      900,
      120,
      22
     ],
     "id": "obj-182"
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
      870,
      900,
      80,
      22
     ],
     "id": "obj-183"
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
      1040,
      900,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      277.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg3_back",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-184"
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
      900,
      120,
      22
     ],
     "id": "obj-185"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 2",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      940,
      80,
      22
     ],
     "id": "obj-186"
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
      190,
      940,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      308.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg3_init",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-187"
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
      940,
      120,
      22
     ],
     "id": "obj-188"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init 2",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      940,
      80,
      22
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      940,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg3_tsound",
     "hidden": 1,
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CHORD OFF: grey knobs = internal sound only (Key, Scale, Voicing still work)",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      940,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      346.0,
      4.0,
      420.0,
      15.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.8,
      0.8,
      0.8,
      1.0
     ],
     "varname": "pg3_offnote",
     "hidden": 1,
     "id": "obj-191"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SYNTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      940,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg3_tsynth",
     "hidden": 1,
     "id": "obj-192"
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
      1210,
      940,
      120,
      22
     ],
     "id": "obj-193"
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
      980,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg3_root",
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
     "hidden": 1,
     "id": "obj-194"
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
     "text": "prepend keychg",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      980,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg3_scale",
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
     "hidden": 1,
     "id": "obj-197"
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
      980,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg3_detune",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Detune",
       "parameter_shortname": "Detune",
       "parameter_mmin": 0.0,
       "parameter_mmax": 30.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        7.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f ct"
      }
     },
     "hidden": 1,
     "id": "obj-199"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_detune",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      980,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg3_stab_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Stab Decay",
       "parameter_shortname": "Stab Dec",
       "parameter_mmin": 50.0,
       "parameter_mmax": 1000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        220.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-201"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sdec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1020,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg3_cutoff",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Cutoff",
       "parameter_shortname": "Cutoff",
       "parameter_mmin": 100.0,
       "parameter_mmax": 8000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        700.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 3.0
      }
     },
     "hidden": 1,
     "id": "obj-203"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cutoff",
     "numinlets": 1,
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
      1020,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg3_res",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Resonance",
       "parameter_shortname": "Res",
       "parameter_mmin": 0.0,
       "parameter_mmax": 0.6,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.25
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "hidden": 1,
     "id": "obj-205"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_res",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1020,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg3_lfo_rate",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter LFO Rate",
       "parameter_shortname": "LFO Rate",
       "parameter_mmin": 0.0,
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        3.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "1/2 bar",
        "1 bar",
        "2 bars",
        "4 bars",
        "8 bars",
        "16 bars"
       ]
      }
     },
     "hidden": 1,
     "id": "obj-207"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lrate",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1020,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg3_lfo_depth",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter LFO Depth",
       "parameter_shortname": "LFO Depth",
       "parameter_mmin": 0.0,
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.2
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.2f oct"
      }
     },
     "hidden": 1,
     "id": "obj-209"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ldepth",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1060,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg3_lfo_shape",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter LFO Shape",
       "parameter_shortname": "LFO Shape",
       "parameter_mmin": 0.0,
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "Tri",
        "Sine",
        "Ramp",
        "S&H"
       ]
      }
     },
     "hidden": 1,
     "id": "obj-211"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lshape",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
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
      1060,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg3_voicing",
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
     "hidden": 1,
     "id": "obj-213"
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
      1060,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_oct",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Octave",
       "parameter_shortname": "Octave",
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
     "hidden": 1,
     "id": "obj-215"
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
      1060,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_voices",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Voices",
       "parameter_shortname": "Voices",
       "parameter_mmin": 0.0,
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "1 osc",
        "2 osc",
        "3 osc"
       ]
      }
     },
     "hidden": 1,
     "id": "obj-217"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cvoices",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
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
      1100,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_fdec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Env Decay",
       "parameter_shortname": "Env Dec",
       "parameter_mmin": 10.0,
       "parameter_mmax": 150.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        55.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-219"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_fdec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1100,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_drive",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Drive",
       "parameter_shortname": "Drive",
       "parameter_mmin": 0.5,
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.4
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f x",
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-221"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cdrive",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1100,
      120,
      22
     ],
     "id": "obj-222"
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
      1100,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_att",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Attack",
       "parameter_shortname": "Attack",
       "parameter_mmin": 0.5,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-223"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_catt",
     "numinlets": 1,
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
      1100,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_famt",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Env Amount",
       "parameter_shortname": "Env Amt",
       "parameter_mmin": 0.0,
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.2
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f oct"
      }
     },
     "hidden": 1,
     "id": "obj-225"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_famt",
     "numinlets": 1,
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
      1140,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_slope",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Filter Slope",
       "parameter_shortname": "Slope",
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "12 dB",
        "24 dB"
       ]
      }
     },
     "hidden": 1,
     "id": "obj-227"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cslope",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1140,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg3_c_width",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Width",
       "parameter_shortname": "Width",
       "parameter_mmin": 0.0,
       "parameter_mmax": 150.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-229"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cwidth",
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
     "maxclass": "jsui",
     "filename": "nb_view.js",
     "jsarguments": [
      2
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      870,
      1140,
      320,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      575.0,
      20.0,
      320.0,
      142.0
     ],
     "varname": "pg3_view",
     "hidden": 1,
     "id": "obj-231"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 30",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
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
     "text": "gate 1 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "text": "prepend lvl",
     "numinlets": 1,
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      1180,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      744.0,
      165.0
     ],
     "background": 1,
     "varname": "pg4_panel",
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
     "hidden": 1,
     "id": "obj-235"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HATS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      1180,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      3.0,
      80.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.388,
      0.843,
      0.365,
      1.0
     ],
     "varname": "pg4_title",
     "hidden": 1,
     "id": "obj-236"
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
      1180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      246.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg4_die",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-237"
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
      1180,
      120,
      22
     ],
     "id": "obj-238"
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
      1180,
      80,
      22
     ],
     "id": "obj-239"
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
      1040,
      1180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      277.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg4_back",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-240"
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
      1180,
      120,
      22
     ],
     "id": "obj-241"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1220,
      80,
      22
     ],
     "id": "obj-242"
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
      190,
      1220,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      308.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg4_init",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-243"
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
      1220,
      120,
      22
     ],
     "id": "obj-244"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init 3",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1220,
      80,
      22
     ],
     "id": "obj-245"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      1220,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg4_tsound",
     "hidden": 1,
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HATS OFF: grey knobs = internal sound only (Swing still works)",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      1220,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      346.0,
      4.0,
      420.0,
      15.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.8,
      0.8,
      0.8,
      1.0
     ],
     "varname": "pg4_offnote",
     "hidden": 1,
     "id": "obj-247"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SYNTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      1220,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg4_tsynth",
     "hidden": 1,
     "id": "obj-248"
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
      1260,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg4_open_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Open Hat Decay",
       "parameter_shortname": "Open Dec",
       "parameter_mmin": 20.0,
       "parameter_mmax": 400.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        110.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-250"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_odec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1260,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg4_closed_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Closed Hat Decay",
       "parameter_shortname": "Closed Dec",
       "parameter_mmin": 4.0,
       "parameter_mmax": 60.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        12.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_cdec",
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
      1260,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg4_open_lvl",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Open Hat Level",
       "parameter_shortname": "Open Lvl",
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.85
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "hidden": 1,
     "id": "obj-254"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_olvl",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      1260,
      120,
      22
     ],
     "id": "obj-255"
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
      1260,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg4_closed_lvl",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Closed Hat Level",
       "parameter_shortname": "Closed Lvl",
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.28
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 1
      }
     },
     "hidden": 1,
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_clvl",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1260,
      120,
      22
     ],
     "id": "obj-257"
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
      1300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg4_swing",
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
     "hidden": 1,
     "id": "obj-258"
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
      190,
      1300,
      120,
      22
     ],
     "id": "obj-259"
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
      1300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg4_hat_duck",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Duck Amount",
       "parameter_shortname": "Hat Duck",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        60.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-260"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hduck",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1300,
      120,
      22
     ],
     "id": "obj-261"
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
      1300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg4_hduck_time",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Duck Time",
       "parameter_shortname": "HDuck Time",
       "parameter_mmin": 20.0,
       "parameter_mmax": 300.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        80.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-262"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hdtime",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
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
      1300,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg4_hiss",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hiss Level",
       "parameter_shortname": "Hiss",
       "parameter_mmin": -70.0,
       "parameter_mmax": -30.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -46.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-264"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hiss",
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
     "text": "prepend hissdial",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_pitch",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Metal Pitch",
       "parameter_shortname": "Pitch",
       "parameter_mmin": 0.5,
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.2f x"
      }
     },
     "hidden": 1,
     "id": "obj-267"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hpitch",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_metal",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Metal Amount",
       "parameter_shortname": "Metal",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        10.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-269"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hmetal",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
      1340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_sizzle",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Sizzle",
       "parameter_shortname": "Sizzle",
       "parameter_mmin": 5000.0,
       "parameter_mmax": 16000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        9800.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-271"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hsiz",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1340,
      120,
      22
     ],
     "id": "obj-272"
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
      1340,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_drive",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Drive",
       "parameter_shortname": "Drive",
       "parameter_mmin": 1.0,
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f x"
      }
     },
     "hidden": 1,
     "id": "obj-273"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hdrv",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1380,
      120,
      22
     ],
     "id": "obj-274"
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
      1380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_att",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Attack",
       "parameter_shortname": "Attack",
       "parameter_mmin": 0.0,
       "parameter_mmax": 20.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-275"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hatt",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1380,
      120,
      22
     ],
     "id": "obj-276"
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
      1380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_choke",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Open Hat Choke",
       "parameter_shortname": "Choke",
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
     "hidden": 1,
     "id": "obj-277"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hchoke",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1380,
      120,
      22
     ],
     "id": "obj-278"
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
      1380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_tone",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hat Tone",
       "parameter_shortname": "Tone",
       "parameter_mmin": 3000.0,
       "parameter_mmax": 12000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        7200.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-279"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_htone",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1380,
      120,
      22
     ],
     "id": "obj-280"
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
      1380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg4_h_room",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hats Room Send",
       "parameter_shortname": "Room",
       "parameter_mmin": 0.0,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-281"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_hroom",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1420,
      120,
      22
     ],
     "id": "obj-282"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_view.js",
     "jsarguments": [
      3
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      190,
      1420,
      320,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      575.0,
      20.0,
      320.0,
      142.0
     ],
     "varname": "pg4_view",
     "hidden": 1,
     "id": "obj-283"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 30",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      360,
      1420,
      120,
      22
     ],
     "id": "obj-284"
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
      530,
      1420,
      120,
      22
     ],
     "id": "obj-285"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lvl",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1420,
      120,
      22
     ],
     "id": "obj-286"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      1420,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      744.0,
      165.0
     ],
     "background": 1,
     "varname": "pg5_panel",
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
     "hidden": 1,
     "id": "obj-287"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      1420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      3.0,
      80.0,
      15.0
     ],
     "fontsize": 11.0,
     "fontface": 1,
     "textcolor": [
      0.345,
      0.753,
      0.816,
      1.0
     ],
     "varname": "pg5_title",
     "hidden": 1,
     "id": "obj-288"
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
      1210,
      1420,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      246.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg5_die",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-289"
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
      1460,
      120,
      22
     ],
     "id": "obj-290"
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
      190,
      1460,
      80,
      22
     ],
     "id": "obj-291"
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
      1460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      277.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg5_back",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-292"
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
      530,
      1460,
      120,
      22
     ],
     "id": "obj-293"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "back 4",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1460,
      80,
      22
     ],
     "id": "obj-294"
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
      870,
      1460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      308.0,
      4.0,
      29.0,
      15.0
     ],
     "varname": "pg5_init",
     "parameter_enable": 0,
     "hidden": 1,
     "id": "obj-295"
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
      1460,
      120,
      22
     ],
     "id": "obj-296"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init 4",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1460,
      80,
      22
     ],
     "id": "obj-297"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SOUND",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg5_tsound",
     "hidden": 1,
     "id": "obj-298"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SYNTH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      1500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      19.0,
      60.0,
      13.0
     ],
     "fontsize": 8.0,
     "fontface": 1,
     "textcolor": [
      0.6,
      0.6,
      0.6,
      1.0
     ],
     "varname": "pg5_tsynth",
     "hidden": 1,
     "id": "obj-299"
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
      1500,
      120,
      22
     ],
     "id": "obj-300"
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
      1500,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg5_echo_time",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Time",
       "parameter_shortname": "Echo Time",
       "parameter_mmin": 0.0,
       "parameter_mmax": 10.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        6.0
       ],
       "parameter_type": 2,
       "parameter_enum": [
        "1/16T",
        "1/16",
        "1/8T",
        "1/16D",
        "1/8",
        "1/4T",
        "1/8D",
        "1/4",
        "1/2T",
        "1/4D",
        "1/2"
       ]
      }
     },
     "hidden": 1,
     "id": "obj-301"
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
      700,
      1500,
      120,
      22
     ],
     "id": "obj-302"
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
      1500,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg5_feedback",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Feedback",
       "parameter_shortname": "Feedback",
       "parameter_mmin": 0.0,
       "parameter_mmax": 90.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        62.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-303"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_fb",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1500,
      120,
      22
     ],
     "id": "obj-304"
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
      1500,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg5_echo_lc",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Low Cut",
       "parameter_shortname": "Echo LC",
       "parameter_mmin": 20.0,
       "parameter_mmax": 1000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        250.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-305"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_elc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1540,
      120,
      22
     ],
     "id": "obj-306"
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
      1540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg5_echo_hc",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo High Cut",
       "parameter_shortname": "Echo HC",
       "parameter_mmin": 500.0,
       "parameter_mmax": 8000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2000.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-307"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ehc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1540,
      120,
      22
     ],
     "id": "obj-308"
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
      1540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      32.0,
      44.0,
      48.0
     ],
     "varname": "pg5_room_dec",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Decay",
       "parameter_shortname": "Room Dec",
       "parameter_mmin": 0.5,
       "parameter_mmax": 12.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        4.5
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f s",
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-309"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rdec",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1540,
      120,
      22
     ],
     "id": "obj-310"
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
      1540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg5_room_lp",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Low Pass",
       "parameter_shortname": "Room LP",
       "parameter_mmin": 800.0,
       "parameter_mmax": 12000.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        3000.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-311"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rlp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1540,
      120,
      22
     ],
     "id": "obj-312"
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
      1540,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg5_predelay",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Pre-Delay",
       "parameter_shortname": "Pre-Delay",
       "parameter_mmin": 0.0,
       "parameter_mmax": 120.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        30.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2
      }
     },
     "hidden": 1,
     "id": "obj-313"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_pred",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1580,
      120,
      22
     ],
     "id": "obj-314"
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
      1580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      98.0,
      44.0,
      48.0
     ],
     "varname": "pg5_room_lc",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Low Cut",
       "parameter_shortname": "Room LC",
       "parameter_mmin": 20.0,
       "parameter_mmax": 600.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        180.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-315"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rlc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1580,
      120,
      22
     ],
     "id": "obj-316"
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
      1580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg5_e_wrate",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Wow Rate",
       "parameter_shortname": "Wow Rate",
       "parameter_mmin": 0.05,
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.31
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 3,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-317"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ewrate",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1580,
      120,
      22
     ],
     "id": "obj-318"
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
      1580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg5_e_wow",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Wow Depth",
       "parameter_shortname": "Wow",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        20.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-319"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ewow",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1580,
      120,
      22
     ],
     "id": "obj-320"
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
      1580,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg5_e_pp",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Ping-Pong",
       "parameter_shortname": "PingPong",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-321"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_epp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1620,
      120,
      22
     ],
     "id": "obj-322"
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
      1620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      32.0,
      38.0,
      48.0
     ],
     "varname": "pg5_e_drive",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Drive",
       "parameter_shortname": "Echo Drv",
       "parameter_mmin": 0.5,
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f x"
      }
     },
     "hidden": 1,
     "id": "obj-323"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_edrv",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1620,
      120,
      22
     ],
     "id": "obj-324"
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
      1620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      407.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg5_r_diff",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Diffusion",
       "parameter_shortname": "Diffuse",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-325"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rdiff",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1620,
      120,
      22
     ],
     "id": "obj-326"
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
      1620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      446.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg5_r_size",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Size",
       "parameter_shortname": "Size",
       "parameter_mmin": 0.5,
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.3
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.2f x"
      }
     },
     "hidden": 1,
     "id": "obj-327"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rsize",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1620,
      120,
      22
     ],
     "id": "obj-328"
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
      1620,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      485.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg5_r_mod",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Motion",
       "parameter_shortname": "Motion",
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        25.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-329"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_rmod",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1660,
      120,
      22
     ],
     "id": "obj-330"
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
      1660,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      524.0,
      98.0,
      38.0,
      48.0
     ],
     "varname": "pg5_e_hats",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hats To Echo",
       "parameter_shortname": "Hats>Echo",
       "parameter_mmin": 0.0,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-331"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ehat",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1660,
      120,
      22
     ],
     "id": "obj-332"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_view.js",
     "jsarguments": [
      4
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      530,
      1660,
      320,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      575.0,
      20.0,
      320.0,
      142.0
     ],
     "varname": "pg5_view",
     "hidden": 1,
     "id": "obj-333"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "peakamp~ 30",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      700,
      1660,
      120,
      22
     ],
     "id": "obj-334"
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
      870,
      1660,
      120,
      22
     ],
     "id": "obj-335"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lvl",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1660,
      120,
      22
     ],
     "id": "obj-336"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      1660,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      157.0,
      1.0,
      234.0,
      165.0
     ],
     "background": 1,
     "varname": "pg6_panelmix",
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
     "hidden": 1,
     "id": "obj-337"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1700,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      393.0,
      1.0,
      191.0,
      165.0
     ],
     "background": 1,
     "varname": "pg6_panelbus",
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
     "hidden": 1,
     "id": "obj-338"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      1700,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      585.0,
      1.0,
      312.0,
      165.0
     ],
     "background": 1,
     "varname": "pg6_paneldisp",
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
     "hidden": 1,
     "id": "obj-339"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      1700,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      3.0,
      60.0,
      15.0
     ],
     "fontsize": 9.5,
     "fontface": 1,
     "textcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "varname": "pg6_tmix",
     "hidden": 1,
     "id": "obj-340"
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
      1700,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_kick",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kick Level",
       "parameter_shortname": "Kick",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -3.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-341"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lk",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1700,
      120,
      22
     ],
     "id": "obj-342"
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
      1700,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_sub",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sub Level",
       "parameter_shortname": "Sub",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -14.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-343"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ls",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1700,
      120,
      22
     ],
     "id": "obj-344"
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
      1700,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_chord",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Chord Level",
       "parameter_shortname": "Chord",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-345"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1740,
      120,
      22
     ],
     "id": "obj-346"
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
      1740,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_echo",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Echo Return",
       "parameter_shortname": "Echo",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-347"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_le",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1740,
      120,
      22
     ],
     "id": "obj-348"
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
      1740,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      160.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_room",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Room Return",
       "parameter_shortname": "Room",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -4.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-349"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lr",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1740,
      120,
      22
     ],
     "id": "obj-350"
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
      1740,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      207.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_hats",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Hats Level",
       "parameter_shortname": "Hats",
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -20.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-351"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_lh",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1740,
      120,
      22
     ],
     "id": "obj-352"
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
      1740,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      254.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_lvl_master",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Master Level",
       "parameter_shortname": "Master",
       "parameter_mmin": -36.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-353"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_master",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1780,
      120,
      22
     ],
     "id": "obj-354"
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
      1780,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      301.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_ceiling",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Limiter Ceiling",
       "parameter_shortname": "Ceiling",
       "parameter_mmin": -24.0,
       "parameter_mmax": 0.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -1.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-355"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_ceil",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1780,
      120,
      22
     ],
     "id": "obj-356"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "LIMIT",
     "texton": "LIMIT",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      1780,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      40.0,
      40.0,
      18.0
     ],
     "varname": "pg6_limit",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Limiter",
       "parameter_shortname": "LIMIT",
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
     "hidden": 1,
     "id": "obj-357"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "STEMS",
     "texton": "STEMS",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      1780,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      348.0,
      112.0,
      40.0,
      18.0
     ],
     "varname": "pg6_stems",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Stems Only",
       "parameter_shortname": "STEMS",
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
     "hidden": 1,
     "id": "obj-358"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_stems",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      1780,
      120,
      22
     ],
     "id": "obj-359"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_limit",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1780,
      120,
      22
     ],
     "id": "obj-360"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MASTER BUS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      1780,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      396.0,
      3.0,
      120.0,
      15.0
     ],
     "fontsize": 9.5,
     "fontface": 1,
     "textcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "varname": "pg6_tbus",
     "hidden": 1,
     "id": "obj-361"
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
      1820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      396.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_glue_thr",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Glue Threshold",
       "parameter_shortname": "Glue Thr",
       "parameter_mmin": -40.0,
       "parameter_mmax": 0.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        -16.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-362"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_gthr",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1820,
      120,
      22
     ],
     "id": "obj-363"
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
      1820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      443.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_glue_ratio",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Glue Ratio",
       "parameter_shortname": "Ratio",
       "parameter_mmin": 1.0,
       "parameter_mmax": 10.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 9,
       "parameter_units": "%0.1f:1",
       "parameter_exponent": 1.5
      }
     },
     "hidden": 1,
     "id": "obj-364"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_gratio",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1820,
      120,
      22
     ],
     "id": "obj-365"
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
      1820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      490.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_glue_att",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Glue Attack",
       "parameter_shortname": "Attack",
       "parameter_mmin": 0.1,
       "parameter_mmax": 100.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        10.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-366"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_gatt",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      1820,
      120,
      22
     ],
     "id": "obj-367"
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
      1820,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      537.0,
      24.0,
      44.0,
      48.0
     ],
     "varname": "pg6_glue_rel",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Glue Release",
       "parameter_shortname": "Release",
       "parameter_mmin": 10.0,
       "parameter_mmax": 1500.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        200.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 2,
       "parameter_exponent": 2.0
      }
     },
     "hidden": 1,
     "id": "obj-368"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_grel",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1820,
      120,
      22
     ],
     "id": "obj-369"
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
      1860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      396.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_glue_make",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Glue Makeup",
       "parameter_shortname": "Makeup",
       "parameter_mmin": 0.0,
       "parameter_mmax": 18.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-370"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_gmake",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      1860,
      120,
      22
     ],
     "id": "obj-371"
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
      1860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      443.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_tilt",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Tilt EQ",
       "parameter_shortname": "Tilt",
       "parameter_mmin": -6.0,
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "hidden": 1,
     "id": "obj-372"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_tilt",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      1860,
      120,
      22
     ],
     "id": "obj-373"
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
      1860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      490.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_saturate",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Saturate",
       "parameter_shortname": "Saturate",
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
     "hidden": 1,
     "id": "obj-374"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_sat",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      1860,
      120,
      22
     ],
     "id": "obj-375"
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
      1860,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      537.0,
      94.0,
      44.0,
      48.0
     ],
     "varname": "pg6_width",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Stereo Width",
       "parameter_shortname": "Width",
       "parameter_mmin": 0.0,
       "parameter_mmax": 200.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        100.0
       ],
       "parameter_type": 0,
       "parameter_unitstyle": 5
      }
     },
     "hidden": 1,
     "id": "obj-376"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend p_width",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      1860,
      120,
      22
     ],
     "id": "obj-377"
    }
   },
   {
    "box": {
     "maxclass": "spectroscope~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1900,
      250,
      76
     ],
     "presentation": 1,
     "presentation_rect": [
      588.0,
      4.0,
      214.0,
      76.0
     ],
     "logfreq": 1,
     "logamp": 1,
     "domain": [
      20.0,
      20000.0
     ],
     "range": [
      -90.0,
      0.0
     ],
     "bgcolor": [
      0.068,
      0.068,
      0.068,
      1.0
     ],
     "fgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "varname": "pg6_spectrum",
     "hidden": 1,
     "id": "obj-378"
    }
   },
   {
    "box": {
     "maxclass": "scope~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      190,
      1900,
      88,
      76
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      4.0,
      88.0,
      76.0
     ],
     "calccount": 32,
     "range": [
      -0.6,
      0.6
     ],
     "bgcolor": [
      0.068,
      0.068,
      0.068,
      1.0
     ],
     "fgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "gridcolor": [
      0.2,
      0.2,
      0.2,
      1.0
     ],
     "varname": "pg6_stereo",
     "hidden": 1,
     "id": "obj-379"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "nb_meters.js",
     "numinlets": 1,
     "numoutlets": 0,
     "parameter_enable": 0,
     "patching_rect": [
      360,
      1900,
      306,
      78
     ],
     "presentation": 1,
     "presentation_rect": [
      588.0,
      84.0,
      306.0,
      78.0
     ],
     "varname": "pg6_meters",
     "hidden": 1,
     "id": "obj-380"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      530,
      1900,
      120,
      22
     ],
     "id": "obj-381"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend band 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1900,
      120,
      22
     ],
     "id": "obj-382"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      870,
      1900,
      120,
      22
     ],
     "id": "obj-383"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend band 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1900,
      120,
      22
     ],
     "id": "obj-384"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      1210,
      1900,
      120,
      22
     ],
     "id": "obj-385"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend band 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1940,
      120,
      22
     ],
     "id": "obj-386"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      190,
      1940,
      120,
      22
     ],
     "id": "obj-387"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend band 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      1940,
      120,
      22
     ],
     "id": "obj-388"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 80",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      530,
      1940,
      120,
      22
     ],
     "id": "obj-389"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend grval",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      1940,
      120,
      22
     ],
     "id": "obj-390"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 100",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      870,
      1940,
      120,
      22
     ],
     "id": "obj-391"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lufsval",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1940,
      120,
      22
     ],
     "id": "obj-392"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "snapshot~ 80",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      1210,
      1940,
      120,
      22
     ],
     "id": "obj-393"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend peakval",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1980,
      120,
      22
     ],
     "id": "obj-394"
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
      190,
      1980,
      104,
      158
     ],
     "presentation": 1,
     "presentation_rect": [
      904.0,
      4.0,
      104.0,
      158.0
     ],
     "varname": "dancer",
     "id": "obj-395"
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
      360,
      1980,
      120,
      22
     ],
     "id": "obj-396"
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
      530,
      1980,
      120,
      22
     ],
     "id": "obj-397"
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
      700,
      1980,
      120,
      22
     ],
     "id": "obj-398"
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
      870,
      1980,
      120,
      22
     ],
     "id": "obj-399"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend kickenv",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      1980,
      120,
      22
     ],
     "id": "obj-400"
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
      1210,
      1980,
      120,
      22
     ],
     "id": "obj-401"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend v 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2020,
      120,
      22
     ],
     "id": "obj-402"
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
      2020,
      120,
      22
     ],
     "id": "obj-403"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend v 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      2020,
      120,
      22
     ],
     "id": "obj-404"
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
      530,
      2020,
      120,
      22
     ],
     "id": "obj-405"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend v 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      2020,
      120,
      22
     ],
     "id": "obj-406"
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
      870,
      2020,
      120,
      22
     ],
     "id": "obj-407"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend v 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      2020,
      120,
      22
     ],
     "id": "obj-408"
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
      1210,
      2020,
      120,
      22
     ],
     "id": "obj-409"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend v 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2060,
      120,
      22
     ],
     "id": "obj-410"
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
      2060,
      120,
      22
     ],
     "id": "obj-411"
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
      360,
      2060,
      80,
      22
     ],
     "id": "obj-412"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend throwon",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      2060,
      120,
      22
     ],
     "id": "obj-413"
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
      700,
      2060,
      120,
      22
     ],
     "id": "obj-414"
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
      870,
      2060,
      120,
      22
     ],
     "id": "obj-415"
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
      1040,
      2060,
      120,
      22
     ],
     "id": "obj-416"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t 1 b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "bang"
     ],
     "patching_rect": [
      1210,
      2060,
      120,
      22
     ],
     "id": "obj-417"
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
      20,
      2100,
      80,
      22
     ],
     "id": "obj-418"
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
      190,
      2100,
      120,
      22
     ],
     "id": "obj-419"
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
      2100,
      120,
      22
     ],
     "id": "obj-420"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      2100,
      80,
      22
     ],
     "id": "obj-421"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t i i i",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "int",
      "int"
     ],
     "patching_rect": [
      700,
      2100,
      120,
      22
     ],
     "id": "obj-422"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0 1",
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      870,
      2100,
      120,
      22
     ],
     "id": "obj-423"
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
      1040,
      2100,
      80,
      22
     ],
     "id": "obj-424"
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
      1210,
      2100,
      80,
      22
     ],
     "id": "obj-425"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2140,
      120,
      22
     ],
     "id": "obj-426"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 6)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      2140,
      120,
      22
     ],
     "id": "obj-427"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0 1",
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      360,
      2140,
      120,
      22
     ],
     "id": "obj-428"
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
      2140,
      80,
      22
     ],
     "id": "obj-429"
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
      700,
      2140,
      80,
      22
     ],
     "id": "obj-430"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 1)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      2140,
      120,
      22
     ],
     "id": "obj-431"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 2)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      2140,
      120,
      22
     ],
     "id": "obj-432"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 3)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      2140,
      120,
      22
     ],
     "id": "obj-433"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 4)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2180,
      120,
      22
     ],
     "id": "obj-434"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1 && ($i2 == 5)",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      2180,
      120,
      22
     ],
     "id": "obj-435"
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
      2180,
      92.0,
      15.0
     ],
     "presentation": 1,
     "presentation_rect": [
      806.0,
      100.0,
      92.0,
      15.0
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
     "id": "obj-436"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s nachtbus_link",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      530,
      2180,
      120,
      22
     ],
     "id": "obj-437"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      2180,
      120,
      22
     ],
     "id": "obj-438"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linksub_note",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      2180,
      120,
      22
     ],
     "id": "obj-439"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkroot",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      2180,
      120,
      22
     ],
     "id": "obj-440"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkscale",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      2180,
      120,
      22
     ],
     "id": "obj-441"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkvoicing",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2220,
      120,
      22
     ],
     "id": "obj-442"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkswing",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      2220,
      120,
      22
     ],
     "id": "obj-443"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend linkhumanize",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      2220,
      120,
      22
     ],
     "id": "obj-444"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r nachtbus_linkreq",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      2220,
      120,
      22
     ],
     "id": "obj-445"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "==",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      700,
      2220,
      120,
      22
     ],
     "id": "obj-446"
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
      870,
      2220,
      120,
      22
     ],
     "id": "obj-447"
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
      1040,
      2220,
      120,
      22
     ],
     "id": "obj-448"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "linkdump",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      2220,
      80,
      22
     ],
     "id": "obj-449"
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
      20,
      2260,
      120,
      22
     ],
     "id": "obj-450"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      2260,
      120,
      22
     ],
     "id": "obj-451"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r overstap_next",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      2260,
      120,
      22
     ],
     "id": "obj-452"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0 0",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "int"
     ],
     "patching_rect": [
      530,
      2260,
      120,
      22
     ],
     "id": "obj-453"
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
      2260,
      120,
      22
     ],
     "id": "obj-454"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "==",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      870,
      2260,
      120,
      22
     ],
     "id": "obj-455"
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
      1040,
      2260,
      120,
      22
     ],
     "id": "obj-456"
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
      1210,
      2260,
      120,
      22
     ],
     "id": "obj-457"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      2300,
      120,
      22
     ],
     "id": "obj-458"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-1",
      0
     ],
     "destination": [
      "obj-2",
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
      "obj-2",
      1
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
      "obj-2",
      2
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
      "obj-2",
      3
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
      "obj-2",
      4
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
      "obj-2",
      5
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
      "obj-2",
      6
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
      "obj-2",
      7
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
      "obj-2",
      8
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
      "obj-2",
      9
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      22
     ],
     "destination": [
      "obj-2",
      10
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      23
     ],
     "destination": [
      "obj-2",
      11
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      24
     ],
     "destination": [
      "obj-2",
      12
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      25
     ],
     "destination": [
      "obj-2",
      13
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
      0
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
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      1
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
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      5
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
      "obj-12",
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
      "obj-1",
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
      "obj-6",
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
      "obj-6",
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
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      5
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
      "obj-20",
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
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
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
      "obj-6",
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
      "obj-23",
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
      "obj-20",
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
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      1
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
      "obj-20",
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
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      1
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
      "obj-32",
      0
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
      "obj-33",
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
      "obj-32",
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
      "obj-20",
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
      "obj-20",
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
      "obj-40",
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
      "obj-16",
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
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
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
      "obj-20",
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
      "obj-20",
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
      "obj-16",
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
      1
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
      "obj-20",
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
      "obj-20",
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
      1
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
      "obj-55",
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
      "obj-56",
      0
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
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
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
      "obj-58",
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
      "obj-59",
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
      "obj-60",
      1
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
      "obj-20",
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
      "obj-62",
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
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      1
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
      "obj-20",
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
      "obj-69",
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
      "obj-20",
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
      "obj-16",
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
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      1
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
      "obj-20",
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
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      3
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
      1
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
      "obj-20",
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
      "obj-83",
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
      "obj-6",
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
      "obj-86",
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
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      1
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
      "obj-16",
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
      1
     ],
     "destination": [
      "obj-95",
      0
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
      "obj-16",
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
      1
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
      "obj-16",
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
      "obj-102",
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
      "obj-104",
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
      "obj-1",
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
      "obj-102",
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
      "obj-1",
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
      "obj-102",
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
      "obj-108",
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
      "obj-1",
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
      "obj-102",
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
      "obj-1",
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
      "obj-102",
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
      "obj-1",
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
      "obj-102",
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
      "obj-114",
      0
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
      "obj-1",
      0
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
      "obj-102",
      0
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
      "obj-116",
      0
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
      "obj-1",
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
      "obj-102",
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
      "obj-118",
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
      "obj-119",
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
      "obj-119",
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
      "obj-120",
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
      "obj-121",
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
      "obj-121",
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
      "obj-1",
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
      "obj-102",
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
      "obj-124",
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
      "obj-1",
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
      "obj-102",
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
      "obj-1",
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
      "obj-102",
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
      "obj-128",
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
      "obj-129",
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
      "obj-129",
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
      "obj-130",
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
      "obj-131",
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
      "obj-131",
      0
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
      "obj-1",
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
      "obj-134",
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
      "obj-133",
      0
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
      "obj-135",
      1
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
      "obj-136",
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
      "obj-139",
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
      1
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
      "obj-141",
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
      "obj-142",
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
      1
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
      "obj-144",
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
      "obj-146",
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
      "obj-16",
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
      "obj-151",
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
      "obj-1",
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
      "obj-151",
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
      "obj-1",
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
      "obj-157",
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
      "obj-159",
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
      "obj-159",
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
      "obj-1",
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
      "obj-151",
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
      "obj-1",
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
      "obj-151",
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
      "obj-164",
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
      "obj-1",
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
      "obj-151",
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
      "obj-166",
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
      "obj-1",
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
      "obj-151",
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
      "obj-168",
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
      "obj-169",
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
      "obj-170",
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
      "obj-171",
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
      "obj-171",
      0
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
      "obj-1",
      0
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
      "obj-151",
      0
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
      "obj-1",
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
      "obj-176",
      0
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
      "obj-175",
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
      "obj-177",
      1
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
      "obj-178",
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
      "obj-175",
      0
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
      "obj-182",
      1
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
      "obj-183",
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
      "obj-185",
      1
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
      "obj-16",
      0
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
      1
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
      "obj-16",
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
      "obj-193",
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
      "obj-195",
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
      "obj-1",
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
      "obj-196",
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
      "obj-86",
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
      "obj-193",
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
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-198",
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
      "obj-199",
      0
     ],
     "destination": [
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
      0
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
      "obj-193",
      0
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
      "obj-1",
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
      "obj-193",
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
      "obj-222",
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
      "obj-1",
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
      "obj-193",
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
      "obj-224",
      0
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
      0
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
      "obj-193",
      0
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
      "obj-228",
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
      "obj-1",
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
      "obj-193",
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
      "obj-1",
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
      "obj-232",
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
      "obj-231",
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
      "obj-233",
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
      "obj-231",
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
      1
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
      "obj-239",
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
      "obj-240",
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
      "obj-241",
      1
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
      "obj-243",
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
      "obj-244",
      1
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
      "obj-245",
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
      "obj-250",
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
      "obj-250",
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
      "obj-251",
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
      "obj-252",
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
      "obj-252",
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
      "obj-1",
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
      "obj-249",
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
      "obj-1",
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
      "obj-249",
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
      "obj-1",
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
      "obj-249",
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
      "obj-1",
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
      "obj-249",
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
      "obj-1",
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
      "obj-249",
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
      "obj-263",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-263",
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
      "obj-264",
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
      "obj-264",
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
      "obj-1",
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
      "obj-266",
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
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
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
      "obj-267",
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
      "obj-269",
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
      "obj-270",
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
      "obj-271",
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
      "obj-271",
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
      "obj-272",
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
      "obj-273",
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
      "obj-273",
      0
     ],
     "destination": [
      "obj-274",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-274",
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
      "obj-275",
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
      "obj-275",
      0
     ],
     "destination": [
      "obj-276",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-276",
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
      "obj-277",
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
      "obj-277",
      0
     ],
     "destination": [
      "obj-278",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-278",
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
      "obj-279",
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
      "obj-279",
      0
     ],
     "destination": [
      "obj-280",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-280",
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
      "obj-281",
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
      "obj-281",
      0
     ],
     "destination": [
      "obj-282",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-282",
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
      22
     ],
     "destination": [
      "obj-284",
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
      "obj-283",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-284",
      0
     ],
     "destination": [
      "obj-285",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-285",
      0
     ],
     "destination": [
      "obj-286",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-286",
      0
     ],
     "destination": [
      "obj-283",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-289",
      0
     ],
     "destination": [
      "obj-290",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-290",
      1
     ],
     "destination": [
      "obj-291",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-291",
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
      "obj-292",
      0
     ],
     "destination": [
      "obj-293",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-293",
      1
     ],
     "destination": [
      "obj-294",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-294",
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
      "obj-295",
      0
     ],
     "destination": [
      "obj-296",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-296",
      1
     ],
     "destination": [
      "obj-297",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-297",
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
      "obj-301",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-301",
      0
     ],
     "destination": [
      "obj-302",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-302",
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
      "obj-303",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-303",
      0
     ],
     "destination": [
      "obj-304",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-304",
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
      "obj-305",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-305",
      0
     ],
     "destination": [
      "obj-306",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-306",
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
      "obj-307",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-307",
      0
     ],
     "destination": [
      "obj-308",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-308",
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
      "obj-309",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-309",
      0
     ],
     "destination": [
      "obj-310",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-310",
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
      "obj-311",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-311",
      0
     ],
     "destination": [
      "obj-312",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-312",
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
      "obj-313",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-313",
      0
     ],
     "destination": [
      "obj-314",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-314",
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
      "obj-315",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-315",
      0
     ],
     "destination": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-316",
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
      "obj-317",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-317",
      0
     ],
     "destination": [
      "obj-318",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-318",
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
      "obj-319",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-319",
      0
     ],
     "destination": [
      "obj-320",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-320",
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
      "obj-321",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-321",
      0
     ],
     "destination": [
      "obj-322",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-322",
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
      "obj-323",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-323",
      0
     ],
     "destination": [
      "obj-324",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-324",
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
      "obj-325",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-325",
      0
     ],
     "destination": [
      "obj-326",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-326",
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
      "obj-327",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-327",
      0
     ],
     "destination": [
      "obj-328",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-328",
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
      "obj-329",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-329",
      0
     ],
     "destination": [
      "obj-330",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-330",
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
      "obj-331",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-331",
      0
     ],
     "destination": [
      "obj-332",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-332",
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
      20
     ],
     "destination": [
      "obj-334",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-300",
      0
     ],
     "destination": [
      "obj-333",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-334",
      0
     ],
     "destination": [
      "obj-335",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-335",
      0
     ],
     "destination": [
      "obj-336",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-336",
      0
     ],
     "destination": [
      "obj-333",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-341",
      0
     ],
     "destination": [
      "obj-342",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-342",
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
      "obj-343",
      0
     ],
     "destination": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-344",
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
      "obj-345",
      0
     ],
     "destination": [
      "obj-346",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-346",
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
      "obj-347",
      0
     ],
     "destination": [
      "obj-348",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-348",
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
      "obj-349",
      0
     ],
     "destination": [
      "obj-350",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-350",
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
      "obj-351",
      0
     ],
     "destination": [
      "obj-352",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-352",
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
      "obj-353",
      0
     ],
     "destination": [
      "obj-354",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-354",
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
      "obj-355",
      0
     ],
     "destination": [
      "obj-356",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-356",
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
      "obj-358",
      0
     ],
     "destination": [
      "obj-359",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-359",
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
      "obj-357",
      0
     ],
     "destination": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-360",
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
      "obj-362",
      0
     ],
     "destination": [
      "obj-363",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-363",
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
      "obj-364",
      0
     ],
     "destination": [
      "obj-365",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-365",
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
      "obj-366",
      0
     ],
     "destination": [
      "obj-367",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-367",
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
      "obj-368",
      0
     ],
     "destination": [
      "obj-369",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-369",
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
      "obj-370",
      0
     ],
     "destination": [
      "obj-371",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-371",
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
      "obj-372",
      0
     ],
     "destination": [
      "obj-373",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-373",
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
      "obj-374",
      0
     ],
     "destination": [
      "obj-375",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-375",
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
      "obj-376",
      0
     ],
     "destination": [
      "obj-377",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-377",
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
      4
     ],
     "destination": [
      "obj-378",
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
      "obj-379",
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
      "obj-379",
      1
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
      "obj-381",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-381",
      0
     ],
     "destination": [
      "obj-382",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-382",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-383",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-383",
      0
     ],
     "destination": [
      "obj-384",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-384",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-385",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-385",
      0
     ],
     "destination": [
      "obj-386",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-386",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-387",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-387",
      0
     ],
     "destination": [
      "obj-388",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-388",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-389",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-389",
      0
     ],
     "destination": [
      "obj-390",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-390",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-391",
      0
     ],
     "destination": [
      "obj-392",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-392",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-393",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-393",
      0
     ],
     "destination": [
      "obj-394",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-394",
      0
     ],
     "destination": [
      "obj-380",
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
      "obj-396",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-396",
      0
     ],
     "destination": [
      "obj-397",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-397",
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
      "obj-396",
      0
     ],
     "destination": [
      "obj-398",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-398",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-399",
      0
     ],
     "destination": [
      "obj-400",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-400",
      0
     ],
     "destination": [
      "obj-395",
      0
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
      "obj-401",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-401",
      0
     ],
     "destination": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-402",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-403",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-403",
      0
     ],
     "destination": [
      "obj-404",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-404",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-405",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-405",
      0
     ],
     "destination": [
      "obj-406",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-406",
      0
     ],
     "destination": [
      "obj-395",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-284",
      0
     ],
     "destination": [
      "obj-407",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-407",
      0
     ],
     "destination": [
      "obj-408",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-408",
      0
     ],
     "destination": [
      "obj-395",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-334",
      0
     ],
     "destination": [
      "obj-409",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-409",
      0
     ],
     "destination": [
      "obj-410",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-410",
      0
     ],
     "destination": [
      "obj-395",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      3
     ],
     "destination": [
      "obj-395",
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
      "obj-411",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-411",
      1
     ],
     "destination": [
      "obj-412",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-412",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-413",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-413",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-414",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-414",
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
      "obj-414",
      0
     ],
     "destination": [
      "obj-395",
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
      "obj-415",
      1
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
      "obj-415",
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
      "obj-416",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-415",
      0
     ],
     "destination": [
      "obj-416",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-416",
      0
     ],
     "destination": [
      "obj-417",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-417",
      1
     ],
     "destination": [
      "obj-418",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-418",
      0
     ],
     "destination": [
      "obj-419",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-416",
      1
     ],
     "destination": [
      "obj-420",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-420",
      0
     ],
     "destination": [
      "obj-419",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-419",
      0
     ],
     "destination": [
      "obj-421",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-417",
      0
     ],
     "destination": [
      "obj-422",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-421",
      0
     ],
     "destination": [
      "obj-422",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      2
     ],
     "destination": [
      "obj-423",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-423",
      0
     ],
     "destination": [
      "obj-424",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-423",
      1
     ],
     "destination": [
      "obj-425",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-424",
      0
     ],
     "destination": [
      "obj-396",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-425",
      0
     ],
     "destination": [
      "obj-396",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-424",
      0
     ],
     "destination": [
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-425",
      0
     ],
     "destination": [
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      1
     ],
     "destination": [
      "obj-401",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      1
     ],
     "destination": [
      "obj-403",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      1
     ],
     "destination": [
      "obj-405",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      1
     ],
     "destination": [
      "obj-407",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      1
     ],
     "destination": [
      "obj-409",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-422",
      0
     ],
     "destination": [
      "obj-426",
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
      "obj-426",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-426",
      0
     ],
     "destination": [
      "obj-427",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-427",
      0
     ],
     "destination": [
      "obj-428",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-428",
      0
     ],
     "destination": [
      "obj-429",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-428",
      1
     ],
     "destination": [
      "obj-430",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-381",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-381",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-383",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-383",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-385",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-385",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-387",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-387",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-389",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-389",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-429",
      0
     ],
     "destination": [
      "obj-393",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-430",
      0
     ],
     "destination": [
      "obj-393",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-426",
      0
     ],
     "destination": [
      "obj-431",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-431",
      0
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
      "obj-426",
      0
     ],
     "destination": [
      "obj-432",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-432",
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
      "obj-426",
      0
     ],
     "destination": [
      "obj-433",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-433",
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
      "obj-426",
      0
     ],
     "destination": [
      "obj-434",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-434",
      0
     ],
     "destination": [
      "obj-285",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-426",
      0
     ],
     "destination": [
      "obj-435",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-435",
      0
     ],
     "destination": [
      "obj-335",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-438",
      0
     ],
     "destination": [
      "obj-437",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      4
     ],
     "destination": [
      "obj-438",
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
      "obj-439",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-439",
      0
     ],
     "destination": [
      "obj-438",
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
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-440",
      0
     ],
     "destination": [
      "obj-438",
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
      "obj-441",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-441",
      0
     ],
     "destination": [
      "obj-438",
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
      "obj-442",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-442",
      0
     ],
     "destination": [
      "obj-438",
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
      "obj-443",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-443",
      0
     ],
     "destination": [
      "obj-438",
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
      "obj-444",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-444",
      0
     ],
     "destination": [
      "obj-438",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-445",
      0
     ],
     "destination": [
      "obj-446",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-446",
      0
     ],
     "destination": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-447",
      0
     ],
     "destination": [
      "obj-448",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-448",
      0
     ],
     "destination": [
      "obj-449",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-449",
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
      "obj-448",
      1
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
      "obj-448",
      2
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
      "obj-448",
      3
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
      "obj-448",
      4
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
      "obj-448",
      5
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
      "obj-448",
      6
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
      "obj-436",
      0
     ],
     "destination": [
      "obj-450",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-450",
      2
     ],
     "destination": [
      "obj-451",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-451",
      0
     ],
     "destination": [
      "obj-438",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-450",
      1
     ],
     "destination": [
      "obj-446",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-452",
      0
     ],
     "destination": [
      "obj-453",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-453",
      1
     ],
     "destination": [
      "obj-454",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-453",
      0
     ],
     "destination": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-455",
      0
     ],
     "destination": [
      "obj-456",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-456",
      0
     ],
     "destination": [
      "obj-454",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-450",
      1
     ],
     "destination": [
      "obj-455",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-454",
      0
     ],
     "destination": [
      "obj-457",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-457",
      1
     ],
     "destination": [
      "obj-458",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-458",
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
      "obj-457",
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
      "obj-450",
      0
     ],
     "destination": [
      "obj-448",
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
      "obj-436",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-15": [
    "Page",
    "Page",
    0
   ],
   "obj-21": [
    "Pattern Data",
    "Pattern",
    0
   ],
   "obj-23": [
    "Roll",
    "ROLL",
    0
   ],
   "obj-24": [
    "Back",
    "BACK",
    0
   ],
   "obj-25": [
    "Init",
    "INIT",
    0
   ],
   "obj-32": [
    "Mute Kick",
    "M Kick",
    0
   ],
   "obj-35": [
    "Dice Kick",
    "D Kick",
    0
   ],
   "obj-38": [
    "Mute Sub",
    "M Sub",
    0
   ],
   "obj-41": [
    "Dice Sub",
    "D Sub",
    0
   ],
   "obj-44": [
    "Mute Chord",
    "M Chord",
    0
   ],
   "obj-47": [
    "Dice Chord",
    "D Chord",
    0
   ],
   "obj-50": [
    "Mute Pitch",
    "M Pitch",
    0
   ],
   "obj-53": [
    "Dice Pitch",
    "D Pitch",
    0
   ],
   "obj-56": [
    "Mute Open Hat",
    "M Open",
    0
   ],
   "obj-59": [
    "Dice Open Hat",
    "D Open",
    0
   ],
   "obj-62": [
    "Mute Closed Hat",
    "M Cls",
    0
   ],
   "obj-65": [
    "Dice Closed Hat",
    "D Cls",
    0
   ],
   "obj-68": [
    "Mute Hiss",
    "M Hiss",
    0
   ],
   "obj-71": [
    "Dice Hiss",
    "D Hiss",
    0
   ],
   "obj-76": [
    "Pattern Slot",
    "Pattern",
    0
   ],
   "obj-81": [
    "Dub Throw",
    "Throw",
    0
   ],
   "obj-83": [
    "Humanize",
    "Humanize",
    0
   ],
   "obj-84": [
    "Chord Density",
    "Density",
    0
   ],
   "obj-103": [
    "Kick Tune",
    "Tune",
    0
   ],
   "obj-105": [
    "Kick Sweep",
    "Sweep",
    0
   ],
   "obj-107": [
    "Kick Decay",
    "Kick Dec",
    0
   ],
   "obj-109": [
    "Kick Knock",
    "Knock",
    0
   ],
   "obj-111": [
    "Kick Sub Drive",
    "Drive",
    0
   ],
   "obj-113": [
    "Duck Amount",
    "Duck",
    0
   ],
   "obj-115": [
    "Duck Time",
    "Duck Time",
    0
   ],
   "obj-117": [
    "Kick Click Pitch",
    "Chirp",
    0
   ],
   "obj-119": [
    "Kick Sweep Time",
    "Sweep T",
    0
   ],
   "obj-121": [
    "Kick Body",
    "Body",
    0
   ],
   "obj-123": [
    "Kick Click Level",
    "Click",
    0
   ],
   "obj-125": [
    "Kick Attack",
    "Attack",
    0
   ],
   "obj-127": [
    "Kick Hold",
    "Hold",
    0
   ],
   "obj-129": [
    "Kick Knock Tone",
    "Knock T",
    0
   ],
   "obj-131": [
    "Kick Room Send",
    "Room",
    0
   ],
   "obj-152": [
    "Sub Note",
    "Sub Note",
    0
   ],
   "obj-154": [
    "Sub Decay",
    "Sub Dec",
    0
   ],
   "obj-156": [
    "Sub Follows Key",
    "Sub=Key",
    0
   ],
   "obj-158": [
    "Sub Rnd Melody",
    "Sub Mel",
    0
   ],
   "obj-159": [
    "Sub Fine Tune",
    "Fine",
    0
   ],
   "obj-161": [
    "Sub Shape",
    "Shape",
    0
   ],
   "obj-163": [
    "Sub Harmonic",
    "Harm",
    0
   ],
   "obj-165": [
    "Sub Drive Amount",
    "Drive",
    0
   ],
   "obj-167": [
    "Sub Attack",
    "Attack",
    0
   ],
   "obj-169": [
    "Sub Release",
    "Release",
    0
   ],
   "obj-171": [
    "Sub Tone",
    "Tone",
    0
   ],
   "obj-173": [
    "Sub Duck Depth",
    "Duck",
    0
   ],
   "obj-194": [
    "Key",
    "Key",
    0
   ],
   "obj-197": [
    "Scale",
    "Scale",
    0
   ],
   "obj-199": [
    "Chord Detune",
    "Detune",
    0
   ],
   "obj-201": [
    "Stab Decay",
    "Stab Dec",
    0
   ],
   "obj-203": [
    "Filter Cutoff",
    "Cutoff",
    0
   ],
   "obj-205": [
    "Filter Resonance",
    "Res",
    0
   ],
   "obj-207": [
    "Filter LFO Rate",
    "LFO Rate",
    0
   ],
   "obj-209": [
    "Filter LFO Depth",
    "LFO Depth",
    0
   ],
   "obj-211": [
    "Filter LFO Shape",
    "LFO Shape",
    0
   ],
   "obj-213": [
    "Chord Voicing",
    "Voicing",
    0
   ],
   "obj-215": [
    "Chord Octave",
    "Octave",
    0
   ],
   "obj-217": [
    "Chord Voices",
    "Voices",
    0
   ],
   "obj-219": [
    "Filter Env Decay",
    "Env Dec",
    0
   ],
   "obj-221": [
    "Chord Drive",
    "Drive",
    0
   ],
   "obj-223": [
    "Chord Attack",
    "Attack",
    0
   ],
   "obj-225": [
    "Filter Env Amount",
    "Env Amt",
    0
   ],
   "obj-227": [
    "Filter Slope",
    "Slope",
    0
   ],
   "obj-229": [
    "Chord Width",
    "Width",
    0
   ],
   "obj-250": [
    "Open Hat Decay",
    "Open Dec",
    0
   ],
   "obj-252": [
    "Closed Hat Decay",
    "Closed Dec",
    0
   ],
   "obj-254": [
    "Open Hat Level",
    "Open Lvl",
    0
   ],
   "obj-256": [
    "Closed Hat Level",
    "Closed Lvl",
    0
   ],
   "obj-258": [
    "Swing",
    "Swing",
    0
   ],
   "obj-260": [
    "Hat Duck Amount",
    "Hat Duck",
    0
   ],
   "obj-262": [
    "Hat Duck Time",
    "HDuck Time",
    0
   ],
   "obj-264": [
    "Hiss Level",
    "Hiss",
    0
   ],
   "obj-267": [
    "Hat Metal Pitch",
    "Pitch",
    0
   ],
   "obj-269": [
    "Hat Metal Amount",
    "Metal",
    0
   ],
   "obj-271": [
    "Hat Sizzle",
    "Sizzle",
    0
   ],
   "obj-273": [
    "Hat Drive",
    "Drive",
    0
   ],
   "obj-275": [
    "Hat Attack",
    "Attack",
    0
   ],
   "obj-277": [
    "Open Hat Choke",
    "Choke",
    0
   ],
   "obj-279": [
    "Hat Tone",
    "Tone",
    0
   ],
   "obj-281": [
    "Hats Room Send",
    "Room",
    0
   ],
   "obj-301": [
    "Echo Time",
    "Echo Time",
    0
   ],
   "obj-303": [
    "Echo Feedback",
    "Feedback",
    0
   ],
   "obj-305": [
    "Echo Low Cut",
    "Echo LC",
    0
   ],
   "obj-307": [
    "Echo High Cut",
    "Echo HC",
    0
   ],
   "obj-309": [
    "Room Decay",
    "Room Dec",
    0
   ],
   "obj-311": [
    "Room Low Pass",
    "Room LP",
    0
   ],
   "obj-313": [
    "Room Pre-Delay",
    "Pre-Delay",
    0
   ],
   "obj-315": [
    "Room Low Cut",
    "Room LC",
    0
   ],
   "obj-317": [
    "Echo Wow Rate",
    "Wow Rate",
    0
   ],
   "obj-319": [
    "Echo Wow Depth",
    "Wow",
    0
   ],
   "obj-321": [
    "Echo Ping-Pong",
    "PingPong",
    0
   ],
   "obj-323": [
    "Echo Drive",
    "Echo Drv",
    0
   ],
   "obj-325": [
    "Room Diffusion",
    "Diffuse",
    0
   ],
   "obj-327": [
    "Room Size",
    "Size",
    0
   ],
   "obj-329": [
    "Room Motion",
    "Motion",
    0
   ],
   "obj-331": [
    "Hats To Echo",
    "Hats>Echo",
    0
   ],
   "obj-341": [
    "Kick Level",
    "Kick",
    0
   ],
   "obj-343": [
    "Sub Level",
    "Sub",
    0
   ],
   "obj-345": [
    "Chord Level",
    "Chord",
    0
   ],
   "obj-347": [
    "Echo Return",
    "Echo",
    0
   ],
   "obj-349": [
    "Room Return",
    "Room",
    0
   ],
   "obj-351": [
    "Hats Level",
    "Hats",
    0
   ],
   "obj-353": [
    "Master Level",
    "Master",
    0
   ],
   "obj-355": [
    "Limiter Ceiling",
    "Ceiling",
    0
   ],
   "obj-357": [
    "Limiter",
    "LIMIT",
    0
   ],
   "obj-358": [
    "Stems Only",
    "STEMS",
    0
   ],
   "obj-362": [
    "Glue Threshold",
    "Glue Thr",
    0
   ],
   "obj-364": [
    "Glue Ratio",
    "Ratio",
    0
   ],
   "obj-366": [
    "Glue Attack",
    "Attack",
    0
   ],
   "obj-368": [
    "Glue Release",
    "Release",
    0
   ],
   "obj-370": [
    "Glue Makeup",
    "Makeup",
    0
   ],
   "obj-372": [
    "Tilt EQ",
    "Tilt",
    0
   ],
   "obj-374": [
    "Saturate",
    "Saturate",
    0
   ],
   "obj-376": [
    "Stereo Width",
    "Width",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "MIX",
     "parameters": [
      "Kick Level",
      "Sub Level",
      "Chord Level",
      "Echo Return",
      "Room Return",
      "Hats Level",
      "Master Level",
      "Limiter Ceiling"
     ]
    },
    "1": {
     "index": 1,
     "name": "PERFORM",
     "parameters": [
      "Filter Cutoff",
      "Filter LFO Depth",
      "Filter Resonance",
      "Echo Feedback",
      "Room Decay",
      "Duck Amount",
      "Swing",
      "Hiss Level"
     ]
    },
    "2": {
     "index": 2,
     "name": "KICK/SUB",
     "parameters": [
      "Kick Tune",
      "Kick Sweep",
      "Kick Decay",
      "Kick Knock",
      "Sub Note",
      "Kick Sub Drive",
      "Duck Amount",
      "Duck Time"
     ]
    },
    "3": {
     "index": 3,
     "name": "CHORD/FILTER",
     "parameters": [
      "Key",
      "Chord Detune",
      "Stab Decay",
      "Filter Cutoff",
      "Filter Resonance",
      "Filter LFO Rate",
      "Filter LFO Depth",
      "Filter LFO Shape"
     ]
    },
    "4": {
     "index": 4,
     "name": "ECHO/ROOM",
     "parameters": [
      "Echo Time",
      "Echo Feedback",
      "Echo Low Cut",
      "Echo High Cut",
      "Room Decay",
      "Room Low Pass",
      "Room Pre-Delay",
      "Room Low Cut"
     ]
    },
    "5": {
     "index": 5,
     "name": "HATS",
     "parameters": [
      "Open Hat Decay",
      "Closed Hat Decay",
      "Open Hat Level",
      "Closed Hat Level",
      "Swing",
      "Hat Duck Amount",
      "Hat Duck Time",
      "Hiss Level"
     ]
    },
    "6": {
     "index": 6,
     "name": "MASTER",
     "parameters": [
      "Glue Threshold",
      "Glue Ratio",
      "Glue Attack",
      "Glue Release",
      "Glue Makeup",
      "Tilt EQ",
      "Saturate",
      "Stereo Width"
     ]
    },
    "7": {
     "index": 7,
     "name": "LANE DICE",
     "parameters": [
      "Dice Kick",
      "Dice Sub",
      "Dice Chord",
      "Dice Pitch",
      "Dice Open Hat",
      "Dice Closed Hat",
      "Dice Hiss",
      "Roll"
     ]
    },
    "8": {
     "index": 8,
     "name": "GROOVE",
     "parameters": [
      "Pattern Slot",
      "Dub Throw",
      "Humanize",
      "Swing",
      "Chord Density",
      "Scale",
      "Key",
      "Chord Voicing"
     ]
    },
    "9": {
     "index": 9,
     "name": "SYN KICK",
     "parameters": [
      "Kick Click Pitch",
      "Kick Sweep Time",
      "Kick Body",
      "Kick Click Level",
      "Kick Attack",
      "Kick Hold",
      "Kick Knock Tone",
      "Kick Room Send"
     ]
    },
    "10": {
     "index": 10,
     "name": "SYN SUB",
     "parameters": [
      "Sub Fine Tune",
      "Sub Shape",
      "Sub Harmonic",
      "Sub Drive Amount",
      "Sub Attack",
      "Sub Release",
      "Sub Tone",
      "Sub Duck Depth"
     ]
    },
    "11": {
     "index": 11,
     "name": "SYN CHORD",
     "parameters": [
      "Chord Octave",
      "Chord Voices",
      "Filter Env Decay",
      "Chord Drive",
      "Chord Attack",
      "Filter Env Amount",
      "Filter Slope",
      "Chord Width"
     ]
    },
    "12": {
     "index": 12,
     "name": "SYN HATS",
     "parameters": [
      "Hat Metal Pitch",
      "Hat Metal Amount",
      "Hat Sizzle",
      "Hat Drive",
      "Hat Attack",
      "Open Hat Choke",
      "Hat Tone",
      "Hats Room Send"
     ]
    },
    "13": {
     "index": 13,
     "name": "SYN ECHO",
     "parameters": [
      "Echo Wow Rate",
      "Echo Wow Depth",
      "Echo Ping-Pong",
      "Echo Drive",
      "Room Diffusion",
      "Room Size",
      "Room Motion",
      "Hats To Echo"
     ]
    },
    "14": {
     "index": 14,
     "name": "MUTES",
     "parameters": [
      "Mute Kick",
      "Mute Sub",
      "Mute Chord",
      "Mute Pitch",
      "Mute Open Hat",
      "Mute Closed Hat",
      "Mute Hiss",
      "Stems Only"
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
    "name": "nb_engine.js",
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
    "name": "nb_meters.js",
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
   },
   {
    "name": "nb_view.js",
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
   "amxdtype": 1768515945,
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