# Ableton M4L Devices

Free Max for Live devices for Ableton Live.

## Devices

| Device | Type | Description | Latest |
|---|---|---|---|
| [NACHTBUS](nachtbus/) | Instrument + MIDI effect | Dub techno groovebox: six step-sequencer lanes (1–64 steps), its own kick / sub / chord / hats / echo / room engine, master bus and a dancer. NACHTBUS MIDI sends the same sequencer as MIDI to your own instruments. | [v2.10.3](https://github.com/D8bp8Ags/Ableton-M4L-Devices/releases/tag/nachtbus-v2.10.3) |
| [LOGBOEK](logboek/) | Audio effect | Where was I? A note for next time that greets you when you open the Set, a log book, a to-do list, markers, an idea button, track status, session summaries, a focus-block timer with break reminder and eight snapshots (mix, solo, devices, knobs, tempo, crossfader, playing clips) with A/B and BACK. All saved in the Set, and optionally as a text file. | [v1.6.0](https://github.com/D8bp8Ags/Ableton-M4L-Devices/releases/tag/logboek-v1.6.0) |
| [ZIJSPOOR](zijspoor/) | MIDI effect | Variations without the hassle: makes four variants of a MIDI clip in the empty slots below it, each with one change you choose (other notes, timing, note length, velocity, gaps or extra hits), optionally in a style (dub techno, house, techno, hip hop) that you can fine-tune. Lock the ones you like, roll the rest again, BACK in one click. The original is never changed. | v1.6.1 |
| [OVERSTAP](overstap/) | Audio effect | One knob for transitions: TENSION brings in filter, noise wash, echo, riser, space, chop and stereo width together, without getting louder. RIDE builds it up (or fades it down) over 1–16 bars with a curve of your choice and drops exactly on the bar line, with silence or a tape stop just before if you like. Presets for dub, rave, subtle and dark. With LINK it drops when NACHTBUS switches pattern, and can pick the next NACHTBUS pattern itself. | v1.2.1 |
| [KISTJE](kistje/) | MIDI effect | A playable drum kit in seconds: pick a sample pack (your Places from Live's browser are in its list), MAKE KIT, and get a Drum Rack with a fitting sample on each of twelve pads, mixed like a pro drum kit (balance, low cut, tails to the tempo, kick tuned to your key), a finish on the whole kit (Clean / Punchy / Dusty / Wide) and a starter beat. Pick a GENRE and it chooses samples, tails, low cut, glue and groove for it, with swing as often as the genre uses it, extra layers and a played touch, and a four-bar starter beat with a fill. + NEW CLIP makes a new beat or a top, hat, perc, ride or clap loop; SPLIT BEAT splits a beat you clicked into those loops; > WAV makes audio of the clip you clicked, on its own track. HAT CHOKE sets whether the closed hat stops the open hat (ON) or they play together (OFF). RND swaps a pad (now or on the next beat); SIMILAR / OTHER pick by sound. LOCK, MUTE, favourites, kits A / B / C, BACK. Needs Live 12.4. | v1.25.1 |

[![NACHTBUS](nachtbus/images/nachtbus-seq.png)](nachtbus/)

[![LOGBOEK](logboek/images/logboek.png)](logboek/)

[![ZIJSPOOR](zijspoor/images/zijspoor.png)](zijspoor/)

[![OVERSTAP](overstap/images/overstap.png)](overstap/)

[![KISTJE](kistje/images/kistje.png)](kistje/)

## Download and install

1. Open [Releases](https://github.com/D8bp8Ags/Ableton-M4L-Devices/releases) and download the zip of the device you want.
2. Unzip it into your Live User Library, for example `User Library/MaxforLive/<DEVICE>/`. Keep all files of a device together in one folder.
3. Drag the `.amxd` onto a track in Live. Each device folder has a README with the details.

Requirements: Live 12 Suite, or Live 12 Standard with Max for Live. macOS and Windows.

## Repository layout

```
<device>/
  README.md     manual and version history
  device/       the files you install (.amxd + scripts)
  images/       screenshots used in the README
  source/       build scripts and generated sources
  tools/        helper scripts (for example rendering the screenshots)
```

Releases are tagged per device and version, for example `nachtbus-v2.10.1`.

## License

[CC BY-NC-SA 4.0](LICENSE): free to use, share and modify for non-commercial purposes, with credit, and modified versions must be shared under the same license. You may use the devices in your own music, also when you release or sell that music.
