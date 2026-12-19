# KISTJE

A playable drum kit in seconds, from your own samples. Pick a sample pack in the list, press MAKE KIT, and you get a Drum Rack with a fitting sample on each of twelve pads (a kick on KICK, a snare on SNARE, a shaker on SHAKER ...), mixed the way producers mix drums (kick and snare up front, the rest balanced below, low rumble and long tails cleaned up, the kick tuned to your key), a finish on the whole kit, and a starter beat that already plays. Pick a GENRE and KISTJE chooses the samples, the tails, the finish and the groove for it. Then shape the kit while the beat keeps going: RND swaps one pad (right away, or on the next beat with BEAT), SIMILAR finds a sample that sounds close to the one you have, OTHER one that sounds clearly different. Keep what you like with LOCK and the heart, silence a pad with MUTE, keep three kits side by side (A, B, C), and BACK undoes the last step.

Max for Live MIDI effect. Needs Live 12.4 or newer (that version lets Max for Live load samples into Simpler).

![KISTJE](images/kistje.png)

## How to use it

1. Put KISTJE on an **empty MIDI track**.
2. Pick your samples in the **list** at the top left. It shows the folders under **Places** in Live's browser (the folders you added there yourself, like your sample packs on another disk), the samples in your User Library, Ableton's packs, and every folder you added with **ADD FOLDER** (a sample pack, your own sample folder ...), each with the folders inside it. KISTJE remembers added folders in every Set (in `kistje_folders.txt` next to the device). Folders inside the folder you pick are searched too (wav, aif, flac, mp3, ogg). A whole pack works best: then every pad finds something that fits. The folder name and the number of samples appear under the list.
3. Press **MAKE KIT**. The first time, a kit rack (**KISTJE KITS**, with a Drum Rack inside) is added right after KISTJE and a one-bar **starter beat** clip is made and played. Every pad that is not locked gets a sample that fits it.
4. **Click a pad** in KISTJE to hear it.
5. **RND** on a pad = another sample for that pad only. With **BEAT** (top right, next to KIT) the new sample comes in on the next beat while Live plays, so the groove keeps going; with **NOW** (the default) right away. **LOCK** = keep this one when you press MAKE KIT again. **MUTE** = the pad is silent (Live's own mute on its chain in the Drum Rack, per kit; MAKE KIT and RND keep it). The **heart** = a favourite.
6. **BACK** undoes the last change (up to 20 steps). After the very first MAKE KIT it removes the kit rack again.

## The panel on the right

- **KIT A / B / C**: three kits. Switch to B and it starts as a copy of A; change it with RND or MAKE KIT. Each kit has its own Drum Rack inside **KISTJE KITS** (an Instrument Rack with a chain per kit) and only the chain of the kit in use is on, so switching kits loads nothing and is instant. NOW | BEAT next to KIT: switch right away, or on the next beat while Live plays. A new kit is a copy that has no Drum Rack of its own yet: the kit it copies plays on, so switching to it loads nothing. It gets its own Drum Rack the first time you change it (MAKE KIT, RND, MUTE ...); with MAKE KIT each pad is loaded only once. When a kit does need samples loaded, they come in one pad at a time while the kit you were on plays on, so Live does not freeze. Delete a kit's chain in KISTJE KITS and that kit starts again as a copy.
- **RND GIVES**: **ANY** = a random sample that fits the pad. **SIMILAR** = a sample that sounds close to the one on the pad now. **OTHER** = one that sounds clearly different. For SIMILAR and OTHER, KISTJE listens to the sample on the pad and to up to 16 others (how loud, how bright, how long, how fast it dies away, and the pitch of low sounds). MAKE KIT does the same for every pad that is not locked.
- **SAMPLES FROM**: **FOLDER** = the folder picked in the list. **HEARTS** = only your favourites, from all folders and packs together. Favourites are kept in `kistje_hearts.txt` next to the device, so they are there in every Set.
- **SOUND**: **MIX READY** (normal) prepares every pad the way a drum mix is usually built. Each sample's loudness is measured and set with Simpler's Gain knob: the kick is the loudest and the rest sits below it (snare and clap about 12 dB, hats and shaker more). Every pad gets a low cut with Simpler's own filter (high pass), set per pad and genre; the kick always keeps everything above 30 Hz, so the kick and the bass have the low end to themselves. Each pad rings for a set number of beats at the tempo of your Set, with a short fade at the end so nothing clicks; a sample that is shorter stays as it is. The kick is tuned to the key of your Set (Live's key and scale setting), and the open hat stops when the closed hat plays (choke). **AS IS** = the samples as they are.

## The panel on the far right: style

- **GENRE**: Any, Techno, House, Hip hop, Trap, Dub techno, Drum & bass, Lo-fi, Tech house, Melodic techno, Melodic house, Deep house, Afro house, Trance, Indie dance, Breaks. With a genre, MAKE KIT and RND listen to up to 10 samples per pad and take one of the two that suit the genre best: the kind of kick (its pitch and length, for example a long low 808 for trap, a short punchy one for drum & bass) and how bright or dark the hats, snares and claps are. The genre also sets how long each pad rings, how much low end is cut, and the starter beat: four bars built on a groove that is common in that genre (each genre has two or three; + NEW CLIP with Beat picks one), with the extra layers the genre uses (a second hat, shaker, conga or tom, each now and then), a touch on hats and percussion (some hits loud, some soft), a cymbal on the first beat, a fourth bar that changes a little and ends with a fill, and, when SWING says so, swing. Classic house plays its percussion a little late. With a genre, PERC also prefers the kinds of percussion that genre uses most (shakers and toms in melodic and afro house, toms and claves in techno, tambourine, bongo and conga in house). When your Set's tempo is far from what the genre usually uses, the message line says so.

  | Genre | Usual tempo | Starter beat |
  |---|---|---|
  | Techno | 130-140 | kick on every beat, clap on 2 and 4, open hat and ride on every offbeat, a 16th hat layer, percussion off the beat, almost never swing |
  | House | 122-128 | kick on every beat, clap on 2 and 4, open hat on every offbeat, a few soft hats, shaker or congas; swings more than half of the time (57 %) |
  | Hip hop | 85-95 | boom bap: kick on 1 and the "and" of 3, snare on 2 and 4, swung 8th hats, a ghost snare |
  | Trap | 130-160 | half time: clap on 3, a bouncing kick (for an 808), 8th hats with fast rolls before the clap and at the end of the bar |
  | Dub techno | 118-124 | soft kick on every beat, soft offbeat hat, rimshots off the beat, little or no snare |
  | Drum & bass | 165-178 | two-step: kick on 1 and the "and" of 3, snare on 2 and 4, 8th hats or ride, ghost snares |
  | Lo-fi | 70-90 | lazy boom bap with heavy swing, soft hats and shaker, played a little loose |
  | Tech house | 125-128 | kick on every beat with an extra one now and then, clap on 2 and 4, offbeat open hat, busy 16th hats, short percussion hits; swings half of the time (56 %) |
  | Melodic techno | 123-126 | kick on every beat, clap on 2 and 4 (sometimes only 4), offbeat open hat, 16th hats with the offbeat loudest, ride, rimshots off the beat |
  | Melodic house | 121-124 | kick on every beat, clap on 2 and 4, offbeat hats and ride, rimshot on 2 and 4, sparse percussion |
  | Deep house | 122-125 | kick on every beat, clap on 2 and 4, soft-loud 16th hats, offbeat open hat, rimshot on 2 and 4, almost never swing |
  | Afro house | 120-122 | kick on every beat, claps between the beats, rims in threes (3-3-4), three-against-two percussion, 16th hats |
  | Trance | 130-140 | kick on every beat, clap on 2 and 4, 16th hats, offbeat open hat and ride, straight |
  | Indie dance | 125-126 | kick on every beat, clap on 2 and 4, offbeat hats, percussion in pairs, straight |
  | Breaks | 122-129 | broken kick (1 and the "and" of 3), snare on 2 and 4 with ghost notes, busy hats |

  In the 4/4 dance genres (techno, house and the genres below lo-fi) every hit of kick, clap and snare has about the same velocity. Choosing a genre also picks the KIT SOUND that suits it; you can change that after.
- **KIT SOUND**: a finish on the whole kit, made of Live's own devices right after the Drum Rack (named "KISTJE Glue", "KISTJE Comp" ..., in a rack "KISTJE KIT SOUND"). **Clean**: a Glue Compressor with the genre's timing (4:1, 2:1 for classic house; attack 1 ms for melodic techno and tech house, 3 ms for techno and house, 30 ms for afro house, trance, indie dance and breaks). **Punchy**: Compressor (peak, 4:1, attack 0.01 ms, release 30 ms) and a Saturator as a clipper (Digital Clip: drive up, output down by as much, so only the loudest peaks are cut). **Dusty**: Drum Buss (soft drive, no boom, no compressor, half wet), a light glue, and a Saturator with Analog Clip and Color. **Wide**: glue, and Utility for a wider stereo image with the low end kept in the middle (bass mono from 120 Hz). A KIT SOUND changes the sound, not the volume: the compressors' threshold follows how loud the kit comes in (the loudest pad, its MIX READY gain and the Simpler's Volume), they take about 1 to 4 dB off (KIT SOUND AMOUNT) and give it back, and the clippers are set from the kit's loudness, so KIT SOUND AMOUNT says how many dB of the loudest peaks are cut (1 to 5). Choosing a genre picks the KIT SOUND that suits it. The five devices (KISTJE Buss, Comp, Glue, Saturator, Wide) sit in one Audio Effect Rack, **KISTJE KIT SOUND**, right after the Drum Rack (fold it to keep the chain tidy). They are put there once; a KIT SOUND only switches the ones it uses on and the rest off, so switching is quick (devices that are off cost no CPU). **Off** switches them all off. Devices of your own after the rack are never touched.
- **KIT SOUND AMOUNT**: how strong the KIT SOUND is.
- **SWING** (in the CLIP section, for new clips): swing in new beats and loops. **Auto** (normal): as often as the genre usually swings (most beats are straight; house and tech house swing about half of the time). **Off**: always straight. **On**: always, with the genre's swing (a soft swing, house about 57 %, most other genres 53-55 %). The clip name ends in "swing" when it swings. SWING only changes **new** clips: the swing is in the notes themselves. For swing on a clip that already plays, use Live's own **Groove** (Groove in the clip view, for example "Swing 16-55", and **Global Amount** at the top of Live to turn it up or down while it plays), with SWING here on Off.
- **CLIP section** (right): three buttons, each with one job.
  - **NEW** menu + **+ NEW CLIP**: a new MIDI clip of what the menu says, in the next empty clip slot of this track. It plays and is selected, so **> WAV** right after gives the same clip as audio. **Beat**: a four-bar starter beat (the first MAKE KIT makes one by itself). A loop of one kind: **Top** (closed hat, shaker, percussion, top hat), **Hats** (closed, top and open hat, shaker), **Perc** (percussion, conga or bongo, tom, rim), **Ride** (ride and shaker) or **Claps** (clap, snare, rim), with the groove of the genre (how often each 16th has a hit, which hits are loud and soft, and how late the in-between 16ths come; SWING works here too). Bar 4 changes a little.
  - **HAT CHOKE**: sets Live's own **Choke** of the closed and open hat in the Drum Rack of every kit (with MIX READY). **ON** (normal): the closed hat stops the open hat (as a real hi-hat), also when they play at the same moment, so you hear the open hat now and then. **OFF**: they play together and the open hat rings out. You can also set Choke by hand: open the Drum Rack's pad list (Show/Hide Chain List) and click **I-O**. **> WAV** always follows the Choke that is set there.
  - **CLICKED CLIP**: the line shows the clip you clicked on KISTJE's own track. **SPLIT BEAT** takes a beat clip (one with the kick in it) apart: one new MIDI clip for each part it has (top, hats, perc, ride, claps), with the same notes ("KISTJE techno beat 3 - top"). **> WAV** turns the clicked clip into audio as it is (a beat, a part, a loop or your own clip), the way the pads play now (muted pads are left out). With no usable clip clicked, both are grey.
  - Examples. A new top loop as audio: NEW on Top, **+ NEW CLIP**, **> WAV**. The claps of your beat as audio: click the beat, **SPLIT BEAT**, click the "- claps" clip, **> WAV**.
  - For the audio file KISTJE mixes the pads itself, the way they play with MIX READY (level, low cut, tail and fade, the kick tuned to the key, the open hat stopped by the closed hat when the hats choke in the Drum Rack), with the loud and soft hits of the notes (muted notes and muted pads are left out), and the tails of the last hits running on at the start so the loop has no gap. The file (named after the clip and the tempo) goes to **User Library > Samples** and onto an audio track per genre (**KISTJE house loops**, **KISTJE techno loops** ...; **KISTJE loops** with no genre), made next to this track the first time, warped and looping. The KIT SOUND devices after the Drum Rack are not in the file: for that, right-click the clip and use Live's **Bounce to New Track**.
![Before the first kit](images/kistje-start.png)

## How KISTJE finds samples

Pick any folder with **ADD FOLDER** (a sample pack, your own sample folder or a Live Place). KISTJE looks through it and all folders inside it (up to 6 levels deep, the first 4,000 sounds). Hidden files (starting with ".") are skipped.

For every sound it reads the words in the name, in this order:

1. **The file name** counts most.
2. **The folder the file is in** counts half as much.
3. **The two folders above that** count a little.

Words count, not exact names: capitals and separators ( _ - . space) don't matter, and a longer word may have more after it ("Kicks", "Snare2", "Hihats"). Short ones (BD, SD, HH, OH, CP, CH) must be a whole word, so "bdub" is not a kick.

A typical pack works as it is:

```
My Pack/
  One Shots/
    Kicks/          -> KICK
    Snares/         -> SNARE
    Claps/          -> CLAP
    Hats/           -> CL HAT and TOP HAT ("Open" in the name -> OP HAT)
    Cymbals/        -> CYMBAL
    Percussion/     -> PERC, PERC 2 (conga, bongo ...), SHAKER, TOM by file name
  Loops/            -> only when nothing else fits
  Synth One Shots/  -> never (no drum words)
```

Your own folder works the same way: put sounds in folders named after the drum, or put the drum in the file name ("Kick Deep 01.wav"). Sounds with no drum word in the name or folder are not used with PICK BY NAME. Tip: pick the whole pack rather than one subfolder, so more pads find a sound.

## The pads

| Pad | Note | Takes samples called (or in a folder called) |
|---|---|---|
| KICK | C1 (36) | kick, kik, BD, bassdrum |
| RIM | C#1 (37) | rim, rimshot, stick |
| SNARE | D1 (38) | snare, snr, SD |
| CLAP | D#1 (39) | clap, CP, snap |
| CL HAT | F#1 (42) | hat, hihat, HH, CH, closed (not open) |
| PERC | G1 (43) | perc, percussion, cowbell, block, bell, metal; conga, tom, shaker and the like only when nothing else fits |
| OP HAT | A#1 (46) | open, OH, OHH |
| CYMBAL | C#2 (49) | crash, ride, cymbal, splash, china |
| SHAKER | E1 (40) | shaker, tambourine, maraca, cabasa, egg |
| PERC 2 | F1 (41) | conga, bongo, clave, timbale, tabla, djembe, cajon, wood block, agogo |
| TOP HAT | G#1 (44) | the same as CL HAT (a second closed hat, played as an extra layer) |
| TOM | A1 (45) | tom, floor tom |

The notes are the usual drum notes, so NACHTBUS MIDI (kick C1, closed hat F#1, open hat A#1) and most drum clips play the kit right away.

Normally a pad only takes samples whose file name or folder says what it is. Loops, fills, rolls, reverses and effects (also files in a folder called Loops or FX), kick layers (kick top, click) and an "open" bongo are only used when nothing else fits; a ride goes before a crash on CYMBAL; chords and vocals never go on a pad. The file name counts most: a file called "Kick ..." wins over any file that is only in a folder called "Kicks". When nothing in the folder fits a pad, that pad is left as it is and the message line says so. **PICK** shows how the pads choose: **BY NAME** (normal) as described here, or **MIX**: any sample can land on any pad, for surprises.

## Good to know

- KISTJE only fills the twelve pads above. Other pads of the Drum Rack are not touched.
- A pad where you put your own instrument (not a Simpler) is left alone.
- Each pad is a normal Simpler in one-shot mode. Tune, filter or shape it in Live as usual.
- The folder, the pads, the locks and the three kits are saved with the Set. Live saves the samples with the Set too (use Collect All and Save to keep them together with the Set).
- KISTJE does nothing in the background: it only talks to Live when you press something. A light clock tells it where the beat is, and only runs while a change waits for the next beat (BEAT).
- The listening (to pick samples by sound or genre, and for MIX READY), looking through a folder and mixing a WAV are done by a small helper, `kj_helper.js`, that runs in its own process next to Live (Node for Max, part of Max for Live). It listens to several samples at once, so Live stays smooth. It reads wav and aiff files; other files (mp3, flac, ogg, m4a) KISTJE listens to itself, as it does everything when the helper does not run.
- Every sample KISTJE listened to is remembered in `kistje_measured.txt` next to the device, so it is listened to only once, also after Live restarts. You may delete that file at any time.
- Each change is also one step in Live's own undo (Ctrl/Cmd+Z), but BACK does a whole MAKE KIT in one click.

## Files

```
device/   KISTJE.amxd, kj_core.js (the logic), kj_view.js (the pads display), kj_helper.js (the helper: listening, folders, WAV)
source/   build_kistje.py (builds the .amxd from code), KISTJE.maxpat
tools/    render_screenshots.js + render.html (the images, and a test against a pretend Live Set: node render_screenshots.js --test),
          test_helper.js (a test of the helper with real wav / aiff files: node test_helper.js)
images/   kistje.png, kistje-start.png
```

## Versions

- **v1.25.4**: the version under KISTJE now reads "- GitHub" in blue, so you can see it is a link.
- **v1.25.3**: click the version number under KISTJE to open this page.
- **v1.25.2**: clearer info texts for every control (hover over it and read Live's Info View), also for the pads. SWING explains that it changes new clips only and how to use Live's Groove on a playing clip. > WAV leaves out muted pads, as Live does.
- **v1.25.1**: the pads are in a clearer order. Bottom: KICK, SNARE, CLAP, RIM, TOM, PERC. Top: CL HAT, OP HAT, TOP HAT, SHAKER, CYMBAL, PERC 2. Only the view changed; every pad keeps its note.
- **v1.25.0**: OPEN HAT is now called HAT CHOKE, ON | OFF, on one row with its name (like SWING), so CLICKED CLIP and its buttons have more room.
- **v1.24.1**: OPEN HAT sets the Choke in the Drum Rack of every kit (A, B and C), not only the one that plays.
- **v1.24.0**: OPEN HAT is CUT | BOTH and only sets Live's own Choke of the hats in the Drum Rack. RING is gone. > WAV follows the Choke that is set in the Drum Rack, also when you change it by hand.
- **v1.23.1**: OPEN HAT RING plays the open hat again (it was silent). The debug log notes what OPEN HAT set on the hats.
- **v1.23.0**: OPEN HAT works on every clip, right away as it plays and in > WAV. RING no longer changes the notes of new clips: the open hat now rings on over a closed hat at the same moment, until the next closed hat.
- **v1.22.1**: > WAV never writes over an older file (a second export gets " 2" in its name): Live keeps the sound of a file it has read, so an export over an old file could still play the old sound. NOW | BEAT and OPEN HAT are now Live tabs like the others (readable text, kept with the Set by Live); OPEN HAT has a row of its own.
- **v1.22.0**: OPEN HAT has a third choice, BOTH: closed and open hat no longer stop each other, so they play together (in Live and in the WAV).
- **v1.21.1**: the chosen tab of NOW | BEAT and OPEN HAT has dark text on orange, so it is easy to read.
- **v1.21.0**: OPEN HAT CUT | RING in the CLIP section. CUT (normal) keeps the closed hat on the open hat, so the open hat is heard now and then; RING leaves it out there, so the open hat rings every time.
- **v1.20.4**: the WAV now cuts the open hat off where a closed hat plays at the same moment, as Live does (before, the WAV let it ring).
- **v1.20.3**: cleaner code: KISTJE no longer converts Sets or racks made by old versions (a plain Drum Rack from before KISTJE KITS, loose KIT SOUND devices, the very first save format). Put KISTJE on an empty MIDI track. The button parameters are named after their buttons.
- **v1.20.2**: a kit switch that has to load samples loads them one pad at a time while the old kit plays on (Live froze before). A kit whose chain you deleted starts again as a copy (instant). Kits are found by their chain name (Kit A / B / C), so deleting or moving a chain does not mix them up.
- **v1.20.1**: a new kit (B or C) is a copy until you change it: switching to it is instant and loads nothing, and MAKE KIT on it loads each pad only once (before, the copy was loaded first and then loaded again).
- **v1.20.0**: exporting made simple. FROM is gone; each button has one job. **+ NEW CLIP** makes a new beat or loop (from the NEW menu) and selects it. **SPLIT BEAT** turns the beat you clicked into one clip per part. **> WAV** makes audio of the clip you clicked, as it is.
- **v1.19.3**: fixed: + MIDI stayed grey and did nothing. + MIDI and + WAV are grey when they have nothing to work with (FROM BEAT and no usable clip clicked; + MIDI also with FROM BEAT and Beat).
- **v1.19.2**: + WAV with FROM NEW makes only the audio file, no MIDI clip. The debug log notes every + MIDI and + WAV.
- **v1.19.1**: NOW | BEAT and FROM show the chosen one in orange. The line under FROM says when the clip you clicked is on another track (FROM BEAT works with clips on KISTJE's own track) or is an audio clip.
- **v1.19.0**: one rule for the CLIP section: FROM (now on top) says where it comes from, CLIP which part. FROM BEAT with Beat: + WAV makes audio of the whole clip you clicked and + MIDI is grey (that beat is already there); FROM NEW with Beat makes a new beat.
- **v1.18.2**: the line under FROM now follows the clip you click.
- **v1.18.1**: NOW | BEAT and FROM show their choice as soon as the Set opens. Shorter texts in the device and this README.
- **v1.18.0**: the clip tools have a section of their own at the right, in the order you use them: CLIP, **FROM BEAT | NEW** (out of the beat you clicked, or always new; a line shows which clip it works from), SWING, and bigger + MIDI and + WAV buttons. AMOUNT is now called KIT SOUND AMOUNT. KISTJE is a little wider.
- **v1.17.0**: the CLIP menu is for both buttons, now called **+ MIDI** and **+ WAV**. With a beat selected and a loop kind in the menu, + WAV makes the audio of only those pads straight away (no MIDI clip needed), and after + MIDI or + WAV the beat stays selected, so you can take one kind after the other out of the same beat.
- **v1.16.1**: the NOW | BEAT switch is now a plain Max tab, so the Max console no longer shows "live.tab: Something bad happend".
- **v1.16.0**: MUTE on every pad, next to RND and LOCK (Live's own mute on the pad's chain, per kit). MAKE KIT and RND load the pads one at a time, so Live stays free while they come in; each pad plays its new sample as soon as it is in, and the status shows how far it is. MAKE KIT and BACK wait until all are in, a kit switch comes right after.
- **v1.15.0**: NOW | BEAT is for every change now (MAKE KIT, RND and a kit switch); NOW, the default, does it right away, also while Live plays. kistje_debug.txt also notes how long a change waited for the beat and how long the helper took.
- **v1.14.5**: kistje_debug.txt also notes how long MAKE KIT and RND take, step by step (listening, loading the samples, MIX READY).
- **v1.14.4**: fixed: a kit could get the samples of another kit when you switched twice before the beat came (or the Set was saved in between). The next switch then loaded all its pads again, which took seconds. The switch now happens completely at once, NOW or on the BEAT, and a switch that is overtaken by the next one does nothing.
- **v1.14.3**: NOW | BEAT next to KIT: a kit switch happens right away (NOW, the default) or on the next beat while Live plays (BEAT). The choice is kept with the Set.
- **v1.14.2**: a kit switch reads the pads' places in the rack once, and what a kit was last made MIX READY with is saved with the Set, so after opening a Set the first switch is quick too. A short log of what each switch did is kept in kistje_debug.txt next to the device.
- **v1.14.1**: a long folder name is shortened to two lines, so it no longer runs over the number of samples.
- **v1.14.0**: a helper does the heavy work in its own process next to Live: listening to samples (several at once, on more than one processor core), looking through a sample folder and mixing the WAV. Live and the device stay smooth while it works, and a new folder is listened to much faster. It gives exactly the same numbers as before. When the helper cannot read a file, or does not run, KISTJE does it itself; it also no longer waits between samples when it does.
- **v1.13.0**: kits A, B and C are ready to play at the same time: each has its own Drum Rack inside one Instrument Rack, KISTJE KITS, and switching only turns the kit's chain on and the others off. No samples are loaded when you switch, so it is instant. MIX READY is only set again on a kit when the genre, the sound mode, the tempo or the key changed since. BACK works per kit.
- **v1.12.3**: MAKE KIT is greyed out while KISTJE listens to samples, so a second press does not start it all over again.
- **v1.12.2**: KISTJE remembers the folder you picked last (in `kistje_last.txt` next to the device). A new KISTJE, or a Set saved with an older version, starts with that folder instead of asking again, and takes the pads from the Drum Rack that is already there.
- **v1.12.1**: lighter on Live when switching kits A / B / C (and with RND, MAKE KIT and KIT SOUND): knobs that already have the right value are left alone (every change is an undo step and a redraw in Live), choices in menus are looked up once, and the KIT SOUND is only set again when the kit's loudness changed. A switch now changes about 60 % fewer knobs. Fixed: two devices with a knob of the same name (Glue and Compressor Threshold) could share a worked-out value.
- **v1.12.0**: the KIT SOUND devices sit together in one Audio Effect Rack, "KISTJE KIT SOUND", right after the Drum Rack. Kits from older versions get the rack the first time KIT SOUND is used.
- **v1.11.1**: switching KIT SOUND is quick: its five devices stay on the kit and are only switched on or off.
- **v1.11.0**: new KIT SOUNDs: Punchy is Compressor and a Saturator clipper, Dusty is a soft half-wet Drum Buss with a warm Saturator, Clean is the Glue (2:1 for classic house, 30 ms attack for afro house). Every KIT SOUND keeps the volume.
- **v1.10.0**: making clips is in one place. The CLIP menu (Beat / Top / Hats / Perc / Ride / Claps) and one + CLIP button replace + BEAT and LOOP. With a beat clip selected, + CLIP takes the pads of the chosen kind out of that beat (for example only the top: closed hat, shaker, percussion, top hat), so a beat you like can become a top loop and then a WAV.
- **v1.9.2**: KIT SOUND keeps the volume. The glue's threshold was a fixed number and pressed KISTJE's louder kit down by 6 to 8 dB; now it follows how loud the kit comes in and Makeup gives back what it takes (Clean, Punchy, Dusty and Wide play about as loud as Off). Drum Buss's own compressor stays off, Punchy has a little less boom.
- **v1.9.1**: WAV puts each genre's loops on its own audio track ("KISTJE house loops", "KISTJE techno loops" ...).
- **v1.9.0**: loops. LOOP (Top / Hats / Perc / Ride / Claps), + CLIP makes a four-bar loop of that kind with the groove of the genre, WAV mixes the selected clip into an audio file in User Library > Samples and puts it on an audio track "KISTJE loops".
- **v1.8.2**: the pads display draws faster: text sizes and shortened sample names are worked out once instead of on every redraw (Live redraws a device while you scroll the device chain).
- **v1.8.1**: lighter on Live: KISTJE finds each knob of a kind of device once and remembers it (a MAKE KIT asks Live about ten times less), the beat clock only runs while a change waits for the beat, and measured samples are remembered after Live restarts. Fixed with the knob names of a real Live: tails are now cut with the sample's own start and end markers (Simpler has no Start / End knob), the glue's makeup goes on Glue's Output, and Drum Buss's compressor really switches on. `kistje_knobs.txt` is no longer written.
- **v1.8.0**: MIX READY balances the pads differently (everything but the kick much softer than before: snare 12 dB, closed hat 17 dB below the kick). Swing is softer. Each genre has the kick it likes (pitch and length) and knows how bright each pad usually is.
- **v1.7.0**: fuller kits and beats. Twelve pads: SHAKER, PERC 2, TOP HAT and TOM join the eight (the device is wider; saved kits still load). Starter beats are four bars: extra layers per genre, a touch on hats and percussion (melodic techno hats loud on the offbeat and soft between, tech house percussion loud on the 8ths), a cymbal on the first beat, a changing fourth bar with a fill, classic house percussion a little late. PERC prefers the genre's kinds of percussion. A sample is never on two pads at once.
- **v1.6.1**: with no genre, SWING on Auto now swings about 1 in 5 beats, deep house almost never swings, and every techno groove has the clap on 2 and 4.
- **v1.6.0**: low cut and sound length are set per genre and per pad (hats from 600 Hz to 3.6 kHz, the kick keeps 30 Hz). The KIT SOUND glue takes the genre's attack, release and threshold. New SWING menu: Auto (as often as the genre swings; most are straight), Off, On. Starter beats: flat velocity for the 4/4 genres, clap on 2 and 4 in techno and melodic techno, new afro house and breaks grooves, tighter tempo tips. Loops, fills, effects, kick layers and open bongos no longer land on the pads when a real hit is there; a ride goes before a crash.

- **v1.5.0**: eight more genres (Tech house, Melodic techno, Melodic house, Deep house, Afro house, Trance, Indie dance, Breaks). Low cuts are much higher on hats (2.5 kHz) and percussion, and the kick loses its rumble under 30 Hz.
- **v1.4.2**: MIX READY fixed: it now uses Simpler's real knob names (F On for the low cut, End and Fade Out for the tail, Gain for the level) and Drum Buss's (Drive Type, Boom Amt, Boom Freq). KISTJE writes the knobs it found to `kistje_knobs.txt` next to the device, once per kind of device.
- **v1.4.1**: starter beats rebuilt from the grooves that are common in each genre: two bars, two or three grooves per genre, a tempo tip.
- **v1.4.0**: sounds finished, not raw. GENRE (picks samples by listening, sets tails, low cut and the starter beat with swing and ghost notes), KIT SOUND (Clean / Punchy / Dusty / Wide with Live's Glue Compressor, Drum Buss, Saturator, Utility) and AMOUNT. MIX READY now balances the pads like a drum mix (kick and snare loudest), cuts the low end of everything but the kick and cuts long tails to the tempo. A "ride bell" now goes on CYMBAL, not PERC.
- **v1.3.0**: the list also shows your Places from Live's browser (your own sample folders, wherever they are) and every installed pack, read from Live's own settings. No need to ADD them one by one.
- **v1.2.0**: faster workflow. Changes land on the next beat while Live plays. RND GIVES ANY / SIMILAR / OTHER (KISTJE listens to the samples). MIX READY: equal loudness, kick tuned to the key, hat choke. A starter beat with the first kit, and + BEAT for more. Hearts (favourites, for every Set) and SAMPLES FROM HEARTS. Kits A / B / C.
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
