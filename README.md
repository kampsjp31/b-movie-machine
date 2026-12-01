# B-Movie Machine — v0.1

A self-contained, original, procedural synth soundtrack engine for fictional movies. The score is composed and synthesized inside RNBO; the browser only controls it and shows the waveform. No samples, backend, or API key needed.

## First: test in Max

1. Open `B-Movie Machine.maxpat` in Max with RNBO installed and authorized.
2. Make sure the patch is locked (Cmd+E toggles editing). Double-click `rnbo~` if you need to inspect the engine or see its compilation status.
3. Turn on audio using the speaker icon, then click the `play 1` message. Keep your listening volume low initially. `play 0` stops the engine.
4. Click any scene message. Changes to the scene and theme seed apply at the next bar. Adjust the other attributes in real time.
5. Try changing `seed` to 123 or 1986. The same seed retains the same original motif across scenes; the drum timbre has a small random noise component.

## Then: export for GitHub Pages

1. Double-click `rnbo~` to open the RNBO patcher.
2. Open the Export sidebar and choose Web Export.
3. Export into this folder, using the filename **patch.export.json**. Enable the WebAssembly/JavaScript export as offered by your version of RNBO. No sample dependencies are required.
4. Send the exported JSON to ChatGPT or commit it alongside `index.html` and `app.js` in the root of your GitHub repository. Enable GitHub Pages from the main branch/root in Settings > Pages.
5. Open the HTTPS GitHub Pages URL, then click Start soundtrack. For local preview, serve this folder using `python3 -m http.server 8000` and open `http://localhost:8000`; do not double-click the HTML file for audio playback.

The website loads the matching RNBO runtime version from Cycling '74's CDN using the version recorded in the export. It will report missing export files or missing parameters instead of substituting Web Audio synthesis.

## What's inside

- Eight scenes: opening credits, car chase, alien encounter, love scene, final battle, end credits, suspense, hero arrives.
- Seed-derived four-note leitmotif, harmonic progression, evolving rhythms, scene-dependent instrumentation and tempo.
- Analog-style bass, arpeggiator, lead, three-note stereo pads, drone, synthetic kick/snare/hat/toms and dramatic impact.
- Complexity introduces syncopation, 7/8 and 5/4 in selected scenes.
- Production year morphs timbre, harmonic content and modulation; it is not a literal emulation of specific historical hardware.
- Scene changes are quantized to the next bar. Play/stop fades output; restarting resets the score's transport.
- RNBO source is embedded in the patch. `engine.rnboscript` is a separate reference copy, not a live dependency. `parameters.json` documents the public parameters.

## Verification and limits

The Max patch JSON and every patch-cord endpoint were checked programmatically; the browser JavaScript passed Node's syntax checker. A JavaScript translation of the DSP arithmetic with simulated oscillator objects was tested across all eight scenes and stop fade. This is NOT a test of native RNBO compilation or audio playback. Max/RNBO is not available in the authoring environment, so compile and audition in Max before publishing. The web export is intentionally not included: it must come from the actual RNBO compiler. The first version does not include full gated reverb, tape delay, recording, saved scene timelines, or separate instrument mixer controls.

If compilation fails, copy the first red RNBO console error and send it back, along with your Max/RNBO version. The embedded codebox source can also be restored from `engine.rnboscript` if necessary.