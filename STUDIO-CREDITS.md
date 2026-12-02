# Vintage Studios v0.8: sample sources and credits

The score is still composed in RNBO v0.7.1; v0.8 adds a discrete 24-channel export and a separate sample player. The two original audio channels are unchanged. In the browser the new player receives 22 control channels. Never send those control channels directly to the audio output.

## Sources

- **DX7 E. Piano 1:** Roberto / FreePats, recorded from Hexter. CC0 1.0. https://github.com/freepats/fm-piano1 ; https://freepats.zenvoid.org/ElectricPiano/synthesized-piano.html
- **DX7 Bass 1:** FreePats Synth Bass 2, CC0 1.0. https://github.com/freepats/synth-bass-2
- **DX7 Brass 7:** Strix SoundFont Team / FreePats, rendered from Dexed. CC0 1.0. https://github.com/freepats/synth-brass-2 ; https://freepats.zenvoid.org/Synthesizer/synth-brass.html
- **FluidR3 GM** by Frank Wen, rendered MP3 soundfonts prepared by gleitz/midi-js-soundfonts; listed as CC BY 3.0 by the soundfont project. https://gleitz.github.io/midi-js-soundfonts/ ; https://creativecommons.org/licenses/by/3.0/ . Used for analog-style synths, keyboards, bass, guitar, strings, winds, mallets, digital-style samples. These are generic sampled sounds, not exact OB-X, Juno, Fairlight or D-50 emulators. Playback may transpose, normalize, envelope and crossfade loop samples.
- **TR-808 recordings:** Michael Fischer / Technopolis, 1994, repository marks CC0 1.0. https://github.com/tidalcycles/sounds-tr808-fischer
- **CR-78, LinnDrum LM-2, TR-505:** sourced via Oramics Sampled, individual manifests identify public domain. https://oramics.github.io/sampled/DM/CR-78/ ; https://oramics.github.io/sampled/DM/LM-2/ ; https://oramics.github.io/sampled/DM/TR-505/ . Original source links and attribution are listed on each manifest. Samples are fetched from upstream, not copied into this repository.
- **909-style kit:** Octal Music house-core, original synthesis renders inspired by 808/909, CC0 1.0. https://github.com/octalmusic/octal-samples . Not a recording of an original 909. The Oramics Detroit 909 manifest has no explicit individual license, so it is not used.

CC0: https://creativecommons.org/publicdomain/zero/1.0/ .
The vintage engine loads only the current film's assigned banks; absent roles are omitted. It normalizes peak level, maps nearest sample to requested pitch, applies the composer's envelope, crossfades sustain loops, and adds year-dependent production color. Source assets are fetched from third-party servers on demand; if unavailable or decoding fails, the original RNBO stereo engine remains the fallback. Native VST binaries and real-time OB-Xd/Dexed plugins are not bundled.

## Test/export
Open B-Movie Machine v0.8.maxpat, test its original stereo output in Max, export the RNBO web patch. The new export should report 32 parameters, 24 output channels and filename B-Movie Machine v0.8.maxpat. The website can still use v0.7.1 until the new export is installed. A/B using the sound-engine dropdown. Change year or seed to select different banks. Test 1978 versus 1984 versus 1989. The bridge, browser JS and worklet have been syntax checked and tested using mocked PCM buffers; native compilation, real network sample loading and browser audition are not yet verified.

## Vintage Studios 8.1
Added 47 additional FluidR3 GM sample banks (74 defined in total) and 14 studio profiles. The same source and license attribution applies to the additional banks. Random film selects a contrasting profile among 48 candidate seeds at the selected year. Instrument selection remains reproducible by seed and year. If a bank fails to decode, the renderer attempts a role-compatible replacement, and reports backup sounds in the studio status. Original RNBO audio remains the last resort. The compiled 0.8 score engine is unchanged.
