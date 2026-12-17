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
  "description": "LOGBOEK - session notes, focus timer and mixer snapshots",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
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
     "id": "obj-1"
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
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js lb_core.js",
     "numinlets": 4,
     "numoutlets": 13,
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
     "text": "pattr lb_data",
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
     "varname": "lb_data",
     "saved_object_attributes": {
      "parameter_enable": 1,
      "type": "symbol"
     },
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Logbook Data",
       "parameter_shortname": "Logbook",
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
     "maxclass": "comment",
     "text": "LOGBOEK",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      360,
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
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "v1.6.0",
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
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STATUS",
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
      31.0,
      64.0,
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
     "varname": "status_head",
     "id": "obj-13"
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
      60,
      64,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      44.0,
      64.0,
      15.0
     ],
     "varname": "track_status",
     "annotation": "Where this track is: Idea, Arrange, Mix or Done. Changes go into the log and the text file.",
     "annotation_name": "Track Status",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Track Status",
       "parameter_shortname": "Status",
       "parameter_type": 2,
       "parameter_enum": [
        "Idea",
        "Arrange",
        "Mix",
        "Done"
       ],
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend trackstatus",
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
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "IDEA",
     "texton": "IDEA",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      60,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      4.0,
      68.0,
      64.0,
      40.0
     ],
     "varname": "btn_idea",
     "parameter_enable": 1,
     "fontsize": 11.0,
     "annotation": "Writes 'idea' in the log with the time and the bar, without typing. Map it to a key or a controller button (MIDI Map mode) to use it while you play.",
     "annotation_name": "Idea",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Idea",
       "parameter_shortname": "Idea",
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
     "id": "obj-16"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      100,
      80,
      22
     ],
     "id": "obj-19"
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
     "text": "idea",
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "SUMMARY",
     "texton": "SUMMARY",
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
      112.0,
      64.0,
      16.0
     ],
     "varname": "btn_summary",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Summary",
       "parameter_shortname": "SUMMARY",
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
     "annotation": "Writes a summary of this session in the log: focus time, blocks, tasks done, markers, ideas. The next time you open the Set, LOGBOEK also writes a summary of the session before.",
     "annotation_name": "SUMMARY",
     "id": "obj-22"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      140,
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
     "maxclass": "message",
     "text": "summary",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      140,
      80,
      22
     ],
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
      72.0,
      1.0,
      282.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_note",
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
     "maxclass": "comment",
     "text": "NEXT TIME",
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
      76.0,
      3.0,
      274.0,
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
     "varname": "note_head",
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "textedit",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "int",
      "",
      ""
     ],
     "patching_rect": [
      870,
      140,
      274.0,
      44.0
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      18.0,
      274.0,
      44.0
     ],
     "varname": "note_text",
     "parameter_enable": 0,
     "keymode": 0,
     "lines": 0,
     "wordwrap": 1,
     "outputmode": 1,
     "nosymquotes": 1,
     "tabmode": 0,
     "fontname": "Arial",
     "fontsize": 10.0,
     "bgcolor": [
      0.094,
      0.094,
      0.094,
      1.0
     ],
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "border": 1.0,
     "rounded": 3.0,
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Type, then press Enter (or SAVE).",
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
      76.0,
      64.0,
      170.0,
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
     "varname": "note_hint",
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "TXT FILE",
     "texton": "TXT FILE",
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
      246.0,
      64.0,
      52.0,
      14.0
     ],
     "varname": "btn_txt",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Txt File",
       "parameter_shortname": "TXT FILE",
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
     "annotation": "Choose where LOGBOEK also saves the log book as a plain text file (for example next to your Set). It is updated after every change.",
     "annotation_name": "TXT FILE",
     "id": "obj-32"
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
     "maxclass": "newobj",
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "text": "set 0",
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "SAVE",
     "texton": "SAVE",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      180,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      302.0,
      64.0,
      48.0,
      14.0
     ],
     "varname": "btn_save",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Save",
       "parameter_shortname": "SAVE",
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
     "annotation": "Saves the note (the same as pressing Enter in the field).",
     "annotation_name": "SAVE",
     "id": "obj-36"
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
      180,
      120,
      22
     ],
     "id": "obj-37"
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
      180,
      120,
      22
     ],
     "id": "obj-38"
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
      180,
      80,
      22
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "lb_view.js",
     "jsarguments": [
      "log"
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
      274.0,
      82.0
     ],
     "presentation": 1,
     "presentation_rect": [
      76.0,
      81.0,
      274.0,
      82.0
     ],
     "varname": "view_log",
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
      20,
      220,
      120,
      22
     ],
     "id": "obj-41"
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
      190,
      220,
      80,
      22
     ],
     "id": "obj-42"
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
     "text": "txtfile",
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
     "text": "savedialog TEXT",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "bang"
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
     "text": "prepend txtpath",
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1040,
      220,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      358.0,
      1.0,
      150.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_timer",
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
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FOCUS BLOCK",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      220,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      362.0,
      3.0,
      140.0,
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
     "varname": "timer_head",
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "lb_view.js",
     "jsarguments": [
      "timer"
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20,
      260,
      142.0,
      86.0
     ],
     "presentation": 1,
     "presentation_rect": [
      362.0,
      18.0,
      142.0,
      86.0
     ],
     "varname": "view_timer",
     "id": "obj-49"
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
      190,
      260,
      80,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      362.0,
      107.0,
      142.0,
      15.0
     ],
     "varname": "rest_after",
     "annotation": "After this many focus blocks in a row, LOGBOEK suggests a real break (about 15 minutes). A pause of 10 minutes or more starts a new row.",
     "annotation_name": "Break Reminder",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Break Reminder",
       "parameter_shortname": "Break",
       "parameter_type": 2,
       "parameter_enum": [
        "No break reminder",
        "Break after 2 blocks",
        "Break after 3 blocks",
        "Break after 4 blocks"
       ],
       "parameter_mmax": 3.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        2.0
       ]
      }
     },
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "START",
     "texton": "PAUSE",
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
      362.0,
      126.0,
      69.0,
      16.0
     ],
     "varname": "btn_start",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Start",
       "parameter_shortname": "START",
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
     "annotation": "Starts or pauses the focus block.",
     "annotation_name": "START",
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "RESET",
     "texton": "RESET",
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
      435.0,
      126.0,
      69.0,
      16.0
     ],
     "varname": "btn_reset",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Reset",
       "parameter_shortname": "RESET",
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
     "annotation": "Stops the block and sets the time back to the full block length.",
     "annotation_name": "RESET",
     "id": "obj-52"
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
      260,
      120,
      22
     ],
     "id": "obj-53"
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
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      260,
      80,
      22
     ],
     "id": "obj-55"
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
      260,
      80,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      362.0,
      146.0,
      96.0,
      15.0
     ],
     "varname": "block_len",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Block Length",
       "parameter_shortname": "Block",
       "parameter_type": 2,
       "parameter_enum": [
        "1 min",
        "10 min",
        "15 min",
        "20 min",
        "25 min",
        "30 min",
        "45 min",
        "60 min"
       ],
       "parameter_mmax": 7.0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        3.0
       ]
      }
     },
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend start",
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
     "text": "reset",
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
     "maxclass": "newobj",
     "text": "prepend blocklen",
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
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend restafter",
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
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "BELL",
     "texton": "BELL",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      300,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      462.0,
      146.0,
      42.0,
      15.0
     ],
     "varname": "timer_bell",
     "parameter_enable": 1,
     "annotation": "When a focus block is done, play a soft bell through this track (three short chimes). Switching it on plays one chime to try. Off = silent.",
     "annotation_name": "Timer Bell",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Timer Bell",
       "parameter_shortname": "BELL",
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
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend bell",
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
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1 3",
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "bang",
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
      20,
      340,
      120,
      22
     ],
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 700",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "newobj",
     "text": "delay 1400",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "0.12 4 0 1600",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      340,
      80,
      22
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line~",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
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
     "maxclass": "newobj",
     "text": "cycle~ 880",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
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
     "maxclass": "newobj",
     "text": "cycle~ 1318.5",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      1040,
      340,
      120,
      22
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~ 0.5",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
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
     "maxclass": "newobj",
     "text": "+~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      20,
      380,
      120,
      22
     ],
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "*~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      190,
      380,
      120,
      22
     ],
     "id": "obj-74"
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
      512.0,
      1.0,
      262.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_snaps",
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
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIXER SNAPSHOTS",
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
      516.0,
      3.0,
      254.0,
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
     "varname": "snaps_head",
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "lb_view.js",
     "jsarguments": [
      "snaps"
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      700,
      380,
      254.0,
      62.0
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      18.0,
      254.0,
      62.0
     ],
     "varname": "view_snaps",
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "MIX",
     "texton": "MIX",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      380,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_mix",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. Volume, pan, sends and mute (track on/off) of every track, plus volume and pan of the Main track.",
     "annotation_name": "Snap Mix",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Mix",
       "parameter_shortname": "MIX",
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
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat mix",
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "SOLO",
     "texton": "SOLO",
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
      552.5714285714286,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_solo",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. Solo of every track.",
     "annotation_name": "Snap Solo",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Solo",
       "parameter_shortname": "SOLO",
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
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat solo",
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
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "DEV",
     "texton": "DEV",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      190,
      420,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      589.1428571428571,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_dev",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. Which devices are switched on or off on every track (not devices inside racks).",
     "annotation_name": "Snap Devices",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Devices",
       "parameter_shortname": "DEV",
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
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat dev",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      420,
      120,
      22
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "KNOBS",
     "texton": "KNOBS",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      420,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      625.7142857142857,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_knobs",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. Every control of the devices on every track. Can be a lot of data, so it is off by default.",
     "annotation_name": "Snap Knobs",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Knobs",
       "parameter_shortname": "KNOBS",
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
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat knobs",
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
     "maxclass": "live.text",
     "mode": 1,
     "text": "TEMPO",
     "texton": "TEMPO",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      870,
      420,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      662.2857142857142,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_tempo",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. The song tempo.",
     "annotation_name": "Snap Tempo",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Tempo",
       "parameter_shortname": "TEMPO",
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
     "maxclass": "newobj",
     "text": "prepend cat tempo",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      420,
      120,
      22
     ],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "XFADE",
     "texton": "XFADE",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      420,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      698.8571428571429,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_xfade",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. The crossfader and the A/B assignment of every track.",
     "annotation_name": "Snap Crossfader",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Crossfader",
       "parameter_shortname": "XFADE",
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
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat xfade",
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
     "text": "CLIPS",
     "texton": "CLIPS",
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
      735.4285714285714,
      84.0,
      34.57142857142857,
      15.0
     ],
     "varname": "snap_clips",
     "parameter_enable": 1,
     "annotation": "STORE saves this part, RECALL puts it back. Which Session clip plays on every track, or that the track is stopped. RECALL launches them again (with Live's launch quantization). Group tracks are skipped.",
     "annotation_name": "Snap Clips",
     "fontsize": 8.0,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Snap Clips",
       "parameter_shortname": "CLIPS",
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
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend cat clips",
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
     "maxclass": "textedit",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "int",
      "",
      ""
     ],
     "patching_rect": [
      530,
      460,
      254.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      103.0,
      254.0,
      16.0
     ],
     "varname": "snap_name",
     "parameter_enable": 0,
     "keymode": 0,
     "lines": 1,
     "wordwrap": 1,
     "outputmode": 1,
     "nosymquotes": 1,
     "tabmode": 0,
     "fontname": "Arial",
     "fontsize": 10.0,
     "bgcolor": [
      0.094,
      0.094,
      0.094,
      1.0
     ],
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "border": 1.0,
     "rounded": 3.0,
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "STORE",
     "texton": "STORE",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      460,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      123.0,
      61.0,
      17.0
     ],
     "varname": "btn_store",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Store",
       "parameter_shortname": "STORE",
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
     "annotation": "Saves the parts that are switched on (MIX ... CLIPS) in the selected slot, with the name typed above.",
     "annotation_name": "STORE",
     "id": "obj-93"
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
      460,
      120,
      22
     ],
     "id": "obj-94"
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
      1040,
      460,
      120,
      22
     ],
     "id": "obj-95"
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
      1210,
      460,
      80,
      22
     ],
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "RECALL",
     "texton": "RECALL",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      500,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      580.0,
      123.0,
      61.0,
      17.0
     ],
     "varname": "btn_recall",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Recall",
       "parameter_shortname": "RECALL",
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
     "annotation": "Puts the selected snapshot back: only the parts it holds that are switched on now.",
     "annotation_name": "RECALL",
     "id": "obj-97"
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
      500,
      120,
      22
     ],
     "id": "obj-98"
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
      500,
      120,
      22
     ],
     "id": "obj-99"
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
      500,
      80,
      22
     ],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "A/B",
     "texton": "A/B",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700,
      500,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      644.0,
      123.0,
      61.0,
      17.0
     ],
     "varname": "btn_ab",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn A/B",
       "parameter_shortname": "A/B",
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
     "annotation": "Switches between the last two snapshots you recalled, so you can hear two mixes one after the other.",
     "annotation_name": "A/B",
     "id": "obj-101"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1210,
      500,
      80,
      22
     ],
     "id": "obj-104"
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
      540,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      708.0,
      123.0,
      62.0,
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
     "annotation": "Undoes the last RECALL.",
     "annotation_name": "BACK",
     "id": "obj-105"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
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
     "maxclass": "message",
     "text": "set 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      530,
      540,
      80,
      22
     ],
     "id": "obj-108"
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
      540,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      145.0,
      254.0,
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
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      1040,
      540,
      120,
      22
     ],
     "id": "obj-111"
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
      540,
      80,
      22
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "storesnap",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      580,
      80,
      22
     ],
     "id": "obj-113"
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
      580,
      120,
      22
     ],
     "id": "obj-114"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "recall",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360,
      580,
      80,
      22
     ],
     "id": "obj-115"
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
      580,
      120,
      22
     ],
     "id": "obj-116"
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
      700,
      580,
      80,
      22
     ],
     "id": "obj-117"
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
      580,
      120,
      22
     ],
     "id": "obj-118"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "abswap",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1040,
      580,
      80,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1210,
      580,
      100,
      60
     ],
     "presentation": 1,
     "presentation_rect": [
      778.0,
      1.0,
      230.0,
      165.0
     ],
     "background": 1,
     "varname": "panel_todo",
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
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TO DO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      620,
      100,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      782.0,
      3.0,
      222.0,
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
     "varname": "todo_head",
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "lb_view.js",
     "jsarguments": [
      "tasks"
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      190,
      620,
      222.0,
      104.0
     ],
     "presentation": 1,
     "presentation_rect": [
      782.0,
      18.0,
      222.0,
      104.0
     ],
     "varname": "view_tasks",
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "textedit",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "int",
      "",
      ""
     ],
     "patching_rect": [
      360,
      620,
      222.0,
      16.0
     ],
     "presentation": 1,
     "presentation_rect": [
      782.0,
      126.0,
      222.0,
      16.0
     ],
     "varname": "todo_text",
     "parameter_enable": 0,
     "keymode": 0,
     "lines": 1,
     "wordwrap": 1,
     "outputmode": 1,
     "nosymquotes": 1,
     "tabmode": 0,
     "fontname": "Arial",
     "fontsize": 10.0,
     "bgcolor": [
      0.094,
      0.094,
      0.094,
      1.0
     ],
     "textcolor": [
      0.88,
      0.88,
      0.88,
      1.0
     ],
     "bordercolor": [
      0.27,
      0.27,
      0.27,
      1.0
     ],
     "border": 1.0,
     "rounded": 3.0,
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "+ TASK",
     "texton": "+ TASK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      530,
      620,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      782.0,
      146.0,
      70.0,
      15.0
     ],
     "varname": "btn_addtask",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn + Task",
       "parameter_shortname": "+ TASK",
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
     "annotation": "Adds the text above to the to-do list (the same as pressing Enter in the field).",
     "annotation_name": "+ TASK",
     "id": "obj-124"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      870,
      620,
      120,
      22
     ],
     "id": "obj-126"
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
      620,
      80,
      22
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 1,
     "text": "MARK",
     "texton": "MARK",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1210,
      620,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      856.0,
      146.0,
      70.0,
      15.0
     ],
     "varname": "btn_mark",
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Btn Mark",
       "parameter_shortname": "MARK",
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
     "annotation": "Puts a locator in the Arrangement at the play position, named with the text above, and writes it in the log.",
     "annotation_name": "MARK",
     "id": "obj-128"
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
      20,
      660,
      120,
      22
     ],
     "id": "obj-129"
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
      190,
      660,
      120,
      22
     ],
     "id": "obj-130"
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
      360,
      660,
      80,
      22
     ],
     "id": "obj-131"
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
      530,
      660,
      44,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      930.0,
      146.0,
      74.0,
      15.0
     ],
     "varname": "btn_cleardone",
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
     "annotation": "Removes the ticked (done) tasks from the list.",
     "annotation_name": "CLEAR",
     "id": "obj-132"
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
     "text": "delay 250",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      870,
      660,
      120,
      22
     ],
     "id": "obj-134"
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
      660,
      80,
      22
     ],
     "id": "obj-135"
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
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      20,
      700,
      120,
      22
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "want task",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      190,
      700,
      80,
      22
     ],
     "id": "obj-138"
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
      360,
      700,
      80,
      22
     ],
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
      530,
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
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      700,
      700,
      120,
      22
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "want mark",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870,
      700,
      80,
      22
     ],
     "id": "obj-142"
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
      1040,
      700,
      80,
      22
     ],
     "id": "obj-143"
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
      700,
      120,
      22
     ],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "cleardone",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      740,
      80,
      22
     ],
     "id": "obj-145"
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
      3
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
      "obj-15",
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
      "obj-14",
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
      "obj-16",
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
      "obj-3",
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
      "obj-3",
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
      "obj-32",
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
      "obj-36",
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
      "obj-3",
      1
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
      "obj-30",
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
      "obj-29",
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
      "obj-30",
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
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      1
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
      "obj-3",
      9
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
      "obj-40",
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
      "obj-53",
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
      "obj-52",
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
      "obj-3",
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
      "obj-3",
      8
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
      "obj-56",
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
      "obj-56",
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
      "obj-50",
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
      "obj-3",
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
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      10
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
      "obj-65",
      2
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
      "obj-64",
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
      "obj-65",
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
      "obj-70",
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
      "obj-72",
      0
     ],
     "destination": [
      "obj-73",
      1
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
      "obj-74",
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
      "obj-74",
      1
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
      "obj-2",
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
      "obj-2",
      1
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
      "obj-78",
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
      "obj-81",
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
      "obj-82",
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
      "obj-82",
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
      "obj-84",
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
      "obj-90",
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
      "obj-96",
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
      "obj-93",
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
      "obj-97",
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
      "obj-101",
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
      "obj-105",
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
      "obj-77",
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
      2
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
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      7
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
      "obj-93",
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
      1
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
      "obj-92",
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
      "obj-3",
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
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      1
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
      "obj-3",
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
      "obj-116",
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
      "obj-3",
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
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      1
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
      "obj-3",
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
      "obj-125",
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
      "obj-124",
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
      "obj-129",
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
      "obj-131",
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
      "obj-128",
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
      "obj-134",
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
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      11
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
      "obj-3",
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
      "obj-3",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      12
     ],
     "destination": [
      "obj-123",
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
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      1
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
      1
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
      "obj-138",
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
      "obj-137",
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
      "obj-123",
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
      1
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
      "obj-142",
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
      "obj-141",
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
      "obj-123",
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
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      1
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
      "obj-145",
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
   "obj-10": [
    "Logbook Data",
    "Logbook",
    0
   ],
   "obj-14": [
    "Track Status",
    "Status",
    0
   ],
   "obj-16": [
    "Idea",
    "Idea",
    0
   ],
   "obj-22": [
    "Btn Summary",
    "SUMMARY",
    0
   ],
   "obj-32": [
    "Btn Txt File",
    "TXT FILE",
    0
   ],
   "obj-36": [
    "Btn Save",
    "SAVE",
    0
   ],
   "obj-50": [
    "Break Reminder",
    "Break",
    0
   ],
   "obj-51": [
    "Btn Start",
    "START",
    0
   ],
   "obj-52": [
    "Btn Reset",
    "RESET",
    0
   ],
   "obj-56": [
    "Block Length",
    "Block",
    0
   ],
   "obj-62": [
    "Timer Bell",
    "BELL",
    0
   ],
   "obj-78": [
    "Snap Mix",
    "MIX",
    0
   ],
   "obj-80": [
    "Snap Solo",
    "SOLO",
    0
   ],
   "obj-82": [
    "Snap Devices",
    "DEV",
    0
   ],
   "obj-84": [
    "Snap Knobs",
    "KNOBS",
    0
   ],
   "obj-86": [
    "Snap Tempo",
    "TEMPO",
    0
   ],
   "obj-88": [
    "Snap Crossfader",
    "XFADE",
    0
   ],
   "obj-90": [
    "Snap Clips",
    "CLIPS",
    0
   ],
   "obj-93": [
    "Btn Store",
    "STORE",
    0
   ],
   "obj-97": [
    "Btn Recall",
    "RECALL",
    0
   ],
   "obj-101": [
    "Btn A/B",
    "A/B",
    0
   ],
   "obj-105": [
    "Btn Back",
    "BACK",
    0
   ],
   "obj-124": [
    "Btn + Task",
    "+ TASK",
    0
   ],
   "obj-128": [
    "Btn Mark",
    "MARK",
    0
   ],
   "obj-132": [
    "Btn Clear",
    "CLEAR",
    0
   ],
   "parameterbanks": {
    "0": {
     "index": 0,
     "name": "",
     "parameters": [
      "-",
      "-",
      "-",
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
    "name": "lb_core.js",
    "bootpath": "",
    "patcherrelativepath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "lb_view.js",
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