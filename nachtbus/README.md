# NACHTBUS: dub techno groovebox for Ableton Live (Max for Live)

NACHTBUS is a Max for Live instrument for dub techno. It has six sequencer lanes of 1 to 64 steps (up to 4 bars), a hiss layer, its own synth engine (kick, sub, chords, hats, tape echo, room), a full master bus with meters, and a dancer that moves to the music. It plays on its own: no MIDI clip needed.

**NACHTBUS MIDI** is the same sequencer as a MIDI effect. It makes no sound itself; it sends each lane as MIDI, so you can play your own instruments with it.

Version: shown in small grey text under the device title.

![NACHTBUS, SEQ page](images/nachtbus-seq.png)

## Download

Get the latest `NACHTBUS-vX.Y.Z.zip` from the [Releases page](https://github.com/D8bp8Ags/Ableton-M4L-Devices/releases?q=nachtbus) and unzip it. The same files are in the [`device/`](device/) folder of this repository.

## Install

1. Keep **all files together in one folder**, for example `User Library/MaxforLive/NACHTBUS/`:
   - `NACHTBUS.amxd` (the groovebox with its own sound)
   - `NACHTBUS MIDI.amxd` (MIDI sequencer for your own instruments)
   - `nb_seq.js`, `nb_engine.js`, `nb_dancer.js`, `nb_meters.js`, `nb_follow.js`, `nb_view.js`
2. Drag `NACHTBUS.amxd` onto a **MIDI track**. It is an instrument.
3. Press Play in Live. The groove starts right away.
4. When you update: overwrite the files in the same folder and restart Live (Live keeps the old scripts in memory until then).
5. Optional: open the device once in the Max editor, click **Freeze Device** (the snowflake) and save. The scripts are then stored inside the .amxd, so you can share one file.

Requires Live 12 Suite, or Live 12 Standard with Max for Live. macOS and Windows.

## Pages

On the left you always see the page buttons (**SEQ · KICK · SUB · CHORD · HATS · FX · MASTER**) and **ROLL / BACK / INIT**. Next to them, on every page, is the lane strip: per lane an on/off button (the lane name) and **RND**. The dancer is always on the right.

### SEQ: the step grid

The grid shows one bar (16 steps) at a time. Every lane is edited the same way:

| Action | Result |
|---|---|
| Click an empty step | Step on. Where you click sets the velocity: top = full (127), bottom = soft |
| Drag up/down on a step | Velocity (the number is shown while you drag) |
| Click a step without moving | Step off |
| **Option** + drag (SUB, CHORD) | The tone of this step, in scale steps (−7 … +7). Option-click = back to 0 |
| Drag on PITCH | The chord shift for that cell (−7 … +7 scale steps) |
| **Shift** + drag | Chance that the step plays (0–100 %, in 5 % steps). Shown as "75%" in the cell |

Lanes: **KICK**, **SUB** (the sub bass; each step can have its own tone, so you can make bass lines), **CHORD** (dub stabs; a small cyan badge shows the total tone when PITCH also moves it), **PITCH** (moves all chords up or down within the scale), **OPEN HAT**, **CLS HAT** (swing delays the in-between 16ths).

Per lane, to the right of the steps:
- **Lock**: lit = ROLL leaves this lane alone.
- **V / T / %**: what RND and ROLL may change in this lane. Lit (orange) = they may change it; dark = your own setting stays.
  - **V** (velocity): lit = strong steps on the beat, softer ones in between. Dark = steps that were already on keep their velocity, new steps are full.
  - **T** (tone, SUB / CHORD / PITCH): dark = your tones stay. PITCH with T off is not changed at all.
  - **%** (chance): lit = a few steps get less than 100 % (never the kick on the beat). Dark = your chances stay.
  - Default: V and T on, % off. A lane without that setting shows an empty dark slot.
- **LEN**: 1–64 steps (drag; double-click = 16). 16 = 1 bar, 32 = 2 bars, 64 = 4 bars. **Shift-click LEN** locks the length (light cell): ROLL, RND and INIT then keep it.
- **DIR**: FWD, REV or PING.
- **RATE** (PITCH only): BAR (each cell is one bar) or 1/16.

Steps after LEN are drawn faded: that is the lane starting again, so you see what really plays there.

Right column: **PAT** (current pattern), bar buttons **1–4** (which bar you see; the dot = bar playing now), **FOLLOW** (the view follows the playing bar), **COPY >** (copies the bar you see to the next bar and goes there; a lane that ended there grows by one bar, ready for a variation).

**Name button = mute.** Dark = muted. New hits stop, tails ring out. Mutes stay through ROLL and INIT.

**Hiss row:** the bar sets the level (−70 to −30 dB, far left = OFF). Colour: AIR, DUST or DARK. Motion: STEADY, BREATH (swells over 2 or 4 bars), PUMP (ducked by the kick), CRACKLE.

**ROLL** makes a new pattern for all unlocked lanes and the hiss. It knows dub techno: the kick mostly stays four on the floor, chord stabs land on dub positions, often as a 2-bar call and answer, a later stab in a bar sometimes answers on another tone, and tones stay in the scale. **RND** next to a lane does the same for that lane only. **BACK** undoes ROLL, RND or INIT (32 steps). **INIT** sets the basic groove and the default sound; Key and Sub Note stay.

### Pattern panel (right side of SEQ)

- **PATTERN A–H**: eight patterns in one device. Click an empty letter and it starts as a copy of the current one. While Live plays, the switch happens at the end of the bar. Pattern Slot can be automated, so you can build a song in Arrangement.
- **> MIDI CLIP**: puts the current pattern (8 bars) as a MIDI clip in the first empty clip slot of this track. The button shows the result for 2 seconds: "OK > CLIP 3", "NO EMPTY SLOT", "NO CLIPS HERE" (return or master track) or "FAILED". What goes into the clip:
  - every step's velocity and chance (Live's note Chance);
  - steps at 0 % chance as **deactivated notes** (switch them on in Live with one click);
  - **Humanize** as Live's **Velocity Range**, so every pass of the clip varies a little, just like the device plays live (chords up to 25 % softer, hats up to 45 % at Humanize 100 %).
- **DUB THROW**: while on, chords, hats and a bit of kick are thrown into the echo and the feedback goes up. Switch off and the echo dies away. Map it to a controller button.
- **Link Bus** (A–H): which NACHTBUS MIDI devices follow this NACHTBUS (see LINK below).
- **Humanize** (0–100 %): small timing (up to 6 ms) and velocity differences on hats and chords.
- **Chord Density**: how many chord stabs ROLL and RND make per bar.

### Instrument pages: KICK · SUB · CHORD · HATS · FX

![NACHTBUS, CHORD page](images/nachtbus-chord.png)

Every page has the same layout:
- **SOUND** (left): the main knobs to play with.
- **SYNTH** (middle): the deeper sound knobs, always in the same 2 × 4 layout. Top row = the source (pitch, shape, colour, drive). Bottom row = how it develops (attack, envelope/tail, tone, space).
- **Display** (right): curves show what your knobs do; the background shows how loud this sound plays right now.

**RND / BACK / INIT** at the top of each page apply to that page's knobs, with their own undo history.

Useful knobs:
- **Key** (CHORD page): the root note. With **SUB=KEY** on (SUB page) the sub follows Key automatically.
- **Scale** (CHORD page): Minor, Dorian or Phrygian.
- **Voicing** (CHORD page): 4 notes, 3 notes, inversions 1 and 2 (inv 2 = the classic dub stab), 2 notes (root + fifth), 1 note, 5 notes.
- **Sub Dec** (SUB page): from a short blip (20 ms) to a continuous drone (2000 ms).
- **RND MELODY** (SUB page): on = RND/ROLL on the SUB lane may make a bass melody; off = root only.

If a lane is muted, the knobs on its page that only change the internal sound turn grey. Knobs that also change the MIDI output stay active.

### MASTER

![NACHTBUS, MASTER page](images/nachtbus-master.png)

- **Mix**: Kick, Sub, Chord, Echo, Room, Hats, Master, Ceiling and **LIMIT** (output never goes above Ceiling).
- **STEMS**: see Separate outputs.
- **Master bus**: high-pass 25 Hz, low-pass 17 kHz, then Glue compressor, Tilt EQ, Saturate, Width and a look-ahead limiter.
- **Meters**: spectrum, vectorscope, gain reduction, LUFS-S, peak, and four crossover meters (SUB / LOW / MID / HIGH).
- Nothing on MASTER is ever randomised.

### The dancer

She moves with the music: the kick bends her knees, the sub moves her hips, chords move her arms, hats her head. More echo and room make her slower and floatier. She changes moves on a new pattern, on ROLL and on DUB THROW.

### Push

Fifteen named banks of eight encoders, no mapping needed: MIX · PERFORM · KICK/SUB · CHORD/FILTER · ECHO/ROOM · HATS · MASTER · LANE DICE · GROOVE · SYN KICK · SYN SUB · SYN CHORD · SYN HATS · SYN ECHO · MUTES.

## Tutorials

1. **Your first groove.** Press INIT, then Play. Press ROLL until you like it. Worse? Press BACK.
2. **Reading the lanes.** The white frame is each lane's play position. Set CHORD to LEN 7 and watch it drift against the kick.
3. **One sound at a time.** Mute everything except KICK and SUB. Tune the kick (KICK page) and Sub Note (SUB page) so they don't clash. Unmute the lanes one by one.
4. **Velocity.** Click a hat step near the bottom of the cell: a soft hit. Drag it up and down and watch the number.
5. **Against the bar.** Set CLS HAT to LEN 15 and OPEN HAT to PING. The pattern shifts every bar: polymeter.
6. **Moving chords.** On PITCH set LEN 4 and RATE BAR. Drag cell 2 to +3, cell 3 to −2, cell 4 to +5. The chord now changes every bar and stays in key.
7. **A bass line.** Option-drag a few SUB steps to other tones (+4, −3). Turn RND MELODY on and press RND on SUB for ideas.
8. **Keep what you made.** Set your own chord tones, turn T off on the CHORD lane and press ROLL: the rhythm changes, your tones stay.
9. **Space.** On FX set Feedback to 75 % and Echo HC to 1.2 kHz for a dark tape tail; Room Dec 8 s, Pre-Delay 60 ms.
10. **The pump.** KICK page: Duck 90 %, Duck Time 250 ms. Set the hiss to PUMP.
11. **Finish on the master bus.** Glue ratio 2:1 with 1–3 dB of gain reduction, Tilt +1 dB, Saturate 20 %, Width 120 %. Keep LIMIT on.

## Separate outputs (STEMS)

Besides the main stereo output, NACHTBUS has six extra stereo outputs:

| Output | Content |
|---|---|
| 1/2 | full mix through the master bus |
| 3/4 | Kick |
| 5/6 | Sub |
| 7/8 | Chord (dry) |
| 9/10 | Echo + Room |
| 11/12 | Hats |
| 13/14 | Hiss |

1. Make six audio tracks (Kick, Sub, Chord, FX, Hats, Hiss).
2. On each, set **Audio From** to the NACHTBUS track and pick the pair (NACHTBUS 3/4 for the kick, and so on).
3. Set **Monitor** to **In**.
4. Turn **STEMS** on (MASTER page). Output 1/2 goes silent so you hear nothing twice.

## NACHTBUS MIDI: every lane on its own track

![NACHTBUS MIDI](images/nachtbus-midi.png)

`NACHTBUS MIDI.amxd` is a MIDI effect with the same sequencer. Each lane is sent as MIDI:

| Lane | Channel | Note |
|---|---|---|
| KICK | 1 | Kick Note (C1 = 36) |
| SUB | 2 | Sub Note + the step's tone |
| CHORD | 3 | chord in Key, Scale and Voicing |
| OPEN HAT | 4 | Open Note (A#1 = 46) |
| CLS HAT | 5 | Closed Note (F#1 = 42) |

Settings, grouped by colour: **GROOVE** (Swing, Gate, Humanize…), **KEY** (Key, Scale), **DRUMS** (notes, Velocity), **SUB** (Sub Note, Octave when linked, Velocity, **SUB TIE** = steps in a row become one long note, **RND MEL**), **CHORD** (Chord Oct, **Length** of chord notes, Voicing).

**OUT** chooses what this device sends: ALL, KICK, SUB, CHORD, OPEN, CLS or DRUMS (kick + both hats). With OUT ALL each lane keeps its own channel; otherwise everything goes out on channel 1.

**LINK: follow a NACHTBUS.** Turn **LINK** on and pick the same **Link Bus** (A–H) as the NACHTBUS you want to follow. The MIDI device then plays that NACHTBUS's pattern, pattern switches, chances, LEN/DIR, Key, Scale, Voicing, Swing, Humanize and tones. Controls taken over from NACHTBUS turn grey. Per device you still set mutes, OUT, note numbers, Velocity, Gate, Length, octaves and > MIDI CLIP. Use different buses to run several NACHTBUS variations side by side.

**Setup, one track per sound:**
1. Put `NACHTBUS.amxd` on a MIDI track and make your groove there.
2. Make a MIDI track per sound (Kick, Sub, Chords, Hats).
3. On each track put **NACHTBUS MIDI** first, then your own instrument.
4. On each NACHTBUS MIDI turn **LINK** on and set **OUT** to the lane for that track.
5. Press Play. Don't want the built-in sound? Turn the NACHTBUS track down (or use its mutes).

Why not MIDI channels? Live can't filter by channel when a track's "MIDI From" is another track, so OUT is the way to split. The channels are useful for external hardware. The default notes 36, 42 and 46 hit kick, closed hat and open hat in a standard Drum Rack.

## Saving, presets, automation

- The pattern (all 8 slots), lane settings (locks, V/T/%, length locks), hiss and all knobs are saved in the Live Set and in presets, and copied when you duplicate the device or track.
- Presets: use Live's **Save Preset** button in the device title bar. Keep NACHTBUS in one fixed folder and overwrite it on updates, so your presets and Sets keep working.
- All knobs can be automated. The sequencer, echo, LFO and dancer follow Live's tempo. Works in Session and Arrangement view.

## Version history

- **v2.11.0**: much lighter for Live and other Max for Live devices: the playhead, dancer, meters and sound displays only get values while Live plays (meters only on MASTER, each display only on its own page), the dancer's clock stops when she is at rest, the displays have no clocks of their own, and the transport is checked every 10 ms instead of 5.
- **v2.10.6**: fix: v2.10.3 listened to Live's song time many times a second, which made Live slow. Now it only reads it when Play starts and once per bar.
- **v2.10.5**: lighter on Live's screen: the dancer draws 20 times a second (was 30) and rests when Live is stopped; meters and sound displays only redraw when something changed and only on the page you see.
- **v2.10.4**: OVERSTAP's NEXT menu can switch the pattern slot (A–H) of the NACHTBUS on the same Link Bus, at the end of the bar.
- **v2.10.3**: when Live's song-position clock does not reach the device, NACHTBUS asks Live for the song position instead, so the pattern is on the right beat (also when you press Play in the middle of a song).
- **v2.10.2**: RND switch H renamed to V (velocity); last Dutch texts removed.
- **v2.10.1**: RND/ROLL (T on) sometimes gives a later chord stab in the bar its own tone, also at LEN 16 (the first stab of a bar stays on the root).
- **v2.10.0**: all text in English. MIDI clip export adds Velocity Range (from Humanize) and keeps 0 % steps as deactivated notes.
- **v2.9.0**: per-lane V / T / % switches (velocity / tone / chance) for RND and ROLL.
- **v2.8**: every lane is edited the same way (velocity per step, Option-drag for tones), clearer cells, export button feedback.
- **v2.7**: reliable pattern saving, Play-start fix, Link Bus A–H, PITCH RATE BAR display, version label.
- **v2.0 – v2.6**: lanes up to 64 steps, Voicing, LEN lock, tones per SUB and CHORD step, SUB TIE, chord Length, OUT menu, Live colours, sample-accurate MIDI timing.
- **v1.x**: first release, instrument pages, SYNTH modules, pattern slots, MIDI export, STEMS, NACHTBUS MIDI with LINK.

## Building from source

The devices are generated by Python 3 scripts in [`source/`](source/) (no extra packages needed). Run them in this order from the `source/` folder:

```sh
python3 gen_dsp.py                                # writes nachtbus.genexpr (sound engine + sequencer)
python3 gen_midi.py                               # writes nachtbus_midi.genexpr
python3 mk_engine_js.py                           # writes ../device/nb_engine.js
python3 build_amxd.py ../device/NACHTBUS.amxd
python3 build_midi.py "../device/NACHTBUS MIDI.amxd"
```

| File | What it is |
|---|---|
| `params.py` | All device parameters (names, ranges, defaults, pages) and the version number |
| `seqgen.py` | Sequencer code shared by both gen~ patches |
| `gen_dsp.py`, `gen_midi.py` | Generate the gen~ code of NACHTBUS and NACHTBUS MIDI |
| `mk_engine_js.py` | Generates `nb_engine.js` (RND / BACK / INIT for the sound pages) |
| `build_amxd.py`, `build_midi.py` | Build the `.amxd` devices; they also write a readable `.maxpat` copy here |
| `*.genexpr`, `*.maxpat` | Generated output, kept in the repository so changes are easy to compare |

The other `nb_*.js` files in `device/` are written by hand.

The images in [`images/`](images/) are rendered from the device files by [`tools/render_screenshots.js`](tools/) (Node.js + Playwright): it draws the Live controls from the `.maxpat` and runs the device's own `nb_*.js` display code, so no Live is needed. Run `node render_screenshots.js` in `tools/` after a UI change.

## License

NACHTBUS is licensed under [CC BY-NC-SA 4.0](../LICENSE).
