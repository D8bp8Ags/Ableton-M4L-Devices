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
   1300.0,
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
  "devicewidth": 1300.0,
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
     "text": "midiparse",
     "numinlets": 1,
     "numoutlets": 8,
     "outlettype": [
      "",
      "",
      "",
      "int",
      "int",
      "int",
      "int",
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
     "text": "midiformat",
     "numinlets": 7,
     "numoutlets": 1,
     "outlettype": [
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
     "text": "route 46",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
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
     "maxclass": "newobj",
     "text": "prepend 46",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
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
     "text": "gate 2 1",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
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
     "maxclass": "newobj",
     "text": "pipe 0 0 1",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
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
     "text": "js kj_core.js",
     "numinlets": 1,
     "numoutlets": 16,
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
      ""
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
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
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
     "text": "t b b b",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      "bang"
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
     "maxclass": "message",
     "text": "ready_in",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      60,
      80,
      22
     ],
     "id": "obj-12"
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
      700,
      60,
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
     "id": "obj-13"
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
      870,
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
     "text": "conformpath native boot",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "int"
     ],
     "patching_rect": [
      1040,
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
     "text": "prepend nativeroot",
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
     "id": "obj-16"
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
     "maxclass": "newobj",
     "text": "pack 0 0",
     "numinlets": 2,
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
     "id": "obj-18"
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
     "maxclass": "comment",
     "text": "KISTJE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      100,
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
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v1.23.0",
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
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1. SAMPLES",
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
     "id": "obj-22"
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
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "patching_rect": [
      1210,
      100,
      90,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      43.0,
      90.0,
      17.0
     ],
     "varname": "places",
     "items": [
      "choose samples"
     ],
     "fontsize": 9.0,
     "fontname": "Arial Bold",
     "arrow": 1,
     "parameter_enable": 0,
     "bgcolor": [
      0.3,
      0.3,
      0.3,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.3,
      0.3,
      0.3,
      1.0
     ],
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "color": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "elementcolor": [
      0.3,
      0.3,
      0.3,
      1.0
     ],
     "annotation": "Your sample folders: the folders in Places in Live's browser, the samples in your User Library, Ableton's packs, and folders you added with ADD FOLDER (also with the folders inside them). Pick one and press MAKE KIT.",
     "annotation_name": "Samples",
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend place",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      140,
      120,
      22
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "ADD FOLDER",
     "texton": "ADD FOLDER",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      140,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      63.0,
      90.0,
      15.0
     ],
     "varname": "btn_add",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Add Folder",
       "parameter_shortname": "ADD FOLDER",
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
     "annotation": "Add any folder with samples to the list (a sample pack, your own sample folder ...). KISTJE remembers it in every Set.",
     "annotation_name": "ADD FOLDER",
     "id": "obj-26"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      530,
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
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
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
     "text": "opendialog fold",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "patching_rect": [
      870,
      140,
      120,
      22
     ],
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
     "maxclass": "message",
     "text": "bang",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      140,
      80,
      22
     ],
     "id": "obj-32"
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
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      190,
      180,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      86.0,
      86.0,
      26.0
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
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      180,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      6.0,
      114.0,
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
     "id": "obj-35"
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
      530,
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
     "id": "obj-36"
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
      700,
      180,
      120,
      22
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      180,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      98.0,
      1.0,
      700.0,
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
     "id": "obj-38"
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
      1040,
      180,
      692.0,
      140.0
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      5.0,
      692.0,
      140.0
     ],
     "varname": "view_pads",
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      180,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      102.0,
      148.0,
      692.0,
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
     "id": "obj-40"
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
      20,
      220,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      802.0,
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
     "annotation": "Gives every pad that is not locked a random sample from your folder that fits it. The first time, a kit rack (KISTJE KITS, a Drum Rack per kit) is added right after KISTJE. Press again for a new kit; locked pads stay.",
     "annotation_name": "2. MAKE KIT",
     "id": "obj-41",
     "fontsize": 11.0,
     "bgcolor": [
      0.3,
      0.3,
      0.3,
      1.0
     ],
     "activebgcolor": [
      0.953,
      0.694,
      0.4,
      1.0
     ],
     "textcolor": [
      0.6,
      0.6,
      0.6,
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
     "maxclass": "newobj",
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      220,
      80,
      22
     ],
     "id": "obj-44"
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
     "id": "obj-45"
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
     "maxclass": "message",
     "text": "make",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      220,
      80,
      22
     ],
     "id": "obj-47"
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
      802.0,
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
     "annotation": "Undoes the last MAKE KIT or RND (up to 20 steps). After the very first MAKE KIT it removes the kit rack again.",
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
      802.0,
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
      802.0,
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
     "text": "other sample. LOCK",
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
      802.0,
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
     "text": "= keep it. MUTE =",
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
      802.0,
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
     "text": "silent. Heart =",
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
      802.0,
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
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "favourite.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      530,
      300,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      802.0,
      148.5,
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
     "varname": "hint_5",
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      300,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      882.0,
      1.0,
      150.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_kit",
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
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KIT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      300,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      4.0,
      30.0,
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
     "varname": "kit_head",
     "id": "obj-62"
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
      1040,
      300,
      80.0,
      13.0
     ],
     "presentation": 1,
     "presentation_rect": [
      948.0,
      3.0,
      80.0,
      13.0
     ],
     "varname": "kit_when",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "When a change happens (MAKE KIT, RND, a kit switch). NOW: right away. BEAT: while Live plays, on the next beat, so the groove keeps going.",
     "annotation_name": "When",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "When",
       "parameter_shortname": "When",
       "parameter_type": 2,
       "parameter_enum": [
        "NOW",
        "BEAT"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend kitwhen",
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
     "id": "obj-64"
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
      20,
      340,
      142.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      17.0,
      142.0,
      18.0
     ],
     "varname": "kit_abc",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "Three kits. Switch to B or C and it starts as a copy of this kit; change it with RND or MAKE KIT. Each kit has its own Drum Rack, so switching loads nothing: it only turns the other kit on.",
     "annotation_name": "Kit",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kit",
       "parameter_shortname": "Kit",
       "parameter_type": 2,
       "parameter_enum": [
        "A",
        "B",
        "C"
       ],
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend kit",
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
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RND GIVES",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      340,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      44.0,
      100.0,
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
     "varname": "rnd_head",
     "id": "obj-67"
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
      530,
      340,
      142.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      57.0,
      142.0,
      18.0
     ],
     "varname": "rnd_mode",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "What RND (and MAKE KIT) gives a pad. ANY: a random sample that fits. SIMILAR: one that sounds close to the sample on the pad now. OTHER: one that sounds clearly different. KISTJE listens to the samples to know.",
     "annotation_name": "Rnd Gives",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Rnd Gives",
       "parameter_shortname": "Rnd Gives",
       "parameter_type": 2,
       "parameter_enum": [
        "ANY",
        "SIMILAR",
        "OTHER"
       ],
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend rndmode",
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
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SAMPLES FROM",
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
      886.0,
      84.0,
      100.0,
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
     "varname": "from_head",
     "id": "obj-70"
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
      1040,
      340,
      142.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      97.0,
      142.0,
      18.0
     ],
     "varname": "from_src",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "FOLDER: the samples in the folder you picked in the list. HEARTS: only your favourites (the heart on a pad), from all folders and packs together.",
     "annotation_name": "Samples From",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Samples From",
       "parameter_shortname": "Samples From",
       "parameter_type": 2,
       "parameter_enum": [
        "FOLDER",
        "HEARTS"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend source",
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
     "id": "obj-72"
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
      380,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      124.0,
      100.0,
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
     "varname": "sound_head",
     "id": "obj-73"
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
      190,
      380,
      142.0,
      18.0
     ],
     "presentation": 1,
     "presentation_rect": [
      886.0,
      137.0,
      142.0,
      18.0
     ],
     "varname": "sound_mode",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "MIX READY: mixed like a drum kit: kick and snare loudest, the rest balanced below; low end cut on all but the kick; tails cut to the GENRE's length in beats at your tempo; the kick tuned to the key of your Set; the open hat stops when the closed hat plays. AS IS: the samples as they are.",
     "annotation_name": "Sound",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Sound",
       "parameter_shortname": "Sound",
       "parameter_type": 2,
       "parameter_enum": [
        "AS IS",
        "MIX READY"
       ],
       "parameter_mmax": 1.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sound",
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
      1036.0,
      1.0,
      128.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_style",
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
     "text": "GENRE",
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
      1040.0,
      3.0,
      100.0,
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
     "varname": "genre_head",
     "id": "obj-77"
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
      380,
      120.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      1040.0,
      16.0,
      120.0,
      15.0
     ],
     "varname": "genre",
     "annotation": "What the kit is for. MAKE KIT and RND listen to the samples and pick the ones that suit it (the kind of kick, bright or dark hats). With MIX READY each pad rings for a set number of beats at your tempo and loses the low end it does not need. The starter beat plays the genre, with its swing. Choosing a genre also picks a KIT SOUND.",
     "annotation_name": "Genre",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Genre",
       "parameter_shortname": "Genre",
       "parameter_type": 2,
       "parameter_enum": [
        "Any",
        "Techno",
        "House",
        "Hip hop",
        "Trap",
        "Dub techno",
        "Drum & bass",
        "Lo-fi",
        "Tech house",
        "Melodic techno",
        "Melodic house",
        "Deep house",
        "Afro house",
        "Trance",
        "Indie dance",
        "Breaks"
       ],
       "parameter_mmax": 15.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend genre_in",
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
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KIT SOUND",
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
      1040.0,
      35.0,
      100.0,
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
     "varname": "ks_head",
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
      20,
      420,
      120.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      1040.0,
      48.0,
      120.0,
      15.0
     ],
     "varname": "kitsound",
     "annotation": "A finish on the whole kit, with Live's own devices in a rack right after the Drum Rack (KISTJE KIT SOUND). Clean: Glue Compressor. Punchy: Compressor and a Saturator as a clipper. Dusty: Drum Buss (soft drive, half wet), Glue and a warm Saturator. Wide: Glue and Utility (wider, bass in the middle). Each keeps the volume of the kit. The devices stay on the kit; a KIT SOUND only switches them on or off. Off: all off.",
     "annotation_name": "Kit Sound",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Kit Sound",
       "parameter_shortname": "Kit Sound",
       "parameter_type": 2,
       "parameter_enum": [
        "Off",
        "Clean",
        "Punchy",
        "Dusty",
        "Wide"
       ],
       "parameter_mmax": 4.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend kitsound",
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
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KIT SOUND AMOUNT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
      420,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1040.0,
      72.0,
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
     "varname": "amount_head",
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
      530,
      420,
      44,
      48
     ],
     "presentation": 1,
     "showname": 0,
     "presentation_rect": [
      1040.0,
      86.0,
      44.0,
      36.0
     ],
     "varname": "amount",
     "annotation": "How strong the KIT SOUND is. Low = just a touch, high = clearly heard.",
     "annotation_name": "Amount",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Amount",
       "parameter_shortname": "Amount",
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
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend amount_in",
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
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      870,
      420,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      1168.0,
      1.0,
      128.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_clip",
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
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "NEW",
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
      1172.0,
      3.0,
      100.0,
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
     "varname": "clip_head",
     "id": "obj-87"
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
      420,
      120.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      16.0,
      120.0,
      15.0
     ],
     "varname": "clipkind",
     "annotation": "What + NEW CLIP makes. Beat: a four-bar starter beat for the whole kit in the genre's groove. A loop kind: a loop of only those pads with the genre's groove. Top: closed hat, shaker, percussion, top hat. Hats: closed, top and open hat, shaker. Perc: percussion, conga or bongo, tom, rim. Ride: ride and shaker. Claps: clap, snare, rim.",
     "annotation_name": "Clip",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Clip",
       "parameter_shortname": "Clip",
       "parameter_type": 2,
       "parameter_enum": [
        "Beat",
        "Top",
        "Hats",
        "Perc",
        "Ride",
        "Claps"
       ],
       "parameter_mmax": 5.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend clipkind_in",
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "+ NEW CLIP",
     "texton": "+ NEW CLIP",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      34.0,
      120.0,
      18.0
     ],
     "varname": "btn_newclip",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn New Clip",
       "parameter_shortname": "NEW CLIP",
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
     "annotation": "Makes a new MIDI clip of what the menu above says, in the next empty clip slot on this track. It plays and is selected, so > WAV right after makes audio of the same clip.",
     "annotation_name": "+ NEW CLIP",
     "id": "obj-90"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      700,
      460,
      80,
      22
     ],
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
      870,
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
     "text": "newclip",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      460,
      80,
      22
     ],
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SWING",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      460,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      58.0,
      40.0,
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
     "varname": "swing_head",
     "id": "obj-96"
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
      500,
      66.0,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      1226.0,
      56.0,
      66.0,
      15.0
     ],
     "varname": "swing",
     "annotation": "Swing in new beats and loops. Auto: as often as the genre usually swings (house and tech house often, techno and trance almost never). Off: always straight. On: always with the genre's swing.",
     "annotation_name": "Swing",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Swing",
       "parameter_shortname": "Swing",
       "parameter_type": 2,
       "parameter_enum": [
        "Auto",
        "Off",
        "On"
       ],
       "parameter_mmax": 2.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend swing_in",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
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
     "text": "OPEN HAT",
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
      1172.0,
      75.0,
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
     "varname": "openhat_head",
     "id": "obj-99"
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
      530,
      500,
      120.0,
      14.0
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      87.0,
      120.0,
      14.0
     ],
     "varname": "open_hat",
     "num_lines_presentation": 1,
     "num_lines_patching": 1,
     "fontsize": 8.0,
     "annotation": "How closed and open hat go together, in every clip (also in > WAV). CUT: they stop each other (as a real hi-hat); a closed hat at the same moment cuts the open hat off at once, so you hear it now and then. RING: the open hat rings on over a closed hat at the same moment, until the next closed hat. BOTH: they do not stop each other; closed and open hat play together and the open hat rings out.",
     "annotation_name": "Open Hat",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Open Hat",
       "parameter_shortname": "Open Hat",
       "parameter_type": 2,
       "parameter_enum": [
        "CUT",
        "RING",
        "BOTH"
       ],
       "parameter_mmax": 2.0,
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
     "text": "prepend openhat",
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
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "== 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      870,
      500,
      120,
      22
     ],
     "id": "obj-102"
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
      1040,
      500,
      120,
      22
     ],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CLICKED CLIP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      500,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      105.0,
      110.0,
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
     "varname": "clicked_head",
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "click a clip",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      540,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      117.0,
      120.0,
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
     "varname": "clip_src",
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "SPLIT BEAT",
     "texton": "SPLIT BEAT",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      540,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      130.0,
      120.0,
      16.0
     ],
     "varname": "btn_split",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Split Beat",
       "parameter_shortname": "SPLIT BEAT",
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
     "annotation": "Splits the beat clip you clicked into loops: one MIDI clip each for top, hats, perc, ride and claps (only the parts the beat has), with the same notes, in the next empty clip slots. Click one and > WAV for audio of it.",
     "annotation_name": "SPLIT BEAT",
     "id": "obj-106"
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
      540,
      120,
      22
     ],
     "id": "obj-107"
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
      540,
      120,
      22
     ],
     "id": "obj-108"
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
      540,
      80,
      22
     ],
     "id": "obj-109"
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
      540,
      120,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "split",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      540,
      80,
      22
     ],
     "id": "obj-111"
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
      540,
      120,
      22
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "> WAV",
     "texton": "> WAV",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      580,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      1172.0,
      148.0,
      120.0,
      16.0
     ],
     "varname": "btn_wav",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Wav",
       "parameter_shortname": "WAV",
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
     "annotation": "Makes a WAV file of the clip you clicked, as it is: KISTJE mixes the pads itself, the way they play with MIX READY. The file goes to User Library > Samples and onto an audio track per genre (\"KISTJE house loops\"). The KIT SOUND devices are not in the file.",
     "annotation_name": "> WAV",
     "id": "obj-113"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      360,
      580,
      120,
      22
     ],
     "id": "obj-115"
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
      580,
      80,
      22
     ],
     "id": "obj-116"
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
      580,
      120,
      22
     ],
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "wav",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      580,
      80,
      22
     ],
     "id": "obj-118"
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
      1040,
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
     "text": "metro 4n @quantize 4n @active 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1210,
      580,
      120,
      22
     ],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "beat",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      620,
      80,
      22
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "node.script kj_helper.js @autostart 1 @watch 0",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      620,
      120,
      22
     ],
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ kistje_ana",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      360,
      620,
      120,
      22
     ],
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "anadone",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      620,
      80,
      22
     ],
     "id": "obj-124"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ kistje_src",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      700,
      620,
      120,
      22
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "srcdone",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      620,
      80,
      22
     ],
     "id": "obj-126"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "buffer~ kistje_mix 1000 2",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      1040,
      620,
      120,
      22
     ],
     "id": "obj-127"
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
      "obj-4",
      1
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
      "obj-4",
      2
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
      "obj-4",
      3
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
      "obj-4",
      4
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
      "obj-4",
      5
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      6
     ],
     "destination": [
      "obj-4",
      6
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
      "obj-4",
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
      "obj-7",
      1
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
      "obj-4",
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
      "obj-4",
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
      "obj-2",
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
      "obj-9",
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
      "obj-9",
      0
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
      "obj-17",
      1
     ],
     "destination": [
      "obj-18",
      1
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
      "obj-2",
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
      "obj-9",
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
      "obj-23",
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
      "obj-33",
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
      "obj-11",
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
      "obj-9",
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
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      1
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      9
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
      "obj-41",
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
      "obj-9",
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
      "obj-9",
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
      "obj-63",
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
      "obj-9",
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
      "obj-68",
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
      "obj-74",
      0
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
      "obj-75",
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
      1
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
      "obj-9",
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
      "obj-9",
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
      "obj-81",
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
      "obj-9",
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
      "obj-84",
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
      "obj-9",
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
      "obj-88",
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
      "obj-9",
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
      "obj-11",
      1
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
      "obj-9",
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
      "obj-100",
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
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      12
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
      "obj-106",
      0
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
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      1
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      14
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
      "obj-106",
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
      "obj-115",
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
      "obj-113",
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
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-117",
      1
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      15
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
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      8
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      10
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      1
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      1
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
      "obj-9",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-13": [
    "Kistje Data",
    "Data",
    0
   ],
   "obj-26": [
    "Btn Add Folder",
    "ADD FOLDER",
    0
   ],
   "obj-36": [
    "Pick",
    "Pick",
    0
   ],
   "obj-41": [
    "Btn Make Kit",
    "MAKE KIT",
    0
   ],
   "obj-49": [
    "Btn Back",
    "BACK",
    0
   ],
   "obj-63": [
    "When",
    "When",
    0
   ],
   "obj-65": [
    "Kit",
    "Kit",
    0
   ],
   "obj-68": [
    "Rnd Gives",
    "Rnd Gives",
    0
   ],
   "obj-71": [
    "Samples From",
    "Samples From",
    0
   ],
   "obj-74": [
    "Sound",
    "Sound",
    0
   ],
   "obj-78": [
    "Genre",
    "Genre",
    0
   ],
   "obj-81": [
    "Kit Sound",
    "Kit Sound",
    0
   ],
   "obj-84": [
    "Amount",
    "Amount",
    0
   ],
   "obj-88": [
    "Clip",
    "Clip",
    0
   ],
   "obj-90": [
    "Btn New Clip",
    "NEW CLIP",
    0
   ],
   "obj-97": [
    "Swing",
    "Swing",
    0
   ],
   "obj-100": [
    "Open Hat",
    "Open Hat",
    0
   ],
   "obj-106": [
    "Btn Split Beat",
    "SPLIT BEAT",
    0
   ],
   "obj-113": [
    "Btn Wav",
    "WAV",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "Btn Make Kit",
      "Btn Back",
      "Kit",
      "Rnd Gives",
      "Samples From",
      "Sound",
      "Pick",
      "Btn + Clip"
     ]
    },
    "1": {
     "index": 1,
     "name": "Style",
     "parameters": [
      "Genre",
      "Kit Sound",
      "Amount",
      "Swing",
      "Clip"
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
   },
   {
    "name": "kj_helper.js",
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