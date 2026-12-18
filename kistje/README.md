# KISTJE

A drum kit from a folder of samples. Point KISTJE at a folder, press MAKE KIT and you get a Drum Rack with a fitting sample on each of eight pads: a kick on KICK, a snare on SNARE, hats on the hat pads. Don't like a sound? RND gives that one pad another sample. Like one? LOCK it, and MAKE KIT leaves it alone. BACK undoes the last step.

Max for Live MIDI effect. Needs Live 12.4 or newer (that version lets Max for Live load samples into Simpler).

![KISTJE](images/kistje.png)

## How to use it

1. Put KISTJE on an **empty MIDI track** (or on a track that already has a Drum Rack).
2. Pick your samples in the **list** at the top left. It shows the samples in your User Library, Ableton's packs, and every folder you added with **ADD FOLDER** (a sample pack, your own sample folder ...), each with the folders inside it. KISTJE remembers added folders in every Set (in `kistje_folders.txt` next to the device). Folders inside the folder you pick are searched too (wav, aif, flac, mp3, ogg). A whole pack works best: then every pad finds something that fits. The folder name and the number of samples appear under the list.
3. Press **MAKE KIT**. The first time, a Drum Rack is added right after KISTJE. Every pad that is not locked gets a random sample that fits it.
4. **Click a pad** in KISTJE to hear it.
5. **RND** on a pad = another sample for that pad only. **LOCK** = keep this one when you press MAKE KIT again.
6. **BACK** undoes the last MAKE KIT or RND (up to 20 steps). After the very first MAKE KIT it removes the Drum Rack again.

![Before the first kit](images/kistje-start.png)

## The pads

| Pad | Note | Takes samples called (or in a folder called) |
|---|---|---|
| KICK | C1 (36) | kick, kik, BD, bassdrum |
| RIM | C#1 (37) | rim, rimshot, stick |
| SNARE | D1 (38) | snare, snr, SD |
| CLAP | D#1 (39) | clap, CP, snap |
| CL HAT | F#1 (42) | hat, hihat, HH, CH, closed (not open) |
| PERC | G1 (43) | perc, conga, bongo, tom, shaker, tambourine, cowbell, clave, block |
| OP HAT | A#1 (46) | open, OH, OHH |
| CYMBAL | C#2 (49) | crash, ride, cymbal, splash, china |

The notes are the usual drum notes, so NACHTBUS MIDI (kick C1, closed hat F#1, open hat A#1) and most drum clips play the kit right away.

Normally a pad only takes samples whose file name or folder says what it is. The file name counts most: a file called "Kick ..." wins over any file that is only in a folder called "Kicks". When nothing in the folder fits a pad, any sample is used and the message line says so. **PICK** shows how the pads choose: **BY NAME** (normal) as described here, or **MIX**: any sample can land on any pad, for surprises.

## Good to know

- KISTJE only fills the eight pads above. Other pads of the Drum Rack are not touched.
- A pad where you put your own instrument (not a Simpler) is left alone.
- Each pad is a normal Simpler in one-shot mode. Tune, filter or shape it in Live as usual.
- The folder, the pads and the locks are saved with the Set. Live saves the samples with the Set too (use Collect All and Save to keep them together with the Set).
- KISTJE does nothing in the background: it only talks to Live when you press something.
- Each change is also one step in Live's own undo (Ctrl/Cmd+Z), but BACK does a whole MAKE KIT in one click.

## Files

```
device/   KISTJE.amxd, kj_core.js (the logic), kj_view.js (the pads display)
source/   build_kistje.py (builds the .amxd from code), KISTJE.maxpat
tools/    render_screenshots.js + render.html (the images, and a test against a pretend Live Set: node render_screenshots.js --test)
images/   kistje.png, kistje-start.png
```

## Versions

- **v1.1.0**: a list of your sample folders in the device (User Library samples, Ableton's packs, folders you add with ADD FOLDER), so no more dragging. The drop box and UP are gone.
- **v1.0.8**: the folder name and the number of samples each have their own line (Live does not wrap text).
- **v1.0.7**: MAKE KIT is a clear orange button that lights up when pressed, and pads that got a new sample light up. With BY NAME, a pad with no fitting sample in the folder is left as it was (no more claps on every pad). The message says how many pads have a fitting sample. UP sits next to CHOOSE FOLDER.
- **v1.0.6**: the ANY SAMPLE switch is now PICK with two choices, BY NAME and MIX, so you always see which one is on.
- **v1.0.5**: drop a whole folder from Finder on the folder name (under the drop box).
- **v1.0.4**: clicking a pad plays it (the note now goes out the same way as all other MIDI). Shorter message when no names fit.
- **v1.0.3**: MAKE KIT fills the pads (v1.0.2 added the Drum Rack but left the pads empty). If Live refuses something, the message line now says what.
- **v1.0.2**: dropping a sample works (the drop box is now set up the way Live needs it). BY NAME is now ANY SAMPLE (off = samples are picked by name, as before).
- **v1.0.1**: dropping a folder does not work in Live (only files), so the box now says "drop ONE sample", and the new **UP** button moves to the folder above.
- **v1.0.0**: first version. Folder or drop, MAKE KIT, eight pads with RND and LOCK, BY NAME, BACK.

## License

CC BY-NC-SA 4.0. Music you make with this device is yours, and you may sell it.
