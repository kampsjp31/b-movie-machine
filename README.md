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
