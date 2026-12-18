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
   662.0,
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
  "devicewidth": 662.0,
  "description": "KISTJE - a drum kit from a folder of samples",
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
     "text": "js kj_core.js",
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
     "text": "pattr kj_data",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      1040,
      20,
      120,
      22
     ],
     "varname": "kj_data",
     "saved_object_attributes": {
      "parameter_enable": 1,
      "type": "symbol"
     },
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kistje Data",
       "parameter_shortname": "Data",
       "parameter_type": 3,
       "parameter_invisible": 1,
       "parameter_initial_enable": 0
      }
     },
     "id": "obj-7"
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
      1210,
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
     "text": "conformpath native boot",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "int"
     ],
     "patching_rect": [
      20,
      60,
      120,
      22
     ],
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend nativeroot",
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
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "makenote 110 400",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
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
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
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
     "text": "midiformat",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      700,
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
     "text": "KISTJE",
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
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v1.0.8",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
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
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1. SAMPLES",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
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
     "varname": "samples_head",
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend folder_in",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "FOLDER",
     "texton": "FOLDER",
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
      43.0,
      66.0,
      17.0
     ],
     "varname": "btn_choose",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Folder",
       "parameter_shortname": "FOLDER",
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
     "annotation": "Choose a folder with samples (wav, aif, flac, mp3, ogg). Folders inside it are searched too.",
     "annotation_name": "FOLDER",
     "id": "obj-18"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      530,
      100,
      120,
      22
     ],
     "id": "obj-20"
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
      100,
      80,
      22
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "opendialog fold",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "patching_rect": [
      870,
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
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "bang",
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
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "live.drop",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "decodemode": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sample Drop",
       "parameter_shortname": "Drop",
       "parameter_type": 4,
       "parameter_invisible": 1,
       "parameter_modmode": 0
      }
     },
     "patching_rect": [
      20,
      140,
      90,
      34
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      63.0,
      90.0,
      30.0
     ],
     "varname": "drop",
     "legend": "or drop ONE sample",
     "fontsize": 8.0,
     "annotation": "Drop one sample from Live's browser or Finder here: KISTJE uses all samples in the folder it is in. (Live does not let devices take a dropped folder.) Then press UP to use the folder above it.",
     "annotation_name": "Drop samples",
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "conformpath max boot",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "int"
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
     "maxclass": "newobj",
     "text": "route name count",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      360,
      140,
      120,
      22
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "drop a folder",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      140,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      99.0,
      86.0,
      13.0
     ],
     "fontsize": 9.0,
     "fontface": 1,
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "varname": "folder_name",
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "from Finder here",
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
      6.0,
      113.0,
      86.0,
      13.0
     ],
     "fontsize": 8.5,
     "fontface": 0,
     "textcolor": [
      0.557,
      0.557,
      0.557,
      1.0
     ],
     "varname": "folder_count",
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "dropfile",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      140,
      66,
      34
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      95.0,
      90.0,
      36.0
     ],
     "varname": "folder_drop",
     "annotation": "Drop a whole folder from Finder (or Explorer) here. From Live's browser, drop one sample on the box above instead.",
     "annotation_name": "Drop a folder",
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "UP",
     "texton": "UP",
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
      72.0,
      43.0,
      22.0,
      17.0
     ],
     "varname": "btn_up",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Up",
       "parameter_shortname": "UP",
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
     "annotation": "Use the folder one level higher, with all folders inside it. Handy after dropping a sample: drop a kick from the Kicks folder, press UP, and the whole sample pack is used.",
     "annotation_name": "UP",
     "id": "obj-31"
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
      140,
      120,
      22
     ],
     "id": "obj-32"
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
      180,
      120,
      22
     ],
     "id": "obj-33"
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
      180,
      80,
      22
     ],
     "id": "obj-34"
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
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "up",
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
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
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
      90,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      134.0,
      90.0,
      16.0
     ],
     "varname": "pick_mode",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "BY NAME (normal): a pad only gets samples whose name or folder says what it is (kick on KICK, clap on CLAP, hats on the hat pads ...). MIX: any sample can land on any pad, for surprises.",
     "annotation_name": "Pick",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Pick",
       "parameter_shortname": "Pick",
       "parameter_type": 2,
       "parameter_enum": [
        "BY NAME",
        "MIX"
       ],
       "parameter_mmax": 1.0,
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
     "text": "prepend anysample",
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      180,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      1.0,
      480.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_pads",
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
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "kj_view.js",
     "jsarguments": [
      "pads"
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1210,
      180,
      472.0,
      140.0
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      5.0,
      472.0,
      140.0
     ],
     "varname": "view_pads",
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      220,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      148.0,
      472.0,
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
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "2. MAKE KIT",
     "texton": "2. MAKE KIT",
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
      582.0,
      5.0,
      76.0,
      60.0
     ],
     "varname": "btn_make",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Make Kit",
       "parameter_shortname": "MAKE KIT",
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
     "annotation": "Gives every pad that is not locked a random sample from your folder that fits it. The first time, a Drum Rack is added right after KISTJE. Press again for a new kit; locked pads stay.",
     "annotation_name": "2. MAKE KIT",
     "id": "obj-42",
     "fontsize": 11.0,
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
     "bgoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "activebgoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textoncolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ],
     "activetextoncolor": [
      0.07,
      0.07,
      0.07,
      1.0
     ]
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
      220,
      120,
      22
     ],
     "id": "obj-43"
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
      220,
      120,
      22
     ],
     "id": "obj-44"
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
      220,
      80,
      22
     ],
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
     "maxclass": "newobj",
     "text": "delay 40",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1040,
      220,
      120,
      22
     ],
     "id": "obj-47"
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
      1210,
      220,
      80,
      22
     ],
     "id": "obj-48"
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
      20,
      260,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      582.0,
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
     "annotation": "Undoes the last MAKE KIT or RND (up to 20 steps). After the very first MAKE KIT it removes the Drum Rack again.",
     "annotation_name": "BACK",
     "id": "obj-49"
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
      260,
      120,
      22
     ],
     "id": "obj-50"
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
      360,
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
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      260,
      80,
      22
     ],
     "id": "obj-52"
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
     "id": "obj-53"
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
      870,
      260,
      80,
      22
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "3. Click a pad to",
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
      582.0,
      96.0,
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
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "hear it. RND = an-",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      260,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      582.0,
      106.5,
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
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "other sample for",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      300,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      582.0,
      117.0,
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
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "that pad. LOCK =",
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
      582.0,
      127.5,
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
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "keep it.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      300,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      582.0,
      138.0,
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
     "varname": "hint_4",
     "id": "obj-59"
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
      "obj-3",
      2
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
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
      "obj-11",
      1
     ],
     "destination": [
      "obj-12",
      1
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
      "obj-13",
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
      "obj-17",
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
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      1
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
      "obj-17",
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
      "obj-17",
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
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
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
      "obj-30",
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
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      1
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
      "obj-3",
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
      "obj-3",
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
      "obj-42",
      0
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
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      1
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
      "obj-3",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-7": [
    "Kistje Data",
    "Data",
    0
   ],
   "obj-18": [
    "Btn Folder",
    "FOLDER",
    0
   ],
   "obj-25": [
    "Sample Drop",
    "Drop",
    0
   ],
   "obj-31": [
    "Btn Up",
    "UP",
    0
   ],
   "obj-37": [
    "Pick",
    "Pick",
    0
   ],
   "obj-42": [
    "Btn Make Kit",
    "MAKE KIT",
    0
   ],
   "obj-49": [
    "Btn Back",
    "BACK",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "Btn Make Kit",
      "Btn Back",
      "Pick",
      "-",
      "-",
      "-",
      "-",
      "-"
     ]
    }
   },
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "kj_core.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "kj_view.js",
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