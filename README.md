# v0.13 — Climax & Triumph

Final battle: three seeded syncopation patterns, minor-key confrontation, chromatic escalation, a rhythmic rally with a break before a major-key victory, structural impacts and increasing orchestral density. End credits: an eight-bar film theme shared with the opening titles' A section, reprised in major, faster and fuller even in dark or ambient films. Four seeded thematic shapes, three rhythmic variants, a contrasting middle, main-theme return and IV–V–I ending. The shared theme is a modal transformation for minor-key openings. The title theme and credits use bar-aligned harmony deliberately; movement changes the remaining opening sections and battle. Love, suspense, car chase, alien and hero cue composition remain unchanged. Existing 33 parameters, 32 channels, orchestra, transition and studio architecture preserved. Export `B-Movie Machine v0.13.maxpat` and replace `patch.export.json`. Native RNBO compilation and real listening are not yet verified.

# v0.12 — Suspense & Thematic Coherence

Suspense has four deterministic cue families (drone, pedal ostinato, chromatic pulse, heartbeat) and an independent sustained tonic pedal, with gradually changing suspended/minor/diminished upper structures, repeatable bass cells, carefully placed stingers and a five-part unresolved arc. This includes padless or drumless films. The extra orchestra rests more often in suspense. The browser applies focused, faster attack treatment to suspense bass and ostinato. For titles, chase, battle, credits and hero cues, tonality above 55% enables a seeded option for simpler functional progressions and more coherent, chord-aware four-bar melodic phrases; above 86% it selects this option for all such cues. Lower tonality retains the original experimental grammar. Love and alien encounter compositions are unchanged. Existing 33 parameters and 32 output channels remain compatible, including the full orchestra and cinematic transitions. Export `B-Movie Machine v0.12.maxpat` and replace `patch.export.json`. v0.11 remains playable until the export is installed. Native compilation and real listening still need verification.

# v0.11 — Procedural Orchestra

Up to 17 musical roles: the five original roles, counterline and sound effects, plus ten new independently scheduled parts. Seeded film capacity is 0–10 extra roles, and their entry depends on orchestration, form, scene, complexity, theme and rhythm. Melodic harmony follows the theme; the second arpeggiator uses its own tick pattern; high/low strings move among chord tones; additional keys, rhythmic synth, brass, mallets and auxiliary percussion use distinct onset patterns. Counterline has a separate sound bank and can answer between phrases. The browser has separate level/mute/solo controls for all new parts and counterline. The 33 parameters from v0.10 remain unchanged; outputs increase to 32, preserving the first 26 channels' layout. Channels 27–31 pack two 12-bit note/envelope/trigger tokens per sample (exact in float32); channel 32 carries the active orchestral role mask. The original renderer in Max previews additional pitched parts using sine oscillators; the vintage browser renderer plays assigned samples. Export `B-Movie Machine v0.11.maxpat` and replace `patch.export.json`; the current v0.10 export remains supported until then. Native RNBO compilation and real browser audition remain to be tested.

# v0.10 — Cinematic Continuity

Open `B-Movie Machine v0.10.maxpat` and export RNBO for web. Expected 33 parameters (new `transition`, 0–30 seconds) and 26 outputs (24 legacy studio channels plus actual cue and transition progress). Cut keeps immediate cue changes; nonzero duration gradually changes tempo and rhythmic layers, adds a suspended harmonic waypoint when a bar boundary permits, and enters the new cue at a bar boundary or bounded timeout. The existing cue composition is unchanged outside transitions. The browser loads the next cue's banks before requesting the change, and the new worklet uses RNBO's actual scene signal to select prepared banks, sustain outgoing sample tails and preserve effects. Each film uses a deterministic bounded collection, shared drum kit and at least one signature melodic bank in every cue. Per-role low-pass cutoff, attack, stereo positioning and ambience send vary by scene; opening and credits share the core instrumentation. Version 0.9 remains playable until a new export is installed. Native RNBO compilation and browser listening are not yet verified.

# v0.9 — Love & First Contact

Targeted composition update to scenes 2 and 3; the 24-channel Vintage Studio bridge and 32 parameters stay compatible. Love has seeded major/minor ballad vocabularies, a lyrical eight-bar theme, varied accompaniment, cadences and long note holds. Alien encounter has a recurring three-tone signal, suspended contact harmonies, an agitated chromatic middle, open discovery and a departing coda. No changes to the other six scene rules or the Vintage Studios 8.1 sound banks. Export B-Movie Machine v0.9.maxpat in RNBO and replace patch.export.json; previous v0.8 remains deployed until the export is supplied. Native compilation and listening need verification.

# v0.8 — Vintage Studios
See [STUDIO-CREDITS.md](STUDIO-CREDITS.md) for source licenses and test/export steps. The v0.7.1 composition and stereo rendering are unchanged; v0.8 adds 22 side channels consumed by a separate vintage sample renderer. v0.7.1 stays deployed until a new export is provided.

# v0.7 — Themes & Form
Download and open B-Movie Machine v0.7.maxpat. Export Web Export after testing. The currently deployed v0.6 engine stays intact until then.

- Independent scene harmony family, tonal region and harmonic pace derived from the film seed; B/C sections can change family and tonal center; family-specific cadences and tonic coda. No new instrument required.
- Four seeded cue forms (32, 36 or 40 bars): intro, main theme, contrasting sections, possible reprises, coda, then repeat. Some reprises are shortened. Alien encounter and suspense keep free-time gestures while their harmonic form develops.
- Repeated four-bar themes with rhythmic cells, chord-tone anchors, varied articulation and note holds. Leadless films transfer melody to their existing ostinato instrument. Accompaniment ducks during foreground lead phrases. End credits reuse opening melodic material, adapted to harmony and meter.
- The site displays a planned cue form and base scene harmony/pace; not a live section readout. Development controls contrast, Theme controls melodic prominence, Melodic character controls connectedness. Existing 32 parameters and v0.6 drum kits retained.
- Approximate DSP simulation verified 72 seed/scene combinations and nine full form cycles before final cadence refinements. Native RNBO compilation and audio quality need testing. Prior compiled engine remains available at commit c7a5afb885724aba6b8088ae0d095e20cbe26a23.

# v0.6 — Score languages & harmonic rhythm
Open B-Movie Machine v0.6.maxpat and export after testing. Eight independent score styles, eight harmonic families, five seed-derived harmonic pace classes, and a sixteenth-note harmonic clock. Movement ranges from 128 ticks to 2 ticks per chord at extremes. Danger changes event density, articulation, accents and fills as well as modest tempo variation. Tension changes dissonance and textures, Darkness has a wider filter range, Complexity adds counterpoint and rhythmic events, and Cheesiness favors triadic hooks. Four arrangement sections and additional synthesized models including a feedback plucked-string approximation. Website indicates seed-derived style, harmonic grammar and pace; actual chords and timing vary with controls and scene. All 32 parameters preserved; v0.5 remains deployed until new export. Simulated 88 seed/scene combinations with approximate DSP; native RNBO compilation and listening still required.

# B-Movie Machine — v0.5: Ensemble & Groove

Download the project ZIP and open **B-Movie Machine v0.5.maxpat**. Test in Max, then export `patch.export.json`. The existing v0.4 compiled engine stays playable until that new export is installed.

- 8 seed-derived ensemble masks, including missing sustained chord bed, lead, drums, bass or ostinato. A missing role is silent across all scenes. Some existing chord players are short articulated instruments rather than continuous pads.
- 12 synthesized instrument models with different spectra and envelopes: analog, FM electric piano, pulse, organ, plucked, metallic bell, bowed, brass, mallet, guitar-style, string machine and flute-style. These are approximations, not samples or complete acoustic models.
- 4 original synthesized drum kits inspired by electronic drum machines: 808-style long low body, 909-style punch, digital gated, deep electronic. Dedicated kick transient/body, snare noise/body, clap coloration and metallic open/closed hats.
- Film/scene-specific recurring chord cycles and themes, with end credits able to recall the opening material.
- Car chase: denser accented sixteenth-note ostinatos, four recurring kick patterns, backbeat, alternating hat accents, swing and periodic fills. Drumless ensembles remain drumless; available pitched instruments carry motion.
- Existing 32 controls retained. Website identifies the v0.5 export from its filename and displays the generated base ensemble and kit.
- Test seeds: 1 no lead, 2 no chord bed, 3 full, 4 chamber/no drums/no ostinato, 5 no drums, 7 no bass/no drums, 8 rhythm section/no lead/no bed, 11 no ostinato.
- Verification: 40 arithmetic simulation runs across eight masks and five scenes, using approximate DSP stand-ins, confirmed absent roles produce zero direct signal and all tested combinations produce finite nonzero output. Native compilation, CPU use and audible quality remain unverified. Previous v0.4 compiled export commit: 3158a6aca638569f7a9d59ad5c8e2f24e55c8865.

## Previous version documentation

# B-Movie Machine — Procedural Cinema (v0.4)
The v0.4 Max patch is a new engine. The previous working compiled web engine remains deployed until a v0.4 export is provided.

## Download and test
Download the repository ZIP at https://github.com/kampsjp31/b-movie-machine.github.io/archive/refs/heads/main.zip and open B-Movie Machine v0.4.maxpat. Enable audio, send play 1, and select scenes. Change the seed for a new film. Export Web Export as patch.export.json, replacing the current web export only after testing. All 32 parameters are in parameters.json.

## Engine
- 9,999 film seeds with deterministic base genres, key, pitch grammar, meter, timbral genes, envelope and modulation traits. The website displays the base genome; controls and scene rules can override it.
- Eight separate cue grammars: long title themes; interlocking chase rhythms; free-time alien textures; elastic love-scene phrases; battle antiphony and mixed meter; credit recapitulation; suspense pedals and irregular gestures; compound-meter fanfare.
- Seed-derived themes with recurring and transformed material, bounded motif memory, harmonic-duration variation, voice leading, optional fractional pitch, and film-specific rhythmic tendencies.
- Six bounded synthesis algorithms (harmonic additive, FM, pulse-width, ring modulation, rounded additive, metallic hybrid) with seed-dependent selection and timbral parameters. Stereo effects and six mixer groups are retained.
- Nine new musical DNA controls: tonality, harmonic movement, rhythmic organization, melodic character, repetition, orchestration, synthetic character, experimentalism, and production aesthetic. Changes take effect at subsequent note/chord events or immediately for timbre. Scene changes reset the local cue immediately.
- Website retains automatic movie mode and recording. New controls remain disabled with the old export. The existing v0.3.1 source and compiled export commit 26868172c2c75f4a14c2bf717148b657a6065baa are recoverable.

## Verification and limits
Source, patch connection and JavaScript syntax checked. Arithmetic simulation across 24 seed/scene combinations with simplified DSP stand-ins showed distinct event behaviors and finite output. Native RNBO compilation, performance, real browser audio, and musical quality need auditioning. This is a bounded procedural engine, not runtime creation of arbitrary Max objects; it has short motif memory and no complete long-term event archive. Genre and year are musical tendencies, not exact hardware emulations. The current seed range is finite; film titles are illustrative and may repeat.
