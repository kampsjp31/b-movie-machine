# B-Movie Machine — cinematic edition (v0.3 source)
Original procedural cinema music, composed and synthesized by RNBO. The web UI uses a neon VHS aesthetic, with live waveform, director cues, score controls, mixer, optional automatic movie mode and browser audio recording.

## Compile the new engine
1. Download [B-Movie Machine v0.3.maxpat](https://github.com/kampsjp31/b-movie-machine.github.io/blob/main/B-Movie%20Machine%20v0.3.maxpat) using GitHub's Raw/Download button.
2. Open in Max with RNBO. Turn on audio and click play 1. Test multiple scenes and the new attributes.
3. Export RNBO Web Export as patch.export.json, then replace the repository root's current export. The browser recognizes the new parameters automatically.
4. Hard refresh the website after deployment.

## Compatibility
The currently deployed compiled engine is v0.2 until the v0.3 Max export replaces it. The website automatically enables only parameters provided by the export. The original B-Movie Machine.maxpat and engine.rnboscript remain unchanged as v0.2 sources. The previous compiled export is available in commit 93349e9a4c665e2ecee04865c323c4bcdc381a89.

## New RNBO source
- 32-bar dramatic arcs with sparse opening, development, build, climax, release and return; phrase and chapter decisions vary the material, and scene changes restart the cue arc while retaining the seed.
- Eight-note seed-derived thematic material with retrograde, inversion, secondary theme, transposition, changes in articulation and rhythmic placement.
- Scene-specific harmonic pools, changing chord duration, pedal bass, seventh/ninth/suspended/altered voicings, tonal-center shifts, optional asymmetric meters.
- Independently gated instrument entries, counterline, gradual dynamics, softened pitch and pad transitions, restrained drums.
- Sub bass, FM-colored ostinato and counterline, four-tone stereo pads, synthesized brass swell, noise texture, deep impacts, chorus, cross-feedback echoes, four-tap hall-like ambience and short gated snare reflection.
- All 23 RNBO parameters, including seven cinematic controls and six mixer groups, are documented in parameters.json. The browser provides mute and solo by writing mixer gains.
- Automatic movie mode issues scene cues from the browser according to a proportional timeline (8, 20 or 90 minutes). Recording uses MediaRecorder in supported browsers, output format varies by browser. Neither substitutes Web Audio synthesis for RNBO.

## Verification and limits
The new source has passed a JavaScript syntax translation and finite-output arithmetic simulation across all eight scenes with approximated phasor/delay operators, plus patch endpoint checks. The actual native RNBO compiler, real-time CPU load, final timbre, delay behavior and browser playback of the v0.3 export remain unverified. The sounds are synthesized approximations rather than literal vintage synth or orchestral emulations; the hall and gated effects are simplified. Automatic movie mode is a preset scene timeline, not an editable timeline or a complete narrative composer. Recording depends on browser support.
