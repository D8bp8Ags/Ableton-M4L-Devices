# OVERSTAP

**One knob for transitions.** OVERSTAP is a Max for Live audio effect with one big TENSION knob. Turn it up and
everything that builds tension comes in together: the filter closes, a noise wash rises, echo and space grow,
the sound opens up in stereo and, if you like, gets chopped up faster and faster. Press RIDE and OVERSTAP turns
it up for you, in time with your song, and drops back to nothing exactly on the bar line. With LINK on it
follows NACHTBUS: when NACHTBUS switches to the next pattern, OVERSTAP drops on that same bar.

![OVERSTAP](images/overstap.png)

## Quick start

1. Put OVERSTAP on a track, a group, or the Master track (everything you want to build up).
2. Press Play in Live.
3. Press **RIDE**. TENSION climbs for the chosen LENGTH (4 bars by default) and drops on the bar line.
   Playing a loop? Set **AUTO RIDE** to the length of your loop (for example every 16 bars) and OVERSTAP rides
   into every loop start by itself.

Or turn **TENSION** by hand, and press **DROP** when you want it to drop: it waits for the next bar line.

## The controls

**Left: the ride**

| Control | What it does |
|---|---|
| LENGTH | How long RIDE builds up: 1, 2, 4, 8 or 16 bars, or Hold. A RIDE always ends on a bar line of that size in your song: a 4-bar RIDE ends on bar 5, 9, 13 and so on, an 8-bar RIDE on bar 9, 17, 25. If less than a beat is left, it takes the next one. Hold builds up for 4 bars and stays at the top until you press DROP. |
| RIDE | Starts a build-up. Stays lit while it rides. Waits for the transport if Live is stopped. Can be mapped to a key or a pad. |
| DROP | Drops on the next bar line. Press again while it is lit to drop right away. Pressed just after a bar line (within a 32nd note), it drops right away. Stopping Live also drops. |
| TAILS | On: after the drop the echo and the space ring on for a moment, like a dub throw. Off: they stop at the drop too. |
| LINK + BUS | Listens to NACHTBUS on the same Link Bus (see below). |
| NEXT | Greyed out while LINK is off. With LINK on: the NACHTBUS pattern (A-H) that starts at the drop. keep = OVERSTAP does not choose. |

**Middle: TENSION and the display**

TENSION is the one knob. RIDE does not move the knob itself: the display shows what really happens (knob or
RIDE, whichever is higher). After a drop the knob is turned back to 0, ready for the next build-up.

The display shows:
- the state on top (READY, DROP IN 2 BARS 1 BEAT, HOLD, DROP AT NEXT BAR, DROP!, TAIL) and the tension in %,
- the last seconds of tension (orange) and the tail after a drop (blue),
- a bar under it with the progress of the RIDE, one tick per bar,
- six small bars: grey = how much of an effect TENSION can bring in, orange = how much is in right now,
- the LINK status.

**Right: how much of each effect TENSION brings in** (0 = that effect is off)

| Control | What it does |
|---|---|
| Filter + type | High-pass: bass and body are taken away from the bottom up (up to about 3 kHz at 100). Low-pass: the sound gets darker from the top down (down to about 400 Hz). |
| Noise | A noise wash that rises and gets brighter. |
| Echo + time | Echoes in time with the song, bouncing left and right, getting longer as TENSION rises. Time: 1/16, 1/8, dotted 1/8 or 1/4. |
| Space | A big room that grows around the sound. |
| Chop | Above half TENSION the sound is cut up in 8ths, then 16ths, then 32nds: a roll into the drop. Off by default. |
| Wide | The sound gets wider in stereo. |
| Riser | A tone that sweeps up from low to high. Off by default. |

**Far right: the shape of the build-up**

| Control | What it does |
|---|---|
| PRESET | Fills in the effect knobs, filter type, echo time, curve and BEFORE THE DROP. Dub: lots of echo and space. Rave: noise, riser, chop and a beat of silence. Subtle: a little of everything. Dark: low-pass, big space and a tape stop. Custom leaves your knobs alone. You can change everything afterwards. |
| CURVE | How RIDE climbs. Even: the same speed all the way. Late: slow at first, steep at the end. Early: fast at first, then it levels off. |
| DIRECTION | Up: RIDE builds up and drops. Down: RIDE starts at full and goes back to nothing over LENGTH, for a break or an outro (Hold = 4 bars). |
| AUTO RIDE | RIDE starts by itself, so the drop lands on every 8th, 16th or 32nd bar line of your song, also when Live plays a loop. It starts LENGTH bars before that line (Hold counts as 4 bars). Is LENGTH as long as the AUTO distance or longer, it rides the second half (4 bars when every 8). RIDE and DROP still work by hand. |
| BEFORE THE DROP | Just before the drop of a RIDE (or a waiting DROP): Nothing, Silence (1/2 or 1 beat: everything goes quiet, then the drop hits) or Tape stop (1/2 or 1 beat: the sound slows down to a halt). |

While TENSION is up, OVERSTAP keeps the level in check: the output is never louder than what comes in.
With TENSION at 0 and no tail ringing, OVERSTAP passes your sound through unchanged.

## LINK with NACHTBUS

1. Set LINK on, and BUS to the same Link Bus as your NACHTBUS (BUS A if you never changed it).
2. The display shows `NACHTBUS BUS A - PATTERN C`: OVERSTAP hears NACHTBUS.
3. Press RIDE (a long LENGTH, or Hold) and queue the next pattern in NACHTBUS when you want the new part to start.
   NACHTBUS switches at the end of the bar, and OVERSTAP drops on that same bar line.

**Let OVERSTAP choose the next pattern:** set NEXT to a pattern, for example `Next: D`. In the last bar of a
RIDE (or when DROP waits for the bar line) OVERSTAP tells NACHTBUS to switch to D, so the new part starts exactly
on the drop. This needs NACHTBUS v2.10.4 or later.

Every pattern switch in NACHTBUS drops OVERSTAP, also when you turned TENSION up by hand. Nothing in NACHTBUS
needs to change for this; NACHTBUS MIDI and OVERSTAP can listen to the same bus.

## Good to know

- Timing follows Live's transport and song position, and assumes 4/4.
- Put OVERSTAP on a group with everything except the drums if you want the beat to stay dry, or on the Master
  for the whole mix.
- All settings are Live parameters: they are saved with your Set and can be automated. The first eight are in
  the device's parameter bank (Tension, Ride, Drop, Length, Filter, Noise, Echo, Riser) for Push and controllers.

## Files

```
device/     OVERSTAP.amxd, ov_core.js (buttons, LINK, display data), ov_view.js (display)
source/     build_overstap.py (builds the .amxd), overstap.genexpr (the sound engine), OVERSTAP.maxpat
tools/      gensim.js + test_dsp.js (tests the sound engine in Node), render_screenshots.js + render.html
            (tests engine and core together, renders images/overstap.png)
```

Keep `OVERSTAP.amxd`, `ov_core.js` and `ov_view.js` together in one folder.

## Version history

- **v1.2.1**: AUTO RIDE did nothing when LENGTH was as long as the AUTO distance or longer; it now rides the
  second half. The display shows the length AUTO RIDE uses.
- **v1.2.0**: AUTO RIDE: RIDE starts by itself so the drop lands on every 8, 16 or 32 bars, also in a loop.
  An armed DROP or a RIDE that ends at the loop end now also drops when Live jumps back to the loop start.
- **v1.1.2**: BUS and NEXT are greyed out while LINK is off (they only work with LINK on).
- **v1.1.1**: Live got slow. OVERSTAP no longer follows the song position continuously; it reads it when Live
  starts playing and once per bar.
- **v1.1.0**: NEXT (OVERSTAP picks the NACHTBUS pattern that starts at the drop), Riser tone, BEFORE THE DROP
  (silence or tape stop), CURVE, DIRECTION (RIDE down for breaks and outros), PRESET (Dub, Rave, Subtle, Dark).
  Lighter on Live: the engine is read 15 times a second and the display is only redrawn when something changes.
- **v1.0.2**: the build-up was too loud. A level keeper now makes sure that, while TENSION or a tail is in,
  the output is never louder than what comes in (it only turns down, at most 9 dB). Noise, echo and space are
  a bit softer too.
- **v1.0.1**: RIDE kept waiting for play while Live was playing. The song position now comes from the beat
  clock plus Live's own song time, so RIDE and DROP no longer depend on one clock that Live may not deliver.
- **v1.0.0**: first version. TENSION with filter, noise, echo, space, chop and wide; RIDE (1-16 bars or Hold)
  ending on the bar line; DROP on the next bar line; TAILS; LINK with NACHTBUS.

## License

[CC BY-NC-SA 4.0](../LICENSE). You may use OVERSTAP in your own music, also when you release or sell that music.
