# ZIJSPOOR

**Variations without the hassle.** A Max for Live MIDI effect that makes four variants of a MIDI clip,
each with only one change: other notes, other timing, other note lengths, or a few gaps.
The variants go into the empty clip slots below the original, so you can launch them one after the other
and hear right away which one works. The original clip is never changed.

![ZIJSPOOR](images/zijspoor.png)

Version: **v1.6.1** (the version is shown under the name on the device).

## How to use it

The device shows these steps itself until you pick a clip, and the line at the bottom always says what to do next.

![ZIJSPOOR before you pick a clip](images/zijspoor-start.png)

1. Put ZIJSPOOR on any MIDI track (it lets MIDI pass through unchanged).
2. In **Session view**, click the MIDI clip you want variants of. It can be on any track.
3. Click **2. GET CLIP**. The source shows under the button as `track: clip name`.
4. Click **3. MAKE**. Variants **A**, **B**, **C** and **D** appear in the empty clip slots below the original,
   named `<clip name> [A]` ... `[D]`. When a clip of something else is in the way, ZIJSPOOR puts in new empty
   scenes just above it, so the variants always stay right under the original.
5. **Click a picture** in the display to play that clip (it is also selected, so you see it in the clip view).
   A cyan frame = playing, an orange frame = waiting to start (Live's launch quantization).
6. Like one? Click **LOCK** under it. Press **MAKE** again: the locked variants stay, the others get a new try.
   A variant that is playing keeps playing (with its new notes) and stays selected, so you can change its menu,
   **STYLE** or **AMOUNT**, press **MAKE** and hear the result right away.
7. Not better? **BACK** puts the variants back as they were before the last MAKE, in one click.
8. **CLEAR** deletes the variants that are not locked. **STOP** stops the clips on that track.

To keep a variant for good, rename the clip (or move it). ZIJSPOOR only touches clips named `<clip name> [A]` ... `[D]`.
Everything can also be undone with Live's Undo (Ctrl/Cmd+Z), but one MAKE takes several Undo steps: **BACK** is quicker.

## What changes

Each variant has its own menu under its picture that chooses what it changes (defaults: A = other notes,
B = timing, C = note length, D = gaps). **AMOUNT** chooses how many of the notes change (5 to 100%, at least one note).

| Change | What happens |
|---|---|
| Other notes | Notes move to a neighbouring note that is already in your clip, so the variant stays in the same key. |
| Octave | Notes jump one octave up or down. |
| Timing | Notes move one 16th earlier or later (two at a high amount). Notes that fall off the end of the loop come back at the start. |
| Note length | Notes get twice as long or half as long. |
| Velocity | Notes get softer or louder. |
| Gaps | Some notes are taken out of the variant, so you hear rests. The original keeps them. At least one note stays. |
| Extra hits | Softer copies of notes on free 16ths close by (same pitch): fills and ghost notes. |

**Drum tracks:** on a track with a Drum Rack, another note means another drum sound and an octave means nothing,
so there **Other notes** and **Octave** add extra hits instead.

## Style and style settings

**STYLE** (left) is a starting point. Choosing a style fills in the **STYLE SETTINGS** panel (right); after that you
can change every setting yourself. Your own settings are saved with the Set (opening the Set does not reset them).
It works with any MIDI clip.

| STYLE | Swing | Offbeat | Human | Lengths | Accent | Root + fifth |
|---|---|---|---|---|---|---|
| Free | 0 | 50 | 0 | Free | None | off |
| Dub techno | 0 | 90 | 0 | Short + long | Offbeat | on |
| House | 25 | 80 | 25 | Short | Offbeat | off |
| Techno | 0 | 35 | 0 | Very short | On the beat | on |
| Hip hop | 65 | 30 | 80 | Medium | On the beat | off |

What each setting does:

| Setting | Used by | What it does |
|---|---|---|
| Swing | Timing | How late the in-between 16ths are played. 0 = straight. |
| Offbeat | Timing | Where moved notes like to land: 0 = on the beat, 50 = anywhere, 100 = on the offbeat (the "and"). |
| Human | Velocity | Random softer and louder, for a played feel. |
| Lengths | Note length | Which lengths notes get: Free (twice or half as long), Very short, Short, Medium, Long, Short + long. |
| Accent | Velocity, Gaps | Which notes get louder, and which notes Gaps keeps: none, the ones on the beat, or the offbeat. |
| Root + fifth | Other notes | Prefer the root, fifth and octave of the lowest note in the clip. |

With the Free settings, every change is the plain one from the table above. Octave and Extra hits are the same in every style.

In the display, the changed notes are orange and notes that were taken out (gaps) are orange outlines. All five pictures use the same
note range and time, so you can compare them at a glance.

## Good to know

- Works with Session view clips. The source and its variants are always on the same track.
- The source is saved in the Set: after opening the Set again, ZIJSPOOR finds the clip (by name) and its variants.
  If you rename the source clip, ZIJSPOOR follows it and renames the variants too.
- If you select a variant and click **GET CLIP**, ZIJSPOOR takes its original as the source.
- A source clip without a name gets one (`Clip <scene number>`), so the variants can be found again.
- BACK works once after each MAKE, while the Set is open.
- Hover over any control to read what it does in Live's Info View.

## How it is built

- `device/ZIJSPOOR.amxd` is generated by `source/build_zijspoor.py` (`python3 build_zijspoor.py ../device/ZIJSPOOR.amxd`),
  which also writes `source/ZIJSPOOR.maxpat` (the same patcher as readable JSON).
- `device/zs_core.js` holds the Live API code: it reads the notes of the source, copies the clip with
  `duplicate_clip_to` and writes the changed notes. The source is one hidden parameter ("Zijspoor Data", a `pattr`
  in parameter mode), so Live saves it in the Set.
- `device/zs_view.js` draws the five note pictures.
- `tools/render_screenshots.js` runs the core against a small pretend Live Set and renders `images/zijspoor.png`.
  `node render_screenshots.js --test` only checks the core.

## Version history

- **v1.6.1**: much lighter on Live: twice a second it only checks which clip plays; the note pictures are read again after each action and every 6 seconds.
- **v1.6.0**: STYLE SETTINGS panel: STYLE fills in Swing, Offbeat, Human, Lengths, Accent and Root + fifth, then you can change them.
- **v1.5.0**: a menu per variant for what it changes (replaces CHANGE), Extra hits, drum tracks get extra hits instead of other notes, BACK undoes the last MAKE in one click, variants stay right under the original, renaming the original is followed. STYLE moved to the left.
- **v1.4.0**: STYLE menu: Free, Dub techno, House, Techno, Hip hop steer the changes.
- **v1.3.0**: Gaps now really take notes out (before, they were only muted, which you could not hear or see clearly).
- **v1.2.0**: MAKE again no longer stops or deselects a playing variant: it gets its new notes in place and keeps playing.
- **v1.1.0**: easier to start: numbered steps on the device, a four-step guide in the display until you pick a clip, and the status line always shows the next step.
- **v1.0.0**: first version: GET CLIP, MAKE four variants (Mix, other notes, octave, timing, note length, velocity, gaps), AMOUNT, LOCK, CLEAR, click to play.

## License

[CC BY-NC-SA 4.0](../LICENSE). You may use ZIJSPOOR while making music that you release or sell.
