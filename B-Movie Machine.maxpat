{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 9,
      "minor": 0,
      "revision": 0,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      50,
      70,
      1050,
      690
    ],
    "default_fontname": "Arial",
    "default_fontsize": 12,
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "comment",
          "patching_rect": [
            25,
            15,
            850,
            42
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "B-MOVIE MACHINE",
          "fontsize": 29,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "patching_rect": [
            27,
            59,
            750,
            24
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "PROCEDURAL CINEMA SOUND SYSTEM  /  RNBO v0.1",
          "fontsize": 14
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "comment",
          "patching_rect": [
            27,
            90,
            975,
            24
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "1. Turn audio on below.  2. Click PLAY.  3. Select a scene.  Scene and seed changes take effect on the next bar."
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            490,
            165,
            24
          ],
          "numinlets": 1,
          "numoutlets": 3,
          "text": "rnbo~",
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 9,
              "minor": 0,
              "revision": 0,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "rnbo",
            "rect": [
              60,
              100,
              1150,
              780
            ],
            "default_fontname": "Arial",
            "default_fontsize": 12,
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    30,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param play 0 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 1,
                  "rnbo_uniqueid": "play",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "newobj",
                  "patching_rect": [
                    245,
                    30,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param scene 0 @min 0 @max 7",
                  "rnbo_classname": "param",
                  "rnbo_serial": 2,
                  "rnbo_uniqueid": "scene",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 7,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "newobj",
                  "patching_rect": [
                    465,
                    30,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param tension 0.65 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 3,
                  "rnbo_uniqueid": "tension",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "patching_rect": [
                    685,
                    30,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param danger 0.4 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 4,
                  "rnbo_uniqueid": "danger",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "newobj",
                  "patching_rect": [
                    905,
                    30,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param cheese 0.8 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 5,
                  "rnbo_uniqueid": "cheese",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    105,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param complexity 0.35 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 6,
                  "rnbo_uniqueid": "complexity",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "newobj",
                  "patching_rect": [
                    245,
                    105,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param darkness 0.55 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 7,
                  "rnbo_uniqueid": "darkness",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-8",
                  "maxclass": "newobj",
                  "patching_rect": [
                    465,
                    105,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param era 1984 @min 1978 @max 1990",
                  "rnbo_classname": "param",
                  "rnbo_serial": 8,
                  "rnbo_uniqueid": "era",
                  "rnbo_extra_attributes": {
                    "minimum": 1978,
                    "maximum": 1990,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "patching_rect": [
                    685,
                    105,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param seed 84 @min 1 @max 9999",
                  "rnbo_classname": "param",
                  "rnbo_serial": 9,
                  "rnbo_uniqueid": "seed",
                  "rnbo_extra_attributes": {
                    "minimum": 1,
                    "maximum": 9999,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-10",
                  "maxclass": "newobj",
                  "patching_rect": [
                    905,
                    105,
                    210,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param volume 0.65 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 10,
                  "rnbo_uniqueid": "volume",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 1,
                    "sendinit": 1,
                    "preset": 1,
                    "steps": 0
                  },
                  "outlettype": [
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-11",
                  "maxclass": "codebox~",
                  "patching_rect": [
                    25,
                    200,
                    1075,
                    470
                  ],
                  "numinlets": 10,
                  "numoutlets": 2,
                  "code": "// B-Movie Machine v0.2 | autonomous stereo score engine\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\n@state clock = 1;\n@state tick = -1;\n@state bar = -1;\n@state sceneNow = 0;\n@state seedNow = 84;\n@state meter = 16;\n@state beatTempo = 100;\n@state running = 0;\n@state fade = 0;\n@state bassHz = 55;\n@state arpHz = 220;\n@state leadHz = 440;\n@state pad1Hz = 110;\n@state pad2Hz = 130.81;\n@state pad3Hz = 164.81;\n@state root = 45;\n@state chordRoot = 45;\n@state third = 3;\n@state bassEnv = 0;\n@state arpEnv = 0;\n@state leadEnv = 0;\n@state kickEnv = 0;\n@state snareEnv = 0;\n@state hatEnv = 0;\n@state tomEnv = 0;\n@state hitEnv = 0;\n@state padEnv = 0;\n@state bassFilter = 0;\n@state arpFilter = 0;\n@state padFilter = 0;\n@state oldNoise = 0;\n@state noiseLow = 0;\n@state prevLead = 0;\n@state prevPad = 0;\n@state pBass = new phasor();\n@state pArp = new phasor();\n@state pLead = new phasor();\n@state pLead2 = new phasor();\n@state p1 = new phasor();\n@state p2 = new phasor();\n@state p3 = new phasor();\n@state p4 = new phasor();\n@state p5 = new phasor();\n@state p6 = new phasor();\n@state kickOsc = new phasor();\n@state snareOsc = new phasor();\n@state tomOsc = new phasor();\n@state hitOsc = new phasor();\n@state hitOsc2 = new phasor();\n@state lfo = new phasor();\n@state hiss = new noise();\n\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\nfunction bmm_frac(x) { return x-floor(x); }\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\nfunction bmm_wave(p, color) {\n    let s = sin(p*6.28318530718);\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\n    return a*0.66;\n}\nfunction bmm_motif(i, seed) {\n    let q = floor(bmm_hash(seed*7+i*13)*5);\n    let n = 0;\n    if (q == 1) n = 3;\n    if (q == 2) n = 5;\n    if (q == 3) n = 7;\n    if (q == 4) n = 10;\n    if (i == 0) n = 0;\n    if (i == 3) n = 7;\n    return n;\n}\n\nlet sr = samplerate();\nlet play = in1 > 0.5;\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\nlet tension = bmm_limit(in3,0,1);\nlet danger = bmm_limit(in4,0,1);\nlet cheese = bmm_limit(in5,0,1);\nlet complexity = bmm_limit(in6,0,1);\nlet darkness = bmm_limit(in7,0,1);\nlet era = bmm_limit((in8-1978)/12,0,1);\nlet seed = floor(bmm_limit(in9,1,9999));\nlet vol = bmm_limit(in10,0,1);\nlet d = 1/sr;\n\n// Reset transport on play, but do not reset the motif on scene changes.\nif (play && running == 0) {\n    clock = 1; tick = -1; bar = -1; meter = 16;\n    sceneNow = requested; seedNow = seed; running = 1;\n}\nif (!play) running = 0;\nif (play) {\n    clock = clock + beatTempo*4*d/60;\n    if (clock >= 1) {\n        clock = clock-1;\n        tick = tick+1;\n        if (tick >= meter || tick == 0) {\n            tick = 0; bar = bar+1;\n            sceneNow = requested;\n            if (seedNow != seed) { seedNow = seed; bar = 0; }\n            root = 40+floor(bmm_hash(seedNow*1.31)*12);\n            meter = 16;\n            if (complexity > 0.72 && (sceneNow == 2 || sceneNow == 4 || sceneNow == 6)) meter = 14;\n            if (complexity > 0.90 && sceneNow == 4) meter = 20;\n            let b = bar-floor(bar/4)*4;\n            let shift = 0;\n            if (b == 1) shift = 8;\n            if (b == 2) shift = 3;\n            if (b == 3) shift = 7;\n            if (sceneNow == 3) {\n                if (b == 1) shift = 5;\n                if (b == 2) shift = 8;\n                if (b == 3) shift = 7;\n            }\n            if (sceneNow == 2 && b == 2) shift = 1;\n            if (sceneNow == 6 && b == 1) shift = 6;\n            chordRoot = root+shift;\n            third = 3;\n            if (shift == 8 || shift == 3 || shift == 7 || sceneNow == 5) third = 4;\n            if (sceneNow == 2 && tension > 0.6) third = 1;\n            pad1Hz = bmm_hz(chordRoot+12);\n            pad2Hz = bmm_hz(chordRoot+12+third);\n            pad3Hz = bmm_hz(chordRoot+19);\n            if (sceneNow == 2 && tension > 0.75) pad3Hz = bmm_hz(chordRoot+18);\n            hitEnv = 0.45+danger*0.55;\n        }\n        let r = bmm_hash(seedNow*17+bar*31+tick*7);\n        let six = tick-floor(tick/4)*4;\n        let eighth = tick-floor(tick/2)*2;\n        let motifIndex = floor(tick/4);\n        if (sceneNow == 1 || sceneNow == 4) motifIndex = floor(tick/2);\n        motifIndex = motifIndex-floor(motifIndex/4)*4;\n        let m = bmm_motif(motifIndex,seedNow);\n        if (sceneNow == 2 && motifIndex == 2 && tension > 0.55) m = m+1;\n        if (sceneNow == 6 && motifIndex == 1) m = m+1;\n        let bassNote = chordRoot;\n        if (six == 2 && complexity > 0.4) bassNote = chordRoot+7;\n        if (six == 3 && complexity > 0.65) bassNote = chordRoot+12;\n        if (eighth == 0 || (complexity > 0.65 && r < complexity*0.55)) {\n            bassHz = bmm_hz(bassNote-12); bassEnv = 0.72+0.28*r;\n        }\n        let arpi = tick-floor(tick/4)*4;\n        let arpn = chordRoot+24;\n        if (arpi == 1) arpn = arpn+third;\n        if (arpi == 2) arpn = arpn+7;\n        if (arpi == 3) arpn = arpn+12;\n        if (eighth == 0 || r < complexity*0.8+tension*0.2) { arpHz = bmm_hz(arpn); arpEnv = 0.75+0.25*r; }\n        let leadTrig = six == 0;\n        if (sceneNow == 1 || sceneNow == 4) leadTrig = eighth == 0;\n        if (sceneNow == 2 || sceneNow == 6) leadTrig = tick == 0 || tick == 10;\n        if (sceneNow == 3) leadTrig = tick == 0 || tick == 8;\n        if (leadTrig) { leadHz = bmm_hz(root+24+m); leadEnv = 0.7+0.3*r; }\n        if (six == 0 || (danger > 0.5 && tick == 10) || (danger > 0.82 && r < 0.24)) kickEnv = 0.95;\n        if (tick == 4 || tick == 12 || (meter == 14 && tick == 11)) snareEnv = 0.9;\n        if (eighth == 0 || (danger+complexity > 1.15 && r < 0.65)) hatEnv = 0.42+0.4*r;\n        if (tick >= meter-3 && (bar-floor(bar/4)*4 == 3 || danger > 0.8)) tomEnv = 0.8;\n    }\n}\n\n// Scene-dependent orchestration and tempo. All scenes share the seed-derived theme.\nlet bpm = 100; let bm = 0.8; let am = 0.65; let lm = 0.75; let pm = 0.8; let dm = 0.6;\nif (sceneNow == 1) { bpm=132; bm=1; am=1; lm=0.65; pm=0.42; dm=1; }\nif (sceneNow == 2) { bpm=68; bm=0.52; am=0.45; lm=0.4; pm=1; dm=0.15; }\nif (sceneNow == 3) { bpm=74; bm=0.32; am=0.25; lm=1; pm=1; dm=0.12; }\nif (sceneNow == 4) { bpm=144; bm=1; am=0.85; lm=1; pm=0.7; dm=1; }\nif (sceneNow == 5) { bpm=112; bm=0.8; am=0.62; lm=1; pm=0.85; dm=0.7; }\nif (sceneNow == 6) { bpm=82; bm=0.75; am=0.8; lm=0.35; pm=0.9; dm=0.28; }\nif (sceneNow == 7) { bpm=116; bm=0.9; am=0.8; lm=0.85; pm=0.75; dm=0.85; }\nbeatTempo = bpm*(0.82+0.36*danger);\nlet wobble = sin(lfo.next(0.23+era*0.21)*6.28318530718);\nlet n = hiss.next();\nlet highNoise = (n-oldNoise)*0.5; oldNoise = n;\nnoiseLow = noiseLow+(n-noiseLow)*min(1,3600*d*6.2831853);\nlet bass = bmm_wave(pBass.next(bassHz),0.65+era*0.3);\nlet arp = bmm_wave(pArp.next(arpHz),0.3+era*0.65);\nlet leadA = pLead.next(leadHz*(1+wobble*0.003));\nlet leadB = pLead2.next(leadHz*1.005);\nlet lead = 0.66*bmm_wave(leadA,0.65+cheese*0.3)+0.34*sin(leadB*6.2831853+era*1.7*sin(leadA*12.5663706));\nlet padL = (bmm_wave(p1.next(pad1Hz),0.3)+bmm_wave(p2.next(pad2Hz),0.25)+bmm_wave(p3.next(pad3Hz),0.25))/3;\nlet padR = (bmm_wave(p4.next(pad1Hz*1.003),0.3)+bmm_wave(p5.next(pad2Hz*0.997),0.25)+bmm_wave(p6.next(pad3Hz*1.006),0.25))/3;\nbassFilter = bassFilter+(bass-bassFilter)*min(1,(140+1800*(1-darkness)+900*bassEnv)*d*6.2831853);\narpFilter = arpFilter+(arp-arpFilter)*min(1,(400+4200*(1-darkness))*d*6.2831853);\npadFilter = padFilter+((padL+padR)*0.5-padFilter)*min(1,(180+1500*(1-darkness))*d*6.2831853);\nlet kick = sin(kickOsc.next(42+105*kickEnv*kickEnv)*6.28318530718)*kickEnv*kickEnv;\nlet snare = (noiseLow*0.66+sin(snareOsc.next(165+65*snareEnv)*6.28318530718)*0.34)*snareEnv;\nlet hat = highNoise*hatEnv;\nlet tom = sin(tomOsc.next(75+150*tomEnv)*6.28318530718)*tomEnv;\nlet impact = (sin(hitOsc.next(chordRoot*3)*6.28318530718)+0.45*sin(hitOsc2.next(chordRoot*4.25)*6.28318530718))*hitEnv*hitEnv;\nlet leadSig = lead*leadEnv*lm*0.15;\nlet bassSig = bassFilter*bassEnv*bm*0.26;\nlet arpSig = arpFilter*arpEnv*am*(0.08+complexity*0.07);\nlet drumSig = dm*(kick*0.24+snare*0.20+hat*0.095+tom*0.15);\nlet drone = padFilter*pm*padEnv*darkness*0.1;\nlet pads = pm*padEnv*(0.17+0.06*cheese);\nlet fx = impact*cheese*danger*0.055;\nlet left = bassSig+leadSig+arpSig*0.85+drumSig+padL*pads+drone+fx;\nlet right = bassSig+leadSig*0.94+arpSig+drumSig+padR*pads+drone+fx*0.8;\n// Exponential envelopes and fade; bounded soft clip for safe headroom.\nbassEnv = bassEnv*max(0,1-d*(5+9*tension));\narpEnv = arpEnv*max(0,1-d*(7+15*tension));\nleadEnv = leadEnv*max(0,1-d*(1.7+5*danger));\nkickEnv = kickEnv*max(0,1-d*12);\nsnareEnv = snareEnv*max(0,1-d*(9-4*cheese));\nhatEnv = hatEnv*max(0,1-d*32);\ntomEnv = tomEnv*max(0,1-d*7);\nhitEnv = hitEnv*max(0,1-d*3);\nlet target = 0;\nif (play) target = 1;\npadEnv = padEnv+(target-padEnv)*min(1,d*2);\nfade = fade+(target-fade)*min(1,d*18);\nout1 = (left/(1+abs(left)))*fade*vol;\nout2 = (right/(1+abs(right)))*fade*vol;\n",
                  "rnbo_extra_attributes": {
                    "code": "// B-Movie Machine v0.2 | autonomous stereo score engine\r\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\r\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\r\n@state clock = 1;\r\n@state tick = -1;\r\n@state bar = -1;\r\n@state sceneNow = 0;\r\n@state seedNow = 84;\r\n@state meter = 16;\r\n@state beatTempo = 100;\r\n@state running = 0;\r\n@state fade = 0;\r\n@state bassHz = 55;\r\n@state arpHz = 220;\r\n@state leadHz = 440;\r\n@state pad1Hz = 110;\r\n@state pad2Hz = 130.81;\r\n@state pad3Hz = 164.81;\r\n@state root = 45;\r\n@state chordRoot = 45;\r\n@state third = 3;\r\n@state bassEnv = 0;\r\n@state arpEnv = 0;\r\n@state leadEnv = 0;\r\n@state kickEnv = 0;\r\n@state snareEnv = 0;\r\n@state hatEnv = 0;\r\n@state tomEnv = 0;\r\n@state hitEnv = 0;\r\n@state padEnv = 0;\r\n@state bassFilter = 0;\r\n@state arpFilter = 0;\r\n@state padFilter = 0;\r\n@state oldNoise = 0;\r\n@state noiseLow = 0;\r\n@state prevLead = 0;\r\n@state prevPad = 0;\r\n@state pBass = new phasor();\r\n@state pArp = new phasor();\r\n@state pLead = new phasor();\r\n@state pLead2 = new phasor();\r\n@state p1 = new phasor();\r\n@state p2 = new phasor();\r\n@state p3 = new phasor();\r\n@state p4 = new phasor();\r\n@state p5 = new phasor();\r\n@state p6 = new phasor();\r\n@state kickOsc = new phasor();\r\n@state snareOsc = new phasor();\r\n@state tomOsc = new phasor();\r\n@state hitOsc = new phasor();\r\n@state hitOsc2 = new phasor();\r\n@state lfo = new phasor();\r\n@state hiss = new noise();\r\n\r\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\r\nfunction bmm_frac(x) { return x-floor(x); }\r\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\r\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\r\nfunction bmm_wave(p, color) {\r\n    let s = sin(p*6.28318530718);\r\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\r\n    return a*0.66;\r\n}\r\nfunction bmm_motif(i, seed) {\r\n    let q = floor(bmm_hash(seed*7+i*13)*5);\r\n    let n = 0;\r\n    if (q == 1) n = 3;\r\n    if (q == 2) n = 5;\r\n    if (q == 3) n = 7;\r\n    if (q == 4) n = 10;\r\n    if (i == 0) n = 0;\r\n    if (i == 3) n = 7;\r\n    return n;\r\n}\r\n\r\nlet sr = samplerate();\r\nlet play = in1 > 0.5;\r\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\r\nlet tension = bmm_limit(in3,0,1);\r\nlet danger = bmm_limit(in4,0,1);\r\nlet cheese = bmm_limit(in5,0,1);\r\nlet complexity = bmm_limit(in6,0,1);\r\nlet darkness = bmm_limit(in7,0,1);\r\nlet era = bmm_limit((in8-1978)/12,0,1);\r\nlet seed = floor(bmm_limit(in9,1,9999));\r\nlet vol = bmm_limit(in10,0,1);\r\nlet d = 1/sr;\r\n\r\n// Reset transport on play, but do not reset the motif on scene changes.\r\nif (play && running == 0) {\r\n    clock = 1; tick = -1; bar = -1; meter = 16;\r\n    sceneNow = requested; seedNow = seed; running = 1;\r\n}\r\nif (!play) running = 0;\r\nif (play) {\r\n    clock = clock + beatTempo*4*d/60;\r\n    if (clock >= 1) {\r\n        clock = clock-1;\r\n        tick = tick+1;\r\n        if (tick >= meter || tick == 0) {\r\n            tick = 0; bar = bar+1;\r\n            sceneNow = requested;\r\n            if (seedNow != seed) { seedNow = seed; bar = 0; }\r\n            root = 40+floor(bmm_hash(seedNow*1.31)*12);\r\n            meter = 16;\r\n            if (complexity > 0.72 && (sceneNow == 2 || sceneNow == 4 || sceneNow == 6)) meter = 14;\r\n            if (complexity > 0.90 && sceneNow == 4) meter = 20;\r\n            let b = bar-floor(bar/4)*4;\r\n            let shift = 0;\r\n            if (b == 1) shift = 8;\r\n            if (b == 2) shift = 3;\r\n            if (b == 3) shift = 7;\r\n            if (sceneNow == 3) {\r\n                if (b == 1) shift = 5;\r\n                if (b == 2) shift = 8;\r\n                if (b == 3) shift = 7;\r\n            }\r\n            if (sceneNow == 2 && b == 2) shift = 1;\r\n            if (sceneNow == 6 && b == 1) shift = 6;\r\n            chordRoot = root+shift;\r\n            third = 3;\r\n            if (shift == 8 || shift == 3 || shift == 7 || sceneNow == 5) third = 4;\r\n            if (sceneNow == 2 && tension > 0.6) third = 1;\r\n            pad1Hz = bmm_hz(chordRoot+12);\r\n            pad2Hz = bmm_hz(chordRoot+12+third);\r\n            pad3Hz = bmm_hz(chordRoot+19);\r\n            if (sceneNow == 2 && tension > 0.75) pad3Hz = bmm_hz(chordRoot+18);\r\n            hitEnv = 0.45+danger*0.55;\r\n        }\r\n        let r = bmm_hash(seedNow*17+bar*31+tick*7);\r\n        let six = tick-floor(tick/4)*4;\r\n        let eighth = tick-floor(tick/2)*2;\r\n        let motifIndex = floor(tick/4);\r\n        if (sceneNow == 1 || sceneNow == 4) motifIndex = floor(tick/2);\r\n        motifIndex = motifIndex-floor(motifIndex/4)*4;\r\n        let m = bmm_motif(motifIndex,seedNow);\r\n        if (sceneNow == 2 && motifIndex == 2 && tension > 0.55) m = m+1;\r\n        if (sceneNow == 6 && motifIndex == 1) m = m+1;\r\n        let bassNote = chordRoot;\r\n        if (six == 2 && complexity > 0.4) bassNote = chordRoot+7;\r\n        if (six == 3 && complexity > 0.65) bassNote = chordRoot+12;\r\n        if (eighth == 0 || (complexity > 0.65 && r < complexity*0.55)) {\r\n            bassHz = bmm_hz(bassNote-12); bassEnv = 0.72+0.28*r;\r\n        }\r\n        let arpi = tick-floor(tick/4)*4;\r\n        let arpn = chordRoot+24;\r\n        if (arpi == 1) arpn = arpn+third;\r\n        if (arpi == 2) arpn = arpn+7;\r\n        if (arpi == 3) arpn = arpn+12;\r\n        if (eighth == 0 || r < complexity*0.8+tension*0.2) { arpHz = bmm_hz(arpn); arpEnv = 0.75+0.25*r; }\r\n        let leadTrig = six == 0;\r\n        if (sceneNow == 1 || sceneNow == 4) leadTrig = eighth == 0;\r\n        if (sceneNow == 2 || sceneNow == 6) leadTrig = tick == 0 || tick == 10;\r\n        if (sceneNow == 3) leadTrig = tick == 0 || tick == 8;\r\n        if (leadTrig) { leadHz = bmm_hz(root+24+m); leadEnv = 0.7+0.3*r; }\r\n        if (six == 0 || (danger > 0.5 && tick == 10) || (danger > 0.82 && r < 0.24)) kickEnv = 0.95;\r\n        if (tick == 4 || tick == 12 || (meter == 14 && tick == 11)) snareEnv = 0.9;\r\n        if (eighth == 0 || (danger+complexity > 1.15 && r < 0.65)) hatEnv = 0.42+0.4*r;\r\n        if (tick >= meter-3 && (bar-floor(bar/4)*4 == 3 || danger > 0.8)) tomEnv = 0.8;\r\n    }\r\n}\r\n\r\n// Scene-dependent orchestration and tempo. All scenes share the seed-derived theme.\r\nlet bpm = 100; let bm = 0.8; let am = 0.65; let lm = 0.75; let pm = 0.8; let dm = 0.6;\r\nif (sceneNow == 1) { bpm=132; bm=1; am=1; lm=0.65; pm=0.42; dm=1; }\r\nif (sceneNow == 2) { bpm=68; bm=0.52; am=0.45; lm=0.4; pm=1; dm=0.15; }\r\nif (sceneNow == 3) { bpm=74; bm=0.32; am=0.25; lm=1; pm=1; dm=0.12; }\r\nif (sceneNow == 4) { bpm=144; bm=1; am=0.85; lm=1; pm=0.7; dm=1; }\r\nif (sceneNow == 5) { bpm=112; bm=0.8; am=0.62; lm=1; pm=0.85; dm=0.7; }\r\nif (sceneNow == 6) { bpm=82; bm=0.75; am=0.8; lm=0.35; pm=0.9; dm=0.28; }\r\nif (sceneNow == 7) { bpm=116; bm=0.9; am=0.8; lm=0.85; pm=0.75; dm=0.85; }\r\nbeatTempo = bpm*(0.82+0.36*danger);\r\nlet wobble = sin(lfo.next(0.23+era*0.21)*6.28318530718);\r\nlet n = hiss.next();\r\nlet highNoise = (n-oldNoise)*0.5; oldNoise = n;\r\nnoiseLow = noiseLow+(n-noiseLow)*min(1,3600*d*6.2831853);\r\nlet bass = bmm_wave(pBass.next(bassHz),0.65+era*0.3);\r\nlet arp = bmm_wave(pArp.next(arpHz),0.3+era*0.65);\r\nlet leadA = pLead.next(leadHz*(1+wobble*0.003));\r\nlet leadB = pLead2.next(leadHz*1.005);\r\nlet lead = 0.66*bmm_wave(leadA,0.65+cheese*0.3)+0.34*sin(leadB*6.2831853+era*1.7*sin(leadA*12.5663706));\r\nlet padL = (bmm_wave(p1.next(pad1Hz),0.3)+bmm_wave(p2.next(pad2Hz),0.25)+bmm_wave(p3.next(pad3Hz),0.25))/3;\r\nlet padR = (bmm_wave(p4.next(pad1Hz*1.003),0.3)+bmm_wave(p5.next(pad2Hz*0.997),0.25)+bmm_wave(p6.next(pad3Hz*1.006),0.25))/3;\r\nbassFilter = bassFilter+(bass-bassFilter)*min(1,(140+1800*(1-darkness)+900*bassEnv)*d*6.2831853);\r\narpFilter = arpFilter+(arp-arpFilter)*min(1,(400+4200*(1-darkness))*d*6.2831853);\r\npadFilter = padFilter+((padL+padR)*0.5-padFilter)*min(1,(180+1500*(1-darkness))*d*6.2831853);\r\nlet kick = sin(kickOsc.next(42+105*kickEnv*kickEnv)*6.28318530718)*kickEnv*kickEnv;\r\nlet snare = (noiseLow*0.66+sin(snareOsc.next(165+65*snareEnv)*6.28318530718)*0.34)*snareEnv;\r\nlet hat = highNoise*hatEnv;\r\nlet tom = sin(tomOsc.next(75+150*tomEnv)*6.28318530718)*tomEnv;\r\nlet impact = (sin(hitOsc.next(chordRoot*3)*6.28318530718)+0.45*sin(hitOsc2.next(chordRoot*4.25)*6.28318530718))*hitEnv*hitEnv;\r\nlet leadSig = lead*leadEnv*lm*0.15;\r\nlet bassSig = bassFilter*bassEnv*bm*0.26;\r\nlet arpSig = arpFilter*arpEnv*am*(0.08+complexity*0.07);\r\nlet drumSig = dm*(kick*0.24+snare*0.20+hat*0.095+tom*0.15);\r\nlet drone = padFilter*pm*padEnv*darkness*0.1;\r\nlet pads = pm*padEnv*(0.17+0.06*cheese);\r\nlet fx = impact*cheese*danger*0.055;\r\nlet left = bassSig+leadSig+arpSig*0.85+drumSig+padL*pads+drone+fx;\r\nlet right = bassSig+leadSig*0.94+arpSig+drumSig+padR*pads+drone+fx*0.8;\r\n// Exponential envelopes and fade; bounded soft clip for safe headroom.\r\nbassEnv = bassEnv*max(0,1-d*(5+9*tension));\r\narpEnv = arpEnv*max(0,1-d*(7+15*tension));\r\nleadEnv = leadEnv*max(0,1-d*(1.7+5*danger));\r\nkickEnv = kickEnv*max(0,1-d*12);\r\nsnareEnv = snareEnv*max(0,1-d*(9-4*cheese));\r\nhatEnv = hatEnv*max(0,1-d*32);\r\ntomEnv = tomEnv*max(0,1-d*7);\r\nhitEnv = hitEnv*max(0,1-d*3);\r\nlet target = 0;\r\nif (play) target = 1;\r\npadEnv = padEnv+(target-padEnv)*min(1,d*2);\r\nfade = fade+(target-fade)*min(1,d*18);\r\nout1 = (left/(1+abs(left)))*fade*vol;\r\nout2 = (right/(1+abs(right)))*fade*vol;\r\n",
                    "hot": 0
                  },
                  "rnbo_classname": "codebox~",
                  "rnbo_serial": 11,
                  "rnbo_uniqueid": "score_engine",
                  "outlettype": [
                    "signal",
                    "signal"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-12",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    710,
                    100,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 1",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 12,
                  "rnbo_uniqueid": "out1",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-13",
                  "maxclass": "newobj",
                  "patching_rect": [
                    165,
                    710,
                    100,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 2",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 13,
                  "rnbo_uniqueid": "out2",
                  "outlettype": []
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-1",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-2",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    1
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    2
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    3
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    4
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-6",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    5
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-7",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    6
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-8",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    7
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    8
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    9
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    0
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    1
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ]
                }
              }
            ],
            "title": "B-Movie Machine Engine"
          },
          "autosave": 1,
          "inletInfo": {
            "IOInfo": []
          },
          "outletInfo": {
            "IOInfo": [
              {
                "type": "signal",
                "index": 1,
                "tag": "out1",
                "comment": "Left"
              },
              {
                "type": "signal",
                "index": 2,
                "tag": "out2",
                "comment": "Right"
              }
            ]
          },
          "outlettype": [
            "signal",
            "signal",
            "list"
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "comment",
          "patching_rect": [
            28,
            145,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Opening credits",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "message",
          "patching_rect": [
            28,
            170,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "comment",
          "patching_rect": [
            268,
            145,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Car chase",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "message",
          "patching_rect": [
            268,
            170,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "comment",
          "patching_rect": [
            508,
            145,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Alien encounter",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "message",
          "patching_rect": [
            508,
            170,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 2",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "comment",
          "patching_rect": [
            748,
            145,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Love scene",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-23",
          "maxclass": "message",
          "patching_rect": [
            748,
            170,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 3",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "patching_rect": [
            28,
            212,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Final battle",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-24",
          "maxclass": "message",
          "patching_rect": [
            28,
            237,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 4",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "comment",
          "patching_rect": [
            268,
            212,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "End credits",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-25",
          "maxclass": "message",
          "patching_rect": [
            268,
            237,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 5",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "comment",
          "patching_rect": [
            508,
            212,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Suspense",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-26",
          "maxclass": "message",
          "patching_rect": [
            508,
            237,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 6",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "comment",
          "patching_rect": [
            748,
            212,
            220,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Hero arrives",
          "fontsize": 13,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-27",
          "maxclass": "message",
          "patching_rect": [
            748,
            237,
            90,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "scene 7",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-40",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            305,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "tension",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-41",
          "maxclass": "attrui",
          "patching_rect": [
            268,
            305,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "danger",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-42",
          "maxclass": "attrui",
          "patching_rect": [
            508,
            305,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "cheese",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-43",
          "maxclass": "attrui",
          "patching_rect": [
            748,
            305,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "complexity",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-44",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            362,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "darkness",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-45",
          "maxclass": "attrui",
          "patching_rect": [
            268,
            362,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "era",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-46",
          "maxclass": "attrui",
          "patching_rect": [
            508,
            362,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "seed",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-47",
          "maxclass": "attrui",
          "patching_rect": [
            748,
            362,
            220,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "volume",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-60",
          "maxclass": "message",
          "patching_rect": [
            28,
            430,
            78,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "play 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-61",
          "maxclass": "message",
          "patching_rect": [
            120,
            430,
            78,
            23
          ],
          "numinlets": 2,
          "numoutlets": 1,
          "text": "play 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-62",
          "maxclass": "comment",
          "patching_rect": [
            28,
            405,
            200,
            22
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "PLAY / STOP",
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-63",
          "maxclass": "ezdac~",
          "patching_rect": [
            30,
            570,
            48,
            48
          ],
          "numinlets": 2,
          "numoutlets": 0,
          "local": 0,
          "outlettype": []
        }
      },
      {
        "box": {
          "id": "obj-64",
          "maxclass": "comment",
          "patching_rect": [
            90,
            581,
            130,
            24
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Audio on/off"
        }
      },
      {
        "box": {
          "id": "obj-65",
          "maxclass": "comment",
          "patching_rect": [
            225,
            490,
            550,
            24
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Double-click rnbo~ to inspect and export the engine."
        }
      },
      {
        "box": {
          "id": "obj-66",
          "maxclass": "comment",
          "patching_rect": [
            28,
            645,
            900,
            24
          ],
          "numinlets": 1,
          "numoutlets": 0,
          "text": "Theme seed: change to a new integer for a different film.  Volume: begin low."
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-21",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-22",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-23",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-24",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-25",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-26",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-27",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-40",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-41",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-42",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-43",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-44",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-45",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-46",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-47",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-60",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-61",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-4",
            0
          ],
          "destination": [
            "obj-63",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-4",
            1
          ],
          "destination": [
            "obj-63",
            1
          ]
        }
      }
    ]
  }
}