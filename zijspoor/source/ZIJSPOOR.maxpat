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
   812.0,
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
  "devicewidth": 812.0,
  "description": "ZIJSPOOR - four variants of a MIDI clip, one change each",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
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
      20,
      20,
      120,
      22
     ],
     "id": "obj-1"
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
      190,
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
     "text": "js zs_core.js",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      360,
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
      530,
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
      700,
      20,
      120,
      22
     ],
     "id": "obj-5"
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
      870,
      20,
      80,
      22
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "metro 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1040,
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
      1210,
      20,
      80,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "tick",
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
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pattr zs_data",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      190,
      60,
      120,
      22
     ],
     "varname": "zs_data",
     "saved_object_attributes": {
      "parameter_enable": 1,
      "type": "symbol"
     },
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Zijspoor Data",
       "parameter_shortname": "Data",
       "parameter_type": 3,
       "parameter_invisible": 1,
       "parameter_initial_enable": 0
      }
     },
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend data",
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
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ZIJSPOOR",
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
      90.0,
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
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v1.6.0",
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
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1. CLICK A CLIP",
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
      30.0,
      90.0,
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
     "varname": "src_head",
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "2. GET CLIP",
     "texton": "2. GET CLIP",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1040,
      60,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      43.0,
      90.0,
      17.0
     ],
     "varname": "btn_grab",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Get Clip",
       "parameter_shortname": "GET CLIP",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 2,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "annotation": "Takes the MIDI clip you selected in Session view as the source. The source itself is never changed.",
     "annotation_name": "2. GET CLIP",
     "id": "obj-15"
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
      1210,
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      20,
      100,
      120,
      22
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "set 0",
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
     "id": "obj-18"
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
      100,
      120,
      22
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "grab",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      100,
      80,
      22
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "no clip yet",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      100,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      62.0,
      90.0,
      24.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "varname": "src_name",
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STYLE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      100,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      88.0,
      90.0,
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
     "varname": "style_head",
     "id": "obj-22"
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
      100,
      90,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      101.0,
      90.0,
      15.0
     ],
     "varname": "style_kind",
     "annotation": "A starting point for the STYLE SETTINGS on the right: choosing a style fills them in, then you can change them yourself. Free: plain changes. Dub techno: offbeat, short stabs or long notes, root and fifth. House: offbeat, a little swing, short notes. Techno: straight, accents on the beat, very short notes. Hip hop: lazy swing, longer notes, a played feel. Works with any MIDI clip.",
     "annotation_name": "Style",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Style",
       "parameter_shortname": "Style",
       "parameter_type": 2,
       "parameter_enum": [
        "Free",
        "Dub techno",
        "House",
        "Techno",
        "Hip hop"
       ],
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend stylekind",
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
     "id": "obj-24"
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
      140,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      119.0,
      44.0,
      48.0
     ],
     "varname": "amount",
     "annotation": "How many of the notes change in each variant. Low = a small change, high = a big one.",
     "annotation_name": "Amount",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Amount",
       "parameter_shortname": "Amount",
       "parameter_type": 0,
       "parameter_mmin": 5.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        25.0
       ]
      }
     },
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend amt",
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
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "of the notes",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      140,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      50.0,
      150.0,
      46.0,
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
     "varname": "amount_hint",
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      140,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      1.0,
      470.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_cells",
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
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "zs_view.js",
     "jsarguments": [
      "cells"
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      700,
      140,
      462.0,
      104.0
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      5.0,
      462.0,
      104.0
     ],
     "varname": "view_cells",
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "STOP",
     "texton": "STOP",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      140,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      130.0,
      89.2,
      15.0
     ],
     "varname": "btn_stop",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Stop",
       "parameter_shortname": "STOP",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 2,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "annotation": "Stops the clips on the source track.",
     "annotation_name": "STOP",
     "id": "obj-30"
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
      140,
      120,
      22
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1210,
      140,
      120,
      22
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      180,
      80,
      22
     ],
     "id": "obj-33"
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
      180,
      120,
      22
     ],
     "id": "obj-34"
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
      360,
      180,
      80,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Each variant changes:",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      180,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      113.0,
      89.2,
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
     "varname": "vchange_hint",
     "id": "obj-36"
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
      700,
      180,
      89.2,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      195.2,
      112.0,
      89.2,
      15.0
     ],
     "varname": "change_a",
     "annotation": "What variant A changes. Other notes = notes move to a neighbour note that is already in your clip (stays in key). Octave = notes jump an octave. Timing = notes move a 16th or two. Note length = longer or shorter. Velocity = louder or softer. Gaps = notes are taken out. Extra hits = softer copies of notes on free 16ths close by. On a drum track, Other notes and Octave add extra hits instead (another note would be another drum sound).",
     "annotation_name": "Change A",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Change A",
       "parameter_shortname": "Chg A",
       "parameter_type": 2,
       "parameter_enum": [
        "Other notes",
        "Octave",
        "Timing",
        "Note length",
        "Velocity",
        "Gaps",
        "Extra hits"
       ],
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vchange 0",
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
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "LOCK",
     "texton": "LOCK",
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
      195.2,
      130.0,
      89.2,
      15.0
     ],
     "varname": "lock_a",
     "parameter_enable": 1,
     "annotation": "Locked: MAKE keeps variant A as it is and CLEAR does not delete it. Lock the ones you like, then press MAKE again for new tries of the others.",
     "annotation_name": "Lock A",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Lock A",
       "parameter_shortname": "LOCK",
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
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lock 0",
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
     "id": "obj-40"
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
      20,
      220,
      89.2,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      288.4,
      112.0,
      89.2,
      15.0
     ],
     "varname": "change_b",
     "annotation": "What variant B changes. Other notes = notes move to a neighbour note that is already in your clip (stays in key). Octave = notes jump an octave. Timing = notes move a 16th or two. Note length = longer or shorter. Velocity = louder or softer. Gaps = notes are taken out. Extra hits = softer copies of notes on free 16ths close by. On a drum track, Other notes and Octave add extra hits instead (another note would be another drum sound).",
     "annotation_name": "Change B",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Change B",
       "parameter_shortname": "Chg B",
       "parameter_type": 2,
       "parameter_enum": [
        "Other notes",
        "Octave",
        "Timing",
        "Note length",
        "Velocity",
        "Gaps",
        "Extra hits"
       ],
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ]
      }
     },
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vchange 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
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
     "text": "LOCK",
     "texton": "LOCK",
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
      288.4,
      130.0,
      89.2,
      15.0
     ],
     "varname": "lock_b",
     "parameter_enable": 1,
     "annotation": "Locked: MAKE keeps variant B as it is and CLEAR does not delete it. Lock the ones you like, then press MAKE again for new tries of the others.",
     "annotation_name": "Lock B",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Lock B",
       "parameter_shortname": "LOCK",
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
     "text": "prepend lock 1",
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
      700,
      220,
      89.2,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      381.6,
      112.0,
      89.2,
      15.0
     ],
     "varname": "change_c",
     "annotation": "What variant C changes. Other notes = notes move to a neighbour note that is already in your clip (stays in key). Octave = notes jump an octave. Timing = notes move a 16th or two. Note length = longer or shorter. Velocity = louder or softer. Gaps = notes are taken out. Extra hits = softer copies of notes on free 16ths close by. On a drum track, Other notes and Octave add extra hits instead (another note would be another drum sound).",
     "annotation_name": "Change C",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Change C",
       "parameter_shortname": "Chg C",
       "parameter_type": 2,
       "parameter_enum": [
        "Other notes",
        "Octave",
        "Timing",
        "Note length",
        "Velocity",
        "Gaps",
        "Extra hits"
       ],
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        3.0
       ]
      }
     },
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vchange 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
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
     "mode": 1,
     "text": "LOCK",
     "texton": "LOCK",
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
      381.6,
      130.0,
      89.2,
      15.0
     ],
     "varname": "lock_c",
     "parameter_enable": 1,
     "annotation": "Locked: MAKE keeps variant C as it is and CLEAR does not delete it. Lock the ones you like, then press MAKE again for new tries of the others.",
     "annotation_name": "Lock C",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Lock C",
       "parameter_shortname": "LOCK",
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
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lock 2",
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
     "id": "obj-48"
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
      20,
      260,
      89.2,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      474.8,
      112.0,
      89.2,
      15.0
     ],
     "varname": "change_d",
     "annotation": "What variant D changes. Other notes = notes move to a neighbour note that is already in your clip (stays in key). Octave = notes jump an octave. Timing = notes move a 16th or two. Note length = longer or shorter. Velocity = louder or softer. Gaps = notes are taken out. Extra hits = softer copies of notes on free 16ths close by. On a drum track, Other notes and Octave add extra hits instead (another note would be another drum sound).",
     "annotation_name": "Change D",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Change D",
       "parameter_shortname": "Chg D",
       "parameter_type": 2,
       "parameter_enum": [
        "Other notes",
        "Octave",
        "Timing",
        "Note length",
        "Velocity",
        "Gaps",
        "Extra hits"
       ],
       "parameter_mmax": 6.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        5.0
       ]
      }
     },
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vchange 3",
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
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "LOCK",
     "texton": "LOCK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360,
      260,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      474.8,
      130.0,
      89.2,
      15.0
     ],
     "varname": "lock_d",
     "parameter_enable": 1,
     "annotation": "Locked: MAKE keeps variant D as it is and CLEAR does not delete it. Lock the ones you like, then press MAKE again for new tries of the others.",
     "annotation_name": "Lock D",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Lock D",
       "parameter_shortname": "LOCK",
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
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lock 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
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
     "text": "",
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
      102.0,
      148.0,
      462.0,
      14.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "status",
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "3. MAKE",
     "texton": "3. MAKE",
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
      572.0,
      5.0,
      76.0,
      60.0
     ],
     "varname": "btn_make",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Make",
       "parameter_shortname": "MAKE",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 2,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "annotation": "Makes variants A-D of the source clip in the empty clip slots below it (new scenes are added at the end when there is no room). Press again for new tries; locked variants stay. Ctrl/Cmd+Z undoes.",
     "annotation_name": "3. MAKE",
     "id": "obj-54",
     "fontsize": 13.0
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
      260,
      120,
      22
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1210,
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
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      300,
      80,
      22
     ],
     "id": "obj-57"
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
      300,
      120,
      22
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "make",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      300,
      80,
      22
     ],
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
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
      300,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      572.0,
      70.0,
      76.0,
      17.0
     ],
     "varname": "btn_back",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Back",
       "parameter_shortname": "BACK",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 2,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "annotation": "Puts the variants back as they were before the last MAKE, in one click (instead of pressing Ctrl/Cmd+Z many times). Works once after each MAKE.",
     "annotation_name": "BACK",
     "id": "obj-60"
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
      700,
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      870,
      300,
      120,
      22
     ],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "set 0",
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
     "id": "obj-63"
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
      300,
      120,
      22
     ],
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "goback",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      340,
      80,
      22
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "CLEAR",
     "texton": "CLEAR",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      340,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      572.0,
      91.0,
      76.0,
      17.0
     ],
     "varname": "btn_clear",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Clear",
       "parameter_shortname": "CLEAR",
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1.0,
       "parameter_invisible": 2,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "annotation": "Deletes variants A-D that are not locked. The source clip stays.",
     "annotation_name": "CLEAR",
     "id": "obj-66"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      530,
      340,
      120,
      22
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      340,
      80,
      22
     ],
     "id": "obj-69"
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
      340,
      120,
      22
     ],
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "clear",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      340,
      80,
      22
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "4. Click a picture",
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
      572.0,
      120.0,
      78.0,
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
     "varname": "hint_0",
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "to listen. LOCK the",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      572.0,
      130.5,
      78.0,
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
     "varname": "hint_1",
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ones you like, then",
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
      572.0,
      141.0,
      78.0,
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
     "varname": "hint_2",
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MAKE again.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      572.0,
      151.5,
      78.0,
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
     "varname": "hint_3",
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      380,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      652.0,
      1.0,
      156.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_settings",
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
     "text": "STYLE SETTINGS",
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
      656.0,
      3.0,
      148.0,
      13.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "settings_head",
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route swing offbeat human lens accent fifth",
     "numinlets": 1,
     "numoutlets": 7,
     "outlettype": [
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
      380,
      120,
      22
     ],
     "id": "obj-78"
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
      380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      656.0,
      17.0,
      44.0,
      48.0
     ],
     "varname": "set_swing",
     "annotation": "Timing: how late the in-between 16ths are played. 0 = straight, 100 = very lazy. Used by Timing.",
     "annotation_name": "Swing",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Swing",
       "parameter_shortname": "Swing",
       "parameter_type": 1,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-79"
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
      380,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      708.0,
      17.0,
      44.0,
      48.0
     ],
     "varname": "set_offbeat",
     "annotation": "Timing: where moved notes like to land. 0 = on the beat, 50 = anywhere, 100 = on the offbeat (the 'and'). Used by Timing.",
     "annotation_name": "Offbeat",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Offbeat",
       "parameter_shortname": "Offbeat",
       "parameter_type": 1,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        50.0
       ]
      }
     },
     "id": "obj-80"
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
      420,
      44,
      48
     ],
     "presentation": 1,
     "presentation_rect": [
      760.0,
      17.0,
      44.0,
      48.0
     ],
     "varname": "set_human",
     "annotation": "Velocity: random softer and louder, for a played feel. 0 = none. Used by Velocity.",
     "annotation_name": "Human",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Human",
       "parameter_shortname": "Human",
       "parameter_type": 1,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_unitstyle": 5,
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
     "maxclass": "comment",
     "text": "Lengths",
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
      656.0,
      69.0,
      60.0,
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
     "varname": "lens_head",
     "id": "obj-82"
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
      148.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      656.0,
      82.0,
      148.0,
      15.0
     ],
     "varname": "set_lens",
     "annotation": "Note length: which lengths the notes get. Free = twice as long or half as long. Short + long = short stabs or long held notes.",
     "annotation_name": "Lengths",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Lengths",
       "parameter_shortname": "Lengths",
       "parameter_type": 2,
       "parameter_enum": [
        "Free (x2 / half)",
        "Very short",
        "Short",
        "Medium",
        "Long",
        "Short + long"
       ],
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Accent",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      656.0,
      100.0,
      60.0,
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
     "varname": "accent_head",
     "id": "obj-84"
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
      700,
      420,
      148.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      656.0,
      113.0,
      148.0,
      15.0
     ],
     "varname": "set_accent",
     "annotation": "Which notes get louder (Velocity) and which notes Gaps keeps: the ones on the beat, or the ones on the offbeat.",
     "annotation_name": "Accent",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Accent",
       "parameter_shortname": "Accent",
       "parameter_type": 2,
       "parameter_enum": [
        "None",
        "On the beat",
        "Offbeat"
       ],
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "ROOT + FIFTH",
     "texton": "ROOT + FIFTH",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      420,
      80,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      656.0,
      134.0,
      148.0,
      16.0
     ],
     "varname": "set_fifth",
     "parameter_enable": 1,
     "fontsize": 8.5,
     "annotation": "Other notes: prefer the root, fifth and octave of the lowest note in your clip. Off = any neighbour note that is in your clip.",
     "annotation_name": "Root + Fifth",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Root + Fifth",
       "parameter_shortname": "Root5",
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
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STYLE fills these in.",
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
      656.0,
      152.0,
      148.0,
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
     "varname": "settings_hint",
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt swing",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      420,
      120,
      22
     ],
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt offbeat",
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
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt human",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      460,
      120,
      22
     ],
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt lens",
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
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt accent",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      460,
      120,
      22
     ],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend opt fifth",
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
     "id": "obj-93"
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
      "obj-5",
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
      "obj-8",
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      2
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
      "obj-3",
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
      "obj-15",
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
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      1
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      3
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
      "obj-23",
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
      "obj-5",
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
      "obj-25",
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
      "obj-5",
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
      "obj-3",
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
      "obj-3",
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
      0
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
      "obj-30",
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
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      1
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
      "obj-3",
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
      "obj-38",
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
      "obj-3",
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
      "obj-37",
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
      "obj-3",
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
      "obj-39",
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
      "obj-5",
      1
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
      "obj-3",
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
      "obj-43",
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
      "obj-3",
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
      "obj-45",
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
      "obj-3",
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
      "obj-50",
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
      "obj-3",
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
      "obj-49",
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
      "obj-3",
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
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-53",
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
      "obj-56",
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
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      1
     ],
     "destination": [
      "obj-59",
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
      "obj-3",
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
      "obj-60",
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
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      1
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
      "obj-3",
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
      "obj-66",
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
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      1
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      4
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
      "obj-79",
      0
     ],
     "destination": [
      "obj-88",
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
      "obj-3",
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
      "obj-79",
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
      "obj-80",
      0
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
      "obj-89",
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
      "obj-5",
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
      "obj-78",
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
      "obj-81",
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
      "obj-3",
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
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      2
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
      "obj-83",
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
      "obj-5",
      1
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
      "obj-78",
      3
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
      "obj-85",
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
      "obj-3",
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
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      4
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
      "obj-86",
      0
     ],
     "destination": [
      "obj-93",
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
      "obj-3",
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
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      5
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-10": [
    "Zijspoor Data",
    "Data",
    0
   ],
   "obj-15": [
    "Btn Get Clip",
    "GET CLIP",
    0
   ],
   "obj-23": [
    "Style",
    "Style",
    0
   ],
   "obj-25": [
    "Amount",
    "Amount",
    0
   ],
   "obj-30": [
    "Btn Stop",
    "STOP",
    0
   ],
   "obj-37": [
    "Change A",
    "Chg A",
    0
   ],
   "obj-39": [
    "Lock A",
    "LOCK",
    0
   ],
   "obj-41": [
    "Change B",
    "Chg B",
    0
   ],
   "obj-43": [
    "Lock B",
    "LOCK",
    0
   ],
   "obj-45": [
    "Change C",
    "Chg C",
    0
   ],
   "obj-47": [
    "Lock C",
    "LOCK",
    0
   ],
   "obj-49": [
    "Change D",
    "Chg D",
    0
   ],
   "obj-51": [
    "Lock D",
    "LOCK",
    0
   ],
   "obj-54": [
    "Btn Make",
    "MAKE",
    0
   ],
   "obj-60": [
    "Btn Back",
    "BACK",
    0
   ],
   "obj-66": [
    "Btn Clear",
    "CLEAR",
    0
   ],
   "obj-79": [
    "Swing",
    "Swing",
    0
   ],
   "obj-80": [
    "Offbeat",
    "Offbeat",
    0
   ],
   "obj-81": [
    "Human",
    "Human",
    0
   ],
   "obj-83": [
    "Lengths",
    "Lengths",
    0
   ],
   "obj-85": [
    "Accent",
    "Accent",
    0
   ],
   "obj-86": [
    "Root + Fifth",
    "Root5",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "Amount",
      "Style",
      "Change A",
      "Change B",
      "Change C",
      "Change D",
      "Swing",
      "Offbeat"
     ]
    }
   },
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "zs_core.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "zs_view.js",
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