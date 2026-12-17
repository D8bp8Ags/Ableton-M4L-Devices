# LOGBOEK

**Where was I?** A small Max for Live audio effect that keeps a log book inside your Live Set:
a note for next time, a to-do list, markers, an idea button, a track status, a focus-block timer and up to eight mixer snapshots. Everything is saved with the Set (and, if you like, also as a text file),
so when you open the Set again, your note is the first thing you see.

![LOGBOEK](images/logboek.png)

Version: **v1.6.0** (the version is shown under the name on the device).

## What it does

### Next time (note + log)

1. Type what you want to do next time in the **NEXT TIME** field, for example "finish the break".
2. Press **Enter** (or click **SAVE**). The note is saved in the Set.
3. Next time you open the Set, the header says **FROM LAST TIME** in orange, with the date.

Every saved note goes into the **LOG** below it, together with finished focus blocks and stored or
recalled snapshots, newest on top, with date and time. Drag up or down in the log to scroll.
The log keeps the last 80 entries.

### Text file (optional)

1. Click **TXT FILE** and choose where to save it, for example in the project folder next to your Set.
2. From then on LOGBOEK rewrites that file after every change: note, focus time, snapshot names and the
   whole log, as plain text you can open in any text editor.

The location is remembered in the Set. Click **TXT FILE** again to choose another place.

### To do and markers

1. Type a task in the field of the **TO DO** panel, for example "vocals mixen", and press **Enter** (or **+ TASK**).
2. Click the box in front of a task when it is done: it gets a green tick and goes into the log. Click **x** to remove a
   task, **CLEAR** removes all ticked tasks. Drag up or down to scroll a long list (20 tasks at most).
3. **MARK** puts a locator in the Arrangement at the play position, named with the text in the field
   (or "Note" when the field is empty), and writes it in the log with the bar number. If there is already a locator
   at that spot, it gets the new name.

### Idea button, track status and session summary

- **IDEA** (left): one press writes "Idea at bar 33.1" in the log, with the time. No typing needed.
  IDEA is a normal Live parameter, so you can map it: press **Cmd+M** (MIDI Map) or **Cmd+K** (Key Map) in Live,
  click IDEA, press a button on your controller or a key, and leave Map mode again.
- **STATUS**: where this track is: Idea, Arrange, Mix or Done. A change goes into the log and the text file.
- **SUMMARY**: writes a summary of this session in the log: focus time, blocks, tasks done, markers, ideas and
  snapshots. The next time you open the Set, LOGBOEK writes a summary of the session before by itself.

### Opening the Set

Each time you open the Set, the log gets a "Set opened" line. Live does not tell a device when you save, so LOGBOEK
cannot log saving. The "Set opened" line is saved together with the next real change, so just opening a Set
never marks it as changed.

### Focus block (timer)

1. Pick a block length in the menu (1, 10 to 60 minutes, default 20). 1 min is handy to try it out.
2. Click **START**. The ring fills while you work; **PAUSE** stops it, **RESET** starts over.
3. When the block is done, the timer flashes orange until you click it (or press START or RESET), and the log
   gets an entry. Good moment for a break, and to write your next step in the note.
4. **Break reminder**: choose in the menu above START after how many blocks in a row LOGBOEK suggests a real break
   (about 15 minutes; default 3 blocks). A pause of 10 minutes or more starts a new row.
5. Want to hear it too? Switch on **BELL**: LOGBOEK then plays three soft chimes through its own track when a
   block is done. Switching BELL on plays one chime right away, so you can check that you hear it.
   BELL is off by default, so nothing sounds in your mix unless you switch it on.
   The bell sounds on the track LOGBOEK is on: put it on a track you hear, for example the Main track
   (on a MIDI track it must come after an instrument).

Below the ring: focus time of this session, and total focus time and finished blocks of this Set.
Total focus time is saved when you pause, reset or finish a block.

### Mixer snapshots

1. Click a slot (1 to 8) and type a name in the field below, for example "drop".
2. Choose with the switches what a snapshot holds (orange = on):

   | Switch | What it saves | Default |
   |---|---|---|
   | **MIX** | volume, pan, sends and mute (track on/off) of every track and return track; volume and pan of the Main track | on |
   | **SOLO** | solo of every track | on |
   | **DEV** | which devices are switched on or off on every track (not devices inside racks) | on |
   | **KNOBS** | every control of those devices (can be a lot of data) | off |
   | **TEMPO** | the song tempo | off |
   | **XFADE** | the crossfader and the A/B assignment of every track | off |
   | **CLIPS** | which Session clip plays on every track, or that the track is stopped | off |

3. Click **STORE**. The slot shows the time and letters for what it holds (M, S, D, K, T, X, C).
4. Click a slot and **RECALL** to put it back. Only the parts that the snapshot holds **and** that are switched
   on now are put back, so you can, for example, recall only the volumes of a snapshot that also has devices.
5. **A/B** switches between the last two snapshots you recalled, so you can hear two mixes one after the other.
   The slots show NOW and A/B.
6. Didn't like it? **BACK** returns everything to how it was just before the recall.

Tracks are found by name, so you can move tracks around. Renamed or deleted tracks are skipped;
the status line tells you how many. Tracks added later are left alone. Devices are matched by position and name
on their track; a device that was replaced or moved is left alone. LOGBOEK never changes itself.

KNOBS saves every control a device shows to Live, also menus and switches (for example a pattern choice).
CLIPS launches the clips again with Live's launch quantization, like pressing them yourself; a clip is only
launched when its slot still holds a clip with the same name. Group tracks are skipped.

Hover over any button to read what it does in Live's Info View.

## Install

1. Download the zip from [Releases](https://github.com/D8bp8Ags/Ableton-M4L-Devices/releases).
2. Unzip it into your User Library, for example `User Library/MaxforLive/LOGBOEK/`.
   Keep `LOGBOEK.amxd`, `lb_core.js` and `lb_view.js` together in that folder.
3. Drag `LOGBOEK.amxd` onto any audio track, a return track or the main track. Audio passes through unchanged (only the optional timer bell is added).
   One LOGBOEK per Set is enough.

Requirements: Live 12 Suite, or Live 12 Standard with Max for Live.

## Tips

- Put LOGBOEK on the main track, so it is always in the same place.
- Recalling a snapshot changes many mixer values at once; Live's Undo also works, but **BACK** is quicker.
- Each saved note, stored snapshot and finished block marks the Set as changed: save the Set to keep it.

## How it is built

- `device/LOGBOEK.amxd` is generated by `source/build_logboek.py` (`python3 build_logboek.py ../device/LOGBOEK.amxd`),
  which also writes `source/LOGBOEK.maxpat` (the same patcher as readable JSON).
- `device/lb_core.js` holds the state, the timer and the Live API code for the snapshots.
  All state is one hidden parameter ("Logbook Data", a `pattr` in parameter mode), so Live saves it in the Set.
- `device/lb_view.js` draws the log, timer and snapshot panels.
- `tools/render_screenshots.js` renders `images/logboek.png` from the device files.

## Version history

- **v1.6.0**: IDEA button (mappable), track STATUS, session summary (SUMMARY, and automatic for the session before).
- **v1.5.0**: TO DO list, MARK (locator with a note), A/B between two snapshots, break reminder, "Set opened" in the log.
- **v1.4.5**: fixed: buttons now really light up in Live (START, RESET, STORE ...).
- **v1.4.4**: buttons light up when clicked; START stays lit (PAUSE) while a block runs.
- **v1.4.3**: colours: only Live's own colours, the same as NACHTBUS.
- **v1.4.2**: fixed the bell (it made no sound); switching BELL on plays one chime to try.
- **v1.4.1**: 1 minute block (for trying out the timer).
- **v1.4.0**: block done: the timer keeps flashing until you click it; optional BELL (three soft chimes).
- **v1.3.0**: CLIPS switch: snapshots can remember which clips play and launch them again.
- **v1.2.0**: snapshots can also hold solo, devices on/off, device knobs, tempo and crossfader (switches MIX ... XFADE); Info View texts on all buttons.
- **v1.1.0**: TXT FILE: also writes the log book as a plain text file, in a place you choose.
- **v1.0.0**: first version: note for next time with log book, focus-block timer, eight mixer snapshots with BACK.

## License

[CC BY-NC-SA 4.0](../LICENSE). You may use LOGBOEK while making music that you release or sell.
