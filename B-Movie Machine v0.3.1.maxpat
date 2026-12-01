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
      40,
      60,
      1200,
      900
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
          "text": "PROCEDURAL CINEMA SOUND SYSTEM / RNBO v0.3.1",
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
              40,
              40,
              1500,
              950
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
                  "text": "param cheese 0.2 @min 0 @max 1",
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
                    300,
                    1375,
                    470
                  ],
                  "numinlets": 23,
                  "numoutlets": 2,
                  "code": "// B-Movie Machine v0.3.1 | autonomous stereo score engine\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\n@state cueBar = -1;\n@state phrase = 0;\n@state arc = 0.25;\n@state gateBass = 0;\n@state gateArp = 0;\n@state gateLead = 0;\n@state gatePad = 0;\n@state gateDrum = 0;\n@state gateFx = 0;\n@state pad4Hz = 196;\n@state pad4Smooth = 196;\n@state pad1Smooth = 110;\n@state pad2Smooth = 130;\n@state pad3Smooth = 164;\n@state counterHz = 330;\n@state counterEnv = 0;\n@state counterOsc = new phasor();\n@state extraPadL = new phasor();\n@state extraPadR = new phasor();\n@state subOsc = new phasor();\n@state brassOsc = new phasor();\n@state bellOsc = new phasor();\n@state swell = 0;\n@state breath = 0;\n@state smoothLead = 440;\n@state smoothBass = 55;\n@state drumGate = 0;\n@state delayL = new delay();\n@state delayR = new delay();\n@state hallA = new delay();\n@state hallB = new delay();\n@state hallC = new delay();\n@state hallD = new delay();\n@state chorusL = new delay();\n@state chorusR = new delay();\n@state gateDelay = new delay();\n@state echoL = 0;\n@state echoR = 0;\n@state rvA = 0;\n@state rvB = 0;\n@state rvC = 0;\n@state rvD = 0;\n@state clock = 1;\n@state tick = -1;\n@state bar = -1;\n@state sceneNow = 0;\n@state seedNow = 84;\n@state meter = 16;\n@state beatTempo = 100;\n@state running = 0;\n@state fade = 0;\n@state bassHz = 55;\n@state arpHz = 220;\n@state leadHz = 440;\n@state pad1Hz = 110;\n@state pad2Hz = 130.81;\n@state pad3Hz = 164.81;\n@state root = 45;\n@state chordRoot = 45;\n@state third = 3;\n@state bassEnv = 0;\n@state arpEnv = 0;\n@state leadEnv = 0;\n@state kickEnv = 0;\n@state snareEnv = 0;\n@state hatEnv = 0;\n@state tomEnv = 0;\n@state hitEnv = 0;\n@state padEnv = 0;\n@state bassFilter = 0;\n@state arpFilter = 0;\n@state padFilter = 0;\n@state oldNoise = 0;\n@state noiseLow = 0;\n@state prevLead = 0;\n@state prevPad = 0;\n@state pBass = new phasor();\n@state pArp = new phasor();\n@state pLead = new phasor();\n@state pLead2 = new phasor();\n@state p1 = new phasor();\n@state p2 = new phasor();\n@state p3 = new phasor();\n@state p4 = new phasor();\n@state p5 = new phasor();\n@state p6 = new phasor();\n@state kickOsc = new phasor();\n@state snareOsc = new phasor();\n@state tomOsc = new phasor();\n@state hitOsc = new phasor();\n@state hitOsc2 = new phasor();\n@state lfo = new phasor();\n@state hiss = new noise();\n\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\nfunction bmm_frac(x) { return x-floor(x); }\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\nfunction bmm_wave(p, color) {\n    let s = sin(p*6.28318530718);\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\n    return a*0.66;\n}\nfunction bmm_motif(i, seed) {\n    let q = floor(bmm_hash(seed*7+i*13)*7);\n    let nn = 0;\n    if (q == 1) nn = 2;\n    if (q == 2) nn = 3;\n    if (q == 3) nn = 5;\n    if (q == 4) nn = 7;\n    if (q == 5) nn = 8;\n    if (q == 6) nn = 10;\n    if (i == 0 || i == 7) nn = 0;\n    if (i == 3) nn = 7;\n    if (i == 4) nn = 12;\n    return nn;\n}\nfunction bmm_mod(x,y) { return x-floor(x/y)*y; }\nfunction bmm_voice(nn,last) {\n    let x = nn;\n    if (x-last > 6) x = x-12;\n    if (-6 > x-last) x = x+12;\n    return bmm_limit(x,45,84);\n}\nfunction bmm_harm(k,sc,ad) {\n    let sh = 0;\n    if (sc == 1 || sc == 4) {\n        if (k == 1) sh=3;\n        if (k == 2) sh=5;\n        if (k == 3) sh=8;\n        if (k == 4) sh=10;\n        if (k == 5) sh=1;\n        if (k == 6) sh=6;\n        if (k == 7) sh=7;\n    } else if (sc == 2 || sc == 6) {\n        if (k == 1) sh=1;\n        if (k == 2) sh=6;\n        if (k == 3) sh=3;\n        if (k == 4) sh=9;\n        if (k == 5) sh=4;\n        if (k == 6) sh=8;\n        if (k == 7) sh=11;\n    } else {\n        if (k == 1) sh=8;\n        if (k == 2) sh=3;\n        if (k == 3) sh=5;\n        if (k == 4) sh=10;\n        if (k == 5) sh=4;\n        if (k == 6) sh=9;\n        if (k == 7) sh=7;\n    }\n    if (0.35 > ad && (sh == 1 || sh == 4 || sh == 6 || sh == 9 || sh == 11)) sh=5;\n    return sh;\n}\n\nlet sr = samplerate();\nlet play = in1 > 0.5;\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\nlet tension = bmm_limit(in3,0,1);\nlet danger = bmm_limit(in4,0,1);\nlet cheese = bmm_limit(in5,0,1);\nlet complexity = bmm_limit(in6,0,1);\nlet darkness = bmm_limit(in7,0,1);\nlet era = bmm_limit((in8-1978)/12,0,1);\nlet seed = floor(bmm_limit(in9,1,9999));\nlet vol = bmm_limit(in10,0,1);\nlet development = bmm_limit(in11,0,1);\nlet harmony = bmm_limit(in12,0,1);\nlet scale = bmm_limit(in13,0,1);\nlet rhythm = bmm_limit(in14,0,1);\nlet dynamics = bmm_limit(in15,0,1);\nlet theme = bmm_limit(in16,0,1);\nlet space = bmm_limit(in17,0,1);\nlet mixbass = bmm_limit(in18,0,1);\nlet mixarp = bmm_limit(in19,0,1);\nlet mixlead = bmm_limit(in20,0,1);\nlet mixpad = bmm_limit(in21,0,1);\nlet mixdrums = bmm_limit(in22,0,1);\nlet mixfx = bmm_limit(in23,0,1);\nlet d = 1/sr;\n\n// Composer: persistent themes, scene-local form, slowly evolving harmony.\nif (play && running == 0) {\n    clock=1; tick=-1; bar=-1; cueBar=-1; meter=16;\n    sceneNow=requested; seedNow=seed; running=1;\n    bassEnv=0; arpEnv=0; leadEnv=0; counterEnv=0;\n    kickEnv=0; snareEnv=0; hatEnv=0; tomEnv=0; hitEnv=0;\n}\nif (!play) running=0;\nif (play) {\n    clock=clock+beatTempo*4*d/60;\n    if (clock >= 1) {\n        clock=clock-1; tick=tick+1;\n        if (tick >= meter || tick == 0) {\n            tick=0; bar=bar+1; cueBar=cueBar+1;\n            if (sceneNow != requested || seedNow != seed) {\n                cueBar=0; sceneNow=requested; seedNow=seed;\n            }\n            phrase=floor(cueBar/8);\n            let form=bmm_mod(cueBar,32);\n            let chapter=floor(cueBar/32);\n            let peak=0.2;\n            if (6 > form) peak=0.15+form*0.065;\n            else if (16 > form) peak=0.42+(form-6)*0.035;\n            else if (22 > form) peak=0.77+(form-16)*0.038;\n            else if (26 > form) peak=0.92-(form-22)*0.19;\n            else peak=0.22+(form-26)*0.075;\n            arc=0.45+(peak-0.45)*development;\n            let choice=bmm_hash(seedNow*9+phrase*47+sceneNow*17);\n            let bmmActionAtBar=sceneNow==1 || sceneNow==4 || sceneNow==7;\n            gateBass=bmm_limit((arc+0.14)*1.3,0,1);\n            gateArp=bmm_limit((arc-0.16)*1.6,0,1);\n            gateLead=bmm_limit((arc-0.1)*1.6,0,1);\n            gatePad=0.85;\n            gateDrum=bmm_limit((arc-0.26)*1.8,0,1);\n            gateFx=bmm_limit(arc*1.2,0,1);\n            if (bmmActionAtBar) { gateBass=max(0.32,gateBass); gateDrum=max(0.2,gateDrum); }\n            if (sceneNow==2 || sceneNow==6) {\n                gateBass=gateBass*0.55; gateArp=gateArp*0.42;\n                gateLead=gateLead*0.5; gateDrum=gateDrum*0.28;\n            }\n            if (sceneNow==3) { gateArp=gateArp*0.42; gateDrum=gateDrum*0.16; gateLead=max(0.35,gateLead); }\n            if (development>0.45) {\n                if (3 > form || (form>=23 && 26 > form)) { gateDrum=0; gateArp=0; gateLead=gateLead*0.2; }\n                if (0.22 > choice && 17 > form) gateLead=0;\n                if (choice>0.76 && 16 > form) gateBass=0;\n                if (choice>0.44 && 0.56 > choice) gatePad=0.22;\n            }\n            root=43+floor(bmm_hash(seedNow*1.31)*10);\n            if (chapter>0 && harmony>0.45) {\n                let modChoice=floor(bmm_hash(seedNow+chapter*71)*4);\n                if (modChoice==1) root=root+3;\n                if (modChoice==2) root=root+5;\n                if (modChoice==3) root=root-2;\n            }\n            meter=16;\n            if (complexity>0.65 && (sceneNow==4 || sceneNow==1 || sceneNow==6) && bmm_mod(cueBar,4)==2) meter=14;\n            if (complexity>0.87 && sceneNow==4 && bmm_mod(cueBar,4)==3) meter=20;\n            let hold=2;\n            if (sceneNow==2 || sceneNow==6) hold=4;\n            if (sceneNow==3) hold=2;\n            if (bmmActionAtBar && arc>0.64) hold=1;\n            if (form==0 || bmm_mod(cueBar,hold)==0 || bmm_mod(cueBar,8)==7) {\n                let k=floor(bmm_hash(seedNow*3+floor(cueBar/hold)*19+sceneNow*89)*8);\n                if (bmm_mod(cueBar,8)==0) k=0;\n                if (bmm_mod(cueBar,8)==7) k=7;\n                if (form==31) k=0;\n                let shift=bmm_harm(k,sceneNow,harmony);\n                chordRoot=root+shift;\n                third=3;\n                if (shift==3 || shift==8 || shift==10 || shift==7 || sceneNow==7 || sceneNow==5) third=4;\n                let fifth=7; let extension=10;\n                if (sceneNow==3 || sceneNow==5 || sceneNow==7) extension=14;\n                if (sceneNow==2 && harmony>0.45) { third=5; fifth=6; extension=13; }\n                if (sceneNow==6 && tension>0.55) { third=5; extension=13; }\n                if (sceneNow==7 && harmony>0.5 && k==0) extension=18;\n                if (0.3 > harmony) extension=12;\n                let voicing=chordRoot+12;\n                if (voicing>65) voicing=voicing-12;\n                pad1Hz=bmm_hz(voicing); pad2Hz=bmm_hz(voicing+third);\n                pad3Hz=bmm_hz(voicing+fifth); pad4Hz=bmm_hz(voicing+extension);\n            }\n            if (form==16 || form==22 || (bmmActionAtBar && bmm_mod(cueBar,8)==0)) hitEnv=0.7+0.3*danger;\n        }\n        let r=bmm_hash(seedNow*17+bar*31+tick*7);\n        let rr=bmm_hash(seedNow*33+bar*13+tick*41);\n        let six=bmm_mod(tick,4); let eighth=bmm_mod(tick,2);\n        let bmmActionCue=sceneNow==1 || sceneNow==4 || sceneNow==7;\n        let ambient=sceneNow==2 || sceneNow==6;\n        let localBar=bmm_mod(cueBar,4);\n        let bmmRhythmDrive=bmm_limit(rhythm*0.75+danger*0.25,0,1);\n        let bassNote=chordRoot;\n        if (ambient || (sceneNow==1 && 2 > localBar)) bassNote=root;\n        if (six==2 && complexity*0.45 > r) bassNote=bassNote+7;\n        if (six==3 && complexity*0.35 > rr) bassNote=bassNote+12;\n        let bassTrig=tick==0 || (bmmActionCue && eighth==0 && (six==0 || bmmRhythmDrive > r)) || (!ambient && tick==8);\n        if (bassTrig && gateBass>0.05) { bassHz=bmm_hz(bassNote-12); bassEnv=(0.55+0.4*r)*gateBass; }\n        let arpi=bmm_mod(tick+localBar,6);\n        let arpn=chordRoot+24;\n        if (arpi==1) arpn=arpn+third;\n        if (arpi==2) arpn=arpn+7;\n        if (arpi==3) arpn=arpn+12;\n        if (arpi==4) arpn=arpn+7;\n        if (arpi==5) arpn=arpn+third;\n        if (gateArp*(0.2+0.8*bmmRhythmDrive) > r && (eighth==0 || bmmActionCue)) { arpHz=bmm_hz(arpn); arpEnv=0.45+0.5*rr; }\n        let mi=bmm_mod(localBar*2+floor(tick/8),8);\n        if (bmmActionCue) mi=bmm_mod(localBar*4+floor(tick/4),8);\n        let variation=bmm_mod(phrase,6);\n        if (variation==2) mi=7-mi;\n        let m=bmm_motif(mi,seedNow);\n        if (variation==3) m=12-m;\n        if (variation==4) m=bmm_motif(mi,seedNow+137);\n        if (variation==5 && harmony>0.5) m=m+2;\n        if (ambient && harmony>0.5 && 0.3 > rr) m=m+1;\n        let leadTrig=tick==0 || tick==8;\n        if (bmmActionCue) leadTrig=six==0 || (tick==10 && complexity > rr);\n        if (ambient) leadTrig=tick==0 && localBar==1 || tick==11 && localBar==3;\n        if (sceneNow==3) leadTrig=tick==0 || tick==11;\n        if (leadTrig && gateLead*theme+0.05 > r && gateLead>0.05) {\n            leadHz=bmm_hz(root+24+m); leadEnv=0.55+0.45*rr;\n        }\n        if ((tick==6 || tick==14) && gateLead*theme*complexity > rr && phrase>0) {\n            counterHz=bmm_hz(chordRoot+19+bmm_motif(7-mi,seedNow+137)); counterEnv=0.6;\n        }\n        if (gateDrum>0.05) {\n            if (tick==0 || (bmmActionCue && (tick==7 || tick==10 || tick==12) && bmmRhythmDrive > r) || (six==0 && gateDrum*bmmRhythmDrive*0.6 > rr)) kickEnv=(0.7+0.25*r)*gateDrum;\n            if ((tick==4 || tick==12 || (meter==14 && tick==10)) && gateDrum*(0.6+0.4*bmmRhythmDrive) > rr) { snareEnv=0.85; drumGate=1; }\n            if ((eighth==0 || complexity>0.7) && gateDrum*bmmRhythmDrive > r) hatEnv=0.35+0.4*rr;\n            if (tick>=meter-4 && (localBar==3 || arc>0.85) && gateDrum > rr) tomEnv=0.65+0.25*r;\n        }\n    }\n}\n\n// Scene-dependent orchestration and tempo. All scenes share the seed-derived theme.\nlet bpm = 100; let bm = 0.8; let am = 0.65; let lm = 0.75; let pm = 0.8; let dm = 0.6;\nif (sceneNow == 1) { bpm=132; bm=1; am=1; lm=0.65; pm=0.42; dm=1; }\nif (sceneNow == 2) { bpm=68; bm=0.52; am=0.45; lm=0.4; pm=1; dm=0.15; }\nif (sceneNow == 3) { bpm=74; bm=0.32; am=0.25; lm=1; pm=1; dm=0.12; }\nif (sceneNow == 4) { bpm=144; bm=1; am=0.85; lm=1; pm=0.7; dm=1; }\nif (sceneNow == 5) { bpm=112; bm=0.8; am=0.62; lm=1; pm=0.85; dm=0.7; }\nif (sceneNow == 6) { bpm=82; bm=0.75; am=0.8; lm=0.35; pm=0.9; dm=0.28; }\nif (sceneNow == 7) { bpm=116; bm=0.9; am=0.8; lm=0.85; pm=0.75; dm=0.85; }\nlet desiredTempo=bpm*(0.82+0.36*danger)*(0.95+arc*0.1);\nbeatTempo=beatTempo+(desiredTempo-beatTempo)*min(1,d*2);\nlet expressive=1+(arc-0.5)*dynamics*0.8;\nlet amb=0;\nif (sceneNow==2 || sceneNow==6) amb=1;\nsmoothLead=smoothLead+(leadHz-smoothLead)*min(1,d*(35+danger*50));\nsmoothBass=smoothBass+(bassHz-smoothBass)*min(1,d*65);\npad1Smooth=pad1Smooth+(pad1Hz-pad1Smooth)*min(1,d*18);\npad2Smooth=pad2Smooth+(pad2Hz-pad2Smooth)*min(1,d*18);\npad3Smooth=pad3Smooth+(pad3Hz-pad3Smooth)*min(1,d*18);\npad4Smooth=pad4Smooth+(pad4Hz-pad4Smooth)*min(1,d*18);\nswell=swell+(gateFx-swell)*min(1,d*0.8);\nbreath=breath+(gatePad-breath)*min(1,d*1.4);\nlet wobble = sin(lfo.next(0.23+era*0.21)*6.28318530718);\nlet n = hiss.next();\nlet highNoise = (n-oldNoise)*0.5; oldNoise = n;\nnoiseLow = noiseLow+(n-noiseLow)*min(1,3600*d*6.2831853);\nlet bass = bmm_wave(pBass.next(smoothBass),0.65+era*0.3);\nbass=bass*0.78+0.22*sin(subOsc.next(smoothBass*0.5)*6.2831853);\nlet arpPhase=pArp.next(arpHz);\nlet arp=0.7*bmm_wave(arpPhase,0.3+era*0.5)+0.3*sin(arpPhase*6.2831853+era*sin(arpPhase*17.2));\nlet leadA = pLead.next(smoothLead*(1+wobble*0.003));\nlet leadB = pLead2.next(smoothLead*1.005);\nlet lead = 0.66*bmm_wave(leadA,0.65+cheese*0.3)+0.34*sin(leadB*6.2831853+era*1.7*sin(leadA*12.5663706));\nlet padL=(bmm_wave(p1.next(pad1Smooth*(1+wobble*0.0015)),0.5)+bmm_wave(p2.next(pad2Smooth),0.38)+bmm_wave(p3.next(pad3Smooth),0.4)+0.7*bmm_wave(extraPadL.next(pad4Smooth),0.22))/3.7;\nlet padR=(bmm_wave(p4.next(pad1Smooth*1.003),0.5)+bmm_wave(p5.next(pad2Smooth*0.997),0.38)+bmm_wave(p6.next(pad3Smooth*1.006),0.4)+0.7*bmm_wave(extraPadR.next(pad4Smooth*0.999),0.22))/3.7;\nlet brassPhase=brassOsc.next(pad1Smooth*0.5);\nlet brass=bmm_wave(brassPhase,0.9)*swell*swell;\nlet bellPhase=bellOsc.next(counterHz);\nlet counter=sin(counterOsc.next(counterHz)*6.2831853+1.8*sin(bellPhase*13.7))*counterEnv;\nbassFilter = bassFilter+(bass-bassFilter)*min(1,(140+1800*(1-darkness)+900*bassEnv)*d*6.2831853);\narpFilter = arpFilter+(arp-arpFilter)*min(1,(400+4200*(1-darkness))*d*6.2831853);\npadFilter = padFilter+((padL+padR)*0.5-padFilter)*min(1,(180+1500*(1-darkness))*d*6.2831853);\nlet kick = sin(kickOsc.next(42+105*kickEnv*kickEnv)*6.28318530718)*kickEnv*kickEnv;\nlet snare = (noiseLow*0.66+sin(snareOsc.next(165+65*snareEnv)*6.28318530718)*0.34)*snareEnv;\nlet hat = highNoise*hatEnv;\nlet tom = sin(tomOsc.next(75+150*tomEnv)*6.28318530718)*tomEnv;\nlet impact = (sin(hitOsc.next(chordRoot*3)*6.28318530718)+0.45*sin(hitOsc2.next(chordRoot*4.25)*6.28318530718))*hitEnv*hitEnv;\nlet leadSig=lead*leadEnv*lm*0.14*mixlead*theme;\nlet bassSig=bassFilter*bassEnv*bm*0.3*mixbass;\nlet arpSig=arpFilter*arpEnv*am*(0.075+complexity*0.07)*mixarp;\nlet drumSig=dm*(kick*0.29+snare*0.17+hat*0.06+tom*0.23)*mixdrums;\nlet gatedSnare=gateDelay.next(snare*dm*mixdrums,sr*0.065)*drumGate*cheese*0.11;\nlet drone=(padFilter*0.65+noiseLow*0.035)*pm*padEnv*darkness*(0.08+amb*0.16)*mixpad;\nlet pads=pm*padEnv*breath*(0.19+scale*0.09)*mixpad;\nlet fx=(impact*0.22+brass*scale*0.09)*mixfx*gateFx;\nlet csig=counter*theme*mixlead*0.08;\nlet chL=chorusL.next(padL*pads,sr*(0.016+wobble*0.003));\nlet chR=chorusR.next(padR*pads,sr*(0.021-wobble*0.003));\nlet dryL=(bassSig+leadSig+arpSig*0.8+drumSig+gatedSnare+padL*pads+chR*0.35+drone+fx+csig*0.5)*expressive;\nlet dryR=(bassSig+leadSig*0.94+arpSig+drumSig+gatedSnare+padR*pads+chL*0.35+drone+fx*0.85+csig)*expressive;\n// Cross-feedback tape echoes and four decorrelated hall taps.\nechoL=delayL.next((leadSig+arpSig*0.6+csig+echoR*0.29)*fade,sr*(0.29+wobble*0.002));\nechoR=delayR.next((leadSig*0.8+csig+echoL*0.31)*fade,sr*(0.43-wobble*0.003));\nrvA=hallA.next((dryL*0.34+rvB*0.52+rvD*0.13)*fade,sr*0.071);\nrvB=hallB.next((dryR*0.34+rvA*0.48-rvC*0.14)*fade,sr*0.113);\nrvC=hallC.next((dryL*0.25+rvD*0.52-rvA*0.12)*fade,sr*0.163);\nrvD=hallD.next((dryR*0.25+rvC*0.48+rvB*0.13)*fade,sr*0.197);\nlet left=dryL+space*(echoL*0.6+(rvA+rvC)*0.62);\nlet right=dryR+space*(echoR*0.6+(rvB+rvD)*0.62);\ncounterEnv=counterEnv*max(0,1-d*2.4);\ndrumGate=drumGate*max(0,1-d*4);\n// Exponential envelopes and fade; bounded soft clip for safe headroom.\nbassEnv = bassEnv*max(0,1-d*(2.2+8*tension));\narpEnv = arpEnv*max(0,1-d*(4+13*tension));\nleadEnv = leadEnv*max(0,1-d*(0.65+3.5*danger));\nkickEnv = kickEnv*max(0,1-d*12);\nsnareEnv = snareEnv*max(0,1-d*(9-4*cheese));\nhatEnv = hatEnv*max(0,1-d*32);\ntomEnv = tomEnv*max(0,1-d*7);\nhitEnv = hitEnv*max(0,1-d*3);\nlet target = 0;\nif (play) target = 1;\npadEnv = padEnv+(target-padEnv)*min(1,d*2);\nfade = fade+(target-fade)*min(1,d*18);\nout1 = (left/(1+abs(left)))*fade*vol;\nout2 = (right/(1+abs(right)))*fade*vol;\n",
                  "rnbo_extra_attributes": {
                    "code": "// B-Movie Machine v0.3.1 | autonomous stereo score engine\r\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\r\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\r\n@state cueBar = -1;\r\n@state phrase = 0;\r\n@state arc = 0.25;\r\n@state gateBass = 0;\r\n@state gateArp = 0;\r\n@state gateLead = 0;\r\n@state gatePad = 0;\r\n@state gateDrum = 0;\r\n@state gateFx = 0;\r\n@state pad4Hz = 196;\r\n@state pad4Smooth = 196;\r\n@state pad1Smooth = 110;\r\n@state pad2Smooth = 130;\r\n@state pad3Smooth = 164;\r\n@state counterHz = 330;\r\n@state counterEnv = 0;\r\n@state counterOsc = new phasor();\r\n@state extraPadL = new phasor();\r\n@state extraPadR = new phasor();\r\n@state subOsc = new phasor();\r\n@state brassOsc = new phasor();\r\n@state bellOsc = new phasor();\r\n@state swell = 0;\r\n@state breath = 0;\r\n@state smoothLead = 440;\r\n@state smoothBass = 55;\r\n@state drumGate = 0;\r\n@state delayL = new delay();\r\n@state delayR = new delay();\r\n@state hallA = new delay();\r\n@state hallB = new delay();\r\n@state hallC = new delay();\r\n@state hallD = new delay();\r\n@state chorusL = new delay();\r\n@state chorusR = new delay();\r\n@state gateDelay = new delay();\r\n@state echoL = 0;\r\n@state echoR = 0;\r\n@state rvA = 0;\r\n@state rvB = 0;\r\n@state rvC = 0;\r\n@state rvD = 0;\r\n@state clock = 1;\r\n@state tick = -1;\r\n@state bar = -1;\r\n@state sceneNow = 0;\r\n@state seedNow = 84;\r\n@state meter = 16;\r\n@state beatTempo = 100;\r\n@state running = 0;\r\n@state fade = 0;\r\n@state bassHz = 55;\r\n@state arpHz = 220;\r\n@state leadHz = 440;\r\n@state pad1Hz = 110;\r\n@state pad2Hz = 130.81;\r\n@state pad3Hz = 164.81;\r\n@state root = 45;\r\n@state chordRoot = 45;\r\n@state third = 3;\r\n@state bassEnv = 0;\r\n@state arpEnv = 0;\r\n@state leadEnv = 0;\r\n@state kickEnv = 0;\r\n@state snareEnv = 0;\r\n@state hatEnv = 0;\r\n@state tomEnv = 0;\r\n@state hitEnv = 0;\r\n@state padEnv = 0;\r\n@state bassFilter = 0;\r\n@state arpFilter = 0;\r\n@state padFilter = 0;\r\n@state oldNoise = 0;\r\n@state noiseLow = 0;\r\n@state prevLead = 0;\r\n@state prevPad = 0;\r\n@state pBass = new phasor();\r\n@state pArp = new phasor();\r\n@state pLead = new phasor();\r\n@state pLead2 = new phasor();\r\n@state p1 = new phasor();\r\n@state p2 = new phasor();\r\n@state p3 = new phasor();\r\n@state p4 = new phasor();\r\n@state p5 = new phasor();\r\n@state p6 = new phasor();\r\n@state kickOsc = new phasor();\r\n@state snareOsc = new phasor();\r\n@state tomOsc = new phasor();\r\n@state hitOsc = new phasor();\r\n@state hitOsc2 = new phasor();\r\n@state lfo = new phasor();\r\n@state hiss = new noise();\r\n\r\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\r\nfunction bmm_frac(x) { return x-floor(x); }\r\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\r\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\r\nfunction bmm_wave(p, color) {\r\n    let s = sin(p*6.28318530718);\r\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\r\n    return a*0.66;\r\n}\r\nfunction bmm_motif(i, seed) {\r\n    let q = floor(bmm_hash(seed*7+i*13)*7);\r\n    let nn = 0;\r\n    if (q == 1) nn = 2;\r\n    if (q == 2) nn = 3;\r\n    if (q == 3) nn = 5;\r\n    if (q == 4) nn = 7;\r\n    if (q == 5) nn = 8;\r\n    if (q == 6) nn = 10;\r\n    if (i == 0 || i == 7) nn = 0;\r\n    if (i == 3) nn = 7;\r\n    if (i == 4) nn = 12;\r\n    return nn;\r\n}\r\nfunction bmm_mod(x,y) { return x-floor(x/y)*y; }\r\nfunction bmm_voice(nn,last) {\r\n    let x = nn;\r\n    if (x-last > 6) x = x-12;\r\n    if (-6 > x-last) x = x+12;\r\n    return bmm_limit(x,45,84);\r\n}\r\nfunction bmm_harm(k,sc,ad) {\r\n    let sh = 0;\r\n    if (sc == 1 || sc == 4) {\r\n        if (k == 1) sh=3;\r\n        if (k == 2) sh=5;\r\n        if (k == 3) sh=8;\r\n        if (k == 4) sh=10;\r\n        if (k == 5) sh=1;\r\n        if (k == 6) sh=6;\r\n        if (k == 7) sh=7;\r\n    } else if (sc == 2 || sc == 6) {\r\n        if (k == 1) sh=1;\r\n        if (k == 2) sh=6;\r\n        if (k == 3) sh=3;\r\n        if (k == 4) sh=9;\r\n        if (k == 5) sh=4;\r\n        if (k == 6) sh=8;\r\n        if (k == 7) sh=11;\r\n    } else {\r\n        if (k == 1) sh=8;\r\n        if (k == 2) sh=3;\r\n        if (k == 3) sh=5;\r\n        if (k == 4) sh=10;\r\n        if (k == 5) sh=4;\r\n        if (k == 6) sh=9;\r\n        if (k == 7) sh=7;\r\n    }\r\n    if (0.35 > ad && (sh == 1 || sh == 4 || sh == 6 || sh == 9 || sh == 11)) sh=5;\r\n    return sh;\r\n}\r\n\r\nlet sr = samplerate();\r\nlet play = in1 > 0.5;\r\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\r\nlet tension = bmm_limit(in3,0,1);\r\nlet danger = bmm_limit(in4,0,1);\r\nlet cheese = bmm_limit(in5,0,1);\r\nlet complexity = bmm_limit(in6,0,1);\r\nlet darkness = bmm_limit(in7,0,1);\r\nlet era = bmm_limit((in8-1978)/12,0,1);\r\nlet seed = floor(bmm_limit(in9,1,9999));\r\nlet vol = bmm_limit(in10,0,1);\r\nlet development = bmm_limit(in11,0,1);\r\nlet harmony = bmm_limit(in12,0,1);\r\nlet scale = bmm_limit(in13,0,1);\r\nlet rhythm = bmm_limit(in14,0,1);\r\nlet dynamics = bmm_limit(in15,0,1);\r\nlet theme = bmm_limit(in16,0,1);\r\nlet space = bmm_limit(in17,0,1);\r\nlet mixbass = bmm_limit(in18,0,1);\r\nlet mixarp = bmm_limit(in19,0,1);\r\nlet mixlead = bmm_limit(in20,0,1);\r\nlet mixpad = bmm_limit(in21,0,1);\r\nlet mixdrums = bmm_limit(in22,0,1);\r\nlet mixfx = bmm_limit(in23,0,1);\r\nlet d = 1/sr;\r\n\r\n// Composer: persistent themes, scene-local form, slowly evolving harmony.\r\nif (play && running == 0) {\r\n    clock=1; tick=-1; bar=-1; cueBar=-1; meter=16;\r\n    sceneNow=requested; seedNow=seed; running=1;\r\n    bassEnv=0; arpEnv=0; leadEnv=0; counterEnv=0;\r\n    kickEnv=0; snareEnv=0; hatEnv=0; tomEnv=0; hitEnv=0;\r\n}\r\nif (!play) running=0;\r\nif (play) {\r\n    clock=clock+beatTempo*4*d/60;\r\n    if (clock >= 1) {\r\n        clock=clock-1; tick=tick+1;\r\n        if (tick >= meter || tick == 0) {\r\n            tick=0; bar=bar+1; cueBar=cueBar+1;\r\n            if (sceneNow != requested || seedNow != seed) {\r\n                cueBar=0; sceneNow=requested; seedNow=seed;\r\n            }\r\n            phrase=floor(cueBar/8);\r\n            let form=bmm_mod(cueBar,32);\r\n            let chapter=floor(cueBar/32);\r\n            let peak=0.2;\r\n            if (6 > form) peak=0.15+form*0.065;\r\n            else if (16 > form) peak=0.42+(form-6)*0.035;\r\n            else if (22 > form) peak=0.77+(form-16)*0.038;\r\n            else if (26 > form) peak=0.92-(form-22)*0.19;\r\n            else peak=0.22+(form-26)*0.075;\r\n            arc=0.45+(peak-0.45)*development;\r\n            let choice=bmm_hash(seedNow*9+phrase*47+sceneNow*17);\r\n            let bmmActionAtBar=sceneNow==1 || sceneNow==4 || sceneNow==7;\r\n            gateBass=bmm_limit((arc+0.14)*1.3,0,1);\r\n            gateArp=bmm_limit((arc-0.16)*1.6,0,1);\r\n            gateLead=bmm_limit((arc-0.1)*1.6,0,1);\r\n            gatePad=0.85;\r\n            gateDrum=bmm_limit((arc-0.26)*1.8,0,1);\r\n            gateFx=bmm_limit(arc*1.2,0,1);\r\n            if (bmmActionAtBar) { gateBass=max(0.32,gateBass); gateDrum=max(0.2,gateDrum); }\r\n            if (sceneNow==2 || sceneNow==6) {\r\n                gateBass=gateBass*0.55; gateArp=gateArp*0.42;\r\n                gateLead=gateLead*0.5; gateDrum=gateDrum*0.28;\r\n            }\r\n            if (sceneNow==3) { gateArp=gateArp*0.42; gateDrum=gateDrum*0.16; gateLead=max(0.35,gateLead); }\r\n            if (development>0.45) {\r\n                if (3 > form || (form>=23 && 26 > form)) { gateDrum=0; gateArp=0; gateLead=gateLead*0.2; }\r\n                if (0.22 > choice && 17 > form) gateLead=0;\r\n                if (choice>0.76 && 16 > form) gateBass=0;\r\n                if (choice>0.44 && 0.56 > choice) gatePad=0.22;\r\n            }\r\n            root=43+floor(bmm_hash(seedNow*1.31)*10);\r\n            if (chapter>0 && harmony>0.45) {\r\n                let modChoice=floor(bmm_hash(seedNow+chapter*71)*4);\r\n                if (modChoice==1) root=root+3;\r\n                if (modChoice==2) root=root+5;\r\n                if (modChoice==3) root=root-2;\r\n            }\r\n            meter=16;\r\n            if (complexity>0.65 && (sceneNow==4 || sceneNow==1 || sceneNow==6) && bmm_mod(cueBar,4)==2) meter=14;\r\n            if (complexity>0.87 && sceneNow==4 && bmm_mod(cueBar,4)==3) meter=20;\r\n            let hold=2;\r\n            if (sceneNow==2 || sceneNow==6) hold=4;\r\n            if (sceneNow==3) hold=2;\r\n            if (bmmActionAtBar && arc>0.64) hold=1;\r\n            if (form==0 || bmm_mod(cueBar,hold)==0 || bmm_mod(cueBar,8)==7) {\r\n                let k=floor(bmm_hash(seedNow*3+floor(cueBar/hold)*19+sceneNow*89)*8);\r\n                if (bmm_mod(cueBar,8)==0) k=0;\r\n                if (bmm_mod(cueBar,8)==7) k=7;\r\n                if (form==31) k=0;\r\n                let shift=bmm_harm(k,sceneNow,harmony);\r\n                chordRoot=root+shift;\r\n                third=3;\r\n                if (shift==3 || shift==8 || shift==10 || shift==7 || sceneNow==7 || sceneNow==5) third=4;\r\n                let fifth=7; let extension=10;\r\n                if (sceneNow==3 || sceneNow==5 || sceneNow==7) extension=14;\r\n                if (sceneNow==2 && harmony>0.45) { third=5; fifth=6; extension=13; }\r\n                if (sceneNow==6 && tension>0.55) { third=5; extension=13; }\r\n                if (sceneNow==7 && harmony>0.5 && k==0) extension=18;\r\n                if (0.3 > harmony) extension=12;\r\n                let voicing=chordRoot+12;\r\n                if (voicing>65) voicing=voicing-12;\r\n                pad1Hz=bmm_hz(voicing); pad2Hz=bmm_hz(voicing+third);\r\n                pad3Hz=bmm_hz(voicing+fifth); pad4Hz=bmm_hz(voicing+extension);\r\n            }\r\n            if (form==16 || form==22 || (bmmActionAtBar && bmm_mod(cueBar,8)==0)) hitEnv=0.7+0.3*danger;\r\n        }\r\n        let r=bmm_hash(seedNow*17+bar*31+tick*7);\r\n        let rr=bmm_hash(seedNow*33+bar*13+tick*41);\r\n        let six=bmm_mod(tick,4); let eighth=bmm_mod(tick,2);\r\n        let bmmActionCue=sceneNow==1 || sceneNow==4 || sceneNow==7;\r\n        let ambient=sceneNow==2 || sceneNow==6;\r\n        let localBar=bmm_mod(cueBar,4);\r\n        let bmmRhythmDrive=bmm_limit(rhythm*0.75+danger*0.25,0,1);\r\n        let bassNote=chordRoot;\r\n        if (ambient || (sceneNow==1 && 2 > localBar)) bassNote=root;\r\n        if (six==2 && complexity*0.45 > r) bassNote=bassNote+7;\r\n        if (six==3 && complexity*0.35 > rr) bassNote=bassNote+12;\r\n        let bassTrig=tick==0 || (bmmActionCue && eighth==0 && (six==0 || bmmRhythmDrive > r)) || (!ambient && tick==8);\r\n        if (bassTrig && gateBass>0.05) { bassHz=bmm_hz(bassNote-12); bassEnv=(0.55+0.4*r)*gateBass; }\r\n        let arpi=bmm_mod(tick+localBar,6);\r\n        let arpn=chordRoot+24;\r\n        if (arpi==1) arpn=arpn+third;\r\n        if (arpi==2) arpn=arpn+7;\r\n        if (arpi==3) arpn=arpn+12;\r\n        if (arpi==4) arpn=arpn+7;\r\n        if (arpi==5) arpn=arpn+third;\r\n        if (gateArp*(0.2+0.8*bmmRhythmDrive) > r && (eighth==0 || bmmActionCue)) { arpHz=bmm_hz(arpn); arpEnv=0.45+0.5*rr; }\r\n        let mi=bmm_mod(localBar*2+floor(tick/8),8);\r\n        if (bmmActionCue) mi=bmm_mod(localBar*4+floor(tick/4),8);\r\n        let variation=bmm_mod(phrase,6);\r\n        if (variation==2) mi=7-mi;\r\n        let m=bmm_motif(mi,seedNow);\r\n        if (variation==3) m=12-m;\r\n        if (variation==4) m=bmm_motif(mi,seedNow+137);\r\n        if (variation==5 && harmony>0.5) m=m+2;\r\n        if (ambient && harmony>0.5 && 0.3 > rr) m=m+1;\r\n        let leadTrig=tick==0 || tick==8;\r\n        if (bmmActionCue) leadTrig=six==0 || (tick==10 && complexity > rr);\r\n        if (ambient) leadTrig=tick==0 && localBar==1 || tick==11 && localBar==3;\r\n        if (sceneNow==3) leadTrig=tick==0 || tick==11;\r\n        if (leadTrig && gateLead*theme+0.05 > r && gateLead>0.05) {\r\n            leadHz=bmm_hz(root+24+m); leadEnv=0.55+0.45*rr;\r\n        }\r\n        if ((tick==6 || tick==14) && gateLead*theme*complexity > rr && phrase>0) {\r\n            counterHz=bmm_hz(chordRoot+19+bmm_motif(7-mi,seedNow+137)); counterEnv=0.6;\r\n        }\r\n        if (gateDrum>0.05) {\r\n            if (tick==0 || (bmmActionCue && (tick==7 || tick==10 || tick==12) && bmmRhythmDrive > r) || (six==0 && gateDrum*bmmRhythmDrive*0.6 > rr)) kickEnv=(0.7+0.25*r)*gateDrum;\r\n            if ((tick==4 || tick==12 || (meter==14 && tick==10)) && gateDrum*(0.6+0.4*bmmRhythmDrive) > rr) { snareEnv=0.85; drumGate=1; }\r\n            if ((eighth==0 || complexity>0.7) && gateDrum*bmmRhythmDrive > r) hatEnv=0.35+0.4*rr;\r\n            if (tick>=meter-4 && (localBar==3 || arc>0.85) && gateDrum > rr) tomEnv=0.65+0.25*r;\r\n        }\r\n    }\r\n}\r\n\r\n// Scene-dependent orchestration and tempo. All scenes share the seed-derived theme.\r\nlet bpm = 100; let bm = 0.8; let am = 0.65; let lm = 0.75; let pm = 0.8; let dm = 0.6;\r\nif (sceneNow == 1) { bpm=132; bm=1; am=1; lm=0.65; pm=0.42; dm=1; }\r\nif (sceneNow == 2) { bpm=68; bm=0.52; am=0.45; lm=0.4; pm=1; dm=0.15; }\r\nif (sceneNow == 3) { bpm=74; bm=0.32; am=0.25; lm=1; pm=1; dm=0.12; }\r\nif (sceneNow == 4) { bpm=144; bm=1; am=0.85; lm=1; pm=0.7; dm=1; }\r\nif (sceneNow == 5) { bpm=112; bm=0.8; am=0.62; lm=1; pm=0.85; dm=0.7; }\r\nif (sceneNow == 6) { bpm=82; bm=0.75; am=0.8; lm=0.35; pm=0.9; dm=0.28; }\r\nif (sceneNow == 7) { bpm=116; bm=0.9; am=0.8; lm=0.85; pm=0.75; dm=0.85; }\r\nlet desiredTempo=bpm*(0.82+0.36*danger)*(0.95+arc*0.1);\r\nbeatTempo=beatTempo+(desiredTempo-beatTempo)*min(1,d*2);\r\nlet expressive=1+(arc-0.5)*dynamics*0.8;\r\nlet amb=0;\r\nif (sceneNow==2 || sceneNow==6) amb=1;\r\nsmoothLead=smoothLead+(leadHz-smoothLead)*min(1,d*(35+danger*50));\r\nsmoothBass=smoothBass+(bassHz-smoothBass)*min(1,d*65);\r\npad1Smooth=pad1Smooth+(pad1Hz-pad1Smooth)*min(1,d*18);\r\npad2Smooth=pad2Smooth+(pad2Hz-pad2Smooth)*min(1,d*18);\r\npad3Smooth=pad3Smooth+(pad3Hz-pad3Smooth)*min(1,d*18);\r\npad4Smooth=pad4Smooth+(pad4Hz-pad4Smooth)*min(1,d*18);\r\nswell=swell+(gateFx-swell)*min(1,d*0.8);\r\nbreath=breath+(gatePad-breath)*min(1,d*1.4);\r\nlet wobble = sin(lfo.next(0.23+era*0.21)*6.28318530718);\r\nlet n = hiss.next();\r\nlet highNoise = (n-oldNoise)*0.5; oldNoise = n;\r\nnoiseLow = noiseLow+(n-noiseLow)*min(1,3600*d*6.2831853);\r\nlet bass = bmm_wave(pBass.next(smoothBass),0.65+era*0.3);\r\nbass=bass*0.78+0.22*sin(subOsc.next(smoothBass*0.5)*6.2831853);\r\nlet arpPhase=pArp.next(arpHz);\r\nlet arp=0.7*bmm_wave(arpPhase,0.3+era*0.5)+0.3*sin(arpPhase*6.2831853+era*sin(arpPhase*17.2));\r\nlet leadA = pLead.next(smoothLead*(1+wobble*0.003));\r\nlet leadB = pLead2.next(smoothLead*1.005);\r\nlet lead = 0.66*bmm_wave(leadA,0.65+cheese*0.3)+0.34*sin(leadB*6.2831853+era*1.7*sin(leadA*12.5663706));\r\nlet padL=(bmm_wave(p1.next(pad1Smooth*(1+wobble*0.0015)),0.5)+bmm_wave(p2.next(pad2Smooth),0.38)+bmm_wave(p3.next(pad3Smooth),0.4)+0.7*bmm_wave(extraPadL.next(pad4Smooth),0.22))/3.7;\r\nlet padR=(bmm_wave(p4.next(pad1Smooth*1.003),0.5)+bmm_wave(p5.next(pad2Smooth*0.997),0.38)+bmm_wave(p6.next(pad3Smooth*1.006),0.4)+0.7*bmm_wave(extraPadR.next(pad4Smooth*0.999),0.22))/3.7;\r\nlet brassPhase=brassOsc.next(pad1Smooth*0.5);\r\nlet brass=bmm_wave(brassPhase,0.9)*swell*swell;\r\nlet bellPhase=bellOsc.next(counterHz);\r\nlet counter=sin(counterOsc.next(counterHz)*6.2831853+1.8*sin(bellPhase*13.7))*counterEnv;\r\nbassFilter = bassFilter+(bass-bassFilter)*min(1,(140+1800*(1-darkness)+900*bassEnv)*d*6.2831853);\r\narpFilter = arpFilter+(arp-arpFilter)*min(1,(400+4200*(1-darkness))*d*6.2831853);\r\npadFilter = padFilter+((padL+padR)*0.5-padFilter)*min(1,(180+1500*(1-darkness))*d*6.2831853);\r\nlet kick = sin(kickOsc.next(42+105*kickEnv*kickEnv)*6.28318530718)*kickEnv*kickEnv;\r\nlet snare = (noiseLow*0.66+sin(snareOsc.next(165+65*snareEnv)*6.28318530718)*0.34)*snareEnv;\r\nlet hat = highNoise*hatEnv;\r\nlet tom = sin(tomOsc.next(75+150*tomEnv)*6.28318530718)*tomEnv;\r\nlet impact = (sin(hitOsc.next(chordRoot*3)*6.28318530718)+0.45*sin(hitOsc2.next(chordRoot*4.25)*6.28318530718))*hitEnv*hitEnv;\r\nlet leadSig=lead*leadEnv*lm*0.14*mixlead*theme;\r\nlet bassSig=bassFilter*bassEnv*bm*0.3*mixbass;\r\nlet arpSig=arpFilter*arpEnv*am*(0.075+complexity*0.07)*mixarp;\r\nlet drumSig=dm*(kick*0.29+snare*0.17+hat*0.06+tom*0.23)*mixdrums;\r\nlet gatedSnare=gateDelay.next(snare*dm*mixdrums,sr*0.065)*drumGate*cheese*0.11;\r\nlet drone=(padFilter*0.65+noiseLow*0.035)*pm*padEnv*darkness*(0.08+amb*0.16)*mixpad;\r\nlet pads=pm*padEnv*breath*(0.19+scale*0.09)*mixpad;\r\nlet fx=(impact*0.22+brass*scale*0.09)*mixfx*gateFx;\r\nlet csig=counter*theme*mixlead*0.08;\r\nlet chL=chorusL.next(padL*pads,sr*(0.016+wobble*0.003));\r\nlet chR=chorusR.next(padR*pads,sr*(0.021-wobble*0.003));\r\nlet dryL=(bassSig+leadSig+arpSig*0.8+drumSig+gatedSnare+padL*pads+chR*0.35+drone+fx+csig*0.5)*expressive;\r\nlet dryR=(bassSig+leadSig*0.94+arpSig+drumSig+gatedSnare+padR*pads+chL*0.35+drone+fx*0.85+csig)*expressive;\r\n// Cross-feedback tape echoes and four decorrelated hall taps.\r\nechoL=delayL.next((leadSig+arpSig*0.6+csig+echoR*0.29)*fade,sr*(0.29+wobble*0.002));\r\nechoR=delayR.next((leadSig*0.8+csig+echoL*0.31)*fade,sr*(0.43-wobble*0.003));\r\nrvA=hallA.next((dryL*0.34+rvB*0.52+rvD*0.13)*fade,sr*0.071);\r\nrvB=hallB.next((dryR*0.34+rvA*0.48-rvC*0.14)*fade,sr*0.113);\r\nrvC=hallC.next((dryL*0.25+rvD*0.52-rvA*0.12)*fade,sr*0.163);\r\nrvD=hallD.next((dryR*0.25+rvC*0.48+rvB*0.13)*fade,sr*0.197);\r\nlet left=dryL+space*(echoL*0.6+(rvA+rvC)*0.62);\r\nlet right=dryR+space*(echoR*0.6+(rvB+rvD)*0.62);\r\ncounterEnv=counterEnv*max(0,1-d*2.4);\r\ndrumGate=drumGate*max(0,1-d*4);\r\n// Exponential envelopes and fade; bounded soft clip for safe headroom.\r\nbassEnv = bassEnv*max(0,1-d*(2.2+8*tension));\r\narpEnv = arpEnv*max(0,1-d*(4+13*tension));\r\nleadEnv = leadEnv*max(0,1-d*(0.65+3.5*danger));\r\nkickEnv = kickEnv*max(0,1-d*12);\r\nsnareEnv = snareEnv*max(0,1-d*(9-4*cheese));\r\nhatEnv = hatEnv*max(0,1-d*32);\r\ntomEnv = tomEnv*max(0,1-d*7);\r\nhitEnv = hitEnv*max(0,1-d*3);\r\nlet target = 0;\r\nif (play) target = 1;\r\npadEnv = padEnv+(target-padEnv)*min(1,d*2);\r\nfade = fade+(target-fade)*min(1,d*18);\r\nout1 = (left/(1+abs(left)))*fade*vol;\r\nout2 = (right/(1+abs(right)))*fade*vol;\r\n",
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
                    810,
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
                    810,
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
              },
              {
                "box": {
                  "id": "obj-20",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param development 0.78 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 20,
                  "rnbo_uniqueid": "development",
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
                  "id": "obj-21",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param harmony 0.62 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 21,
                  "rnbo_uniqueid": "harmony",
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
                  "id": "obj-22",
                  "maxclass": "newobj",
                  "patching_rect": [
                    485,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param scale 0.7 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 22,
                  "rnbo_uniqueid": "scale",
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
                  "id": "obj-23",
                  "maxclass": "newobj",
                  "patching_rect": [
                    715,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param rhythm 0.45 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 23,
                  "rnbo_uniqueid": "rhythm",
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
                  "id": "obj-24",
                  "maxclass": "newobj",
                  "patching_rect": [
                    945,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param dynamics 0.8 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 24,
                  "rnbo_uniqueid": "dynamics",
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
                  "id": "obj-25",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1175,
                    115,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param theme 0.65 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 25,
                  "rnbo_uniqueid": "theme",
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
                  "id": "obj-26",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param space 0.72 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 26,
                  "rnbo_uniqueid": "space",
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
                  "id": "obj-27",
                  "maxclass": "newobj",
                  "patching_rect": [
                    255,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixbass 0.8 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 27,
                  "rnbo_uniqueid": "mixbass",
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
                  "id": "obj-28",
                  "maxclass": "newobj",
                  "patching_rect": [
                    485,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixarp 0.75 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 28,
                  "rnbo_uniqueid": "mixarp",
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
                  "id": "obj-29",
                  "maxclass": "newobj",
                  "patching_rect": [
                    715,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixlead 0.8 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 29,
                  "rnbo_uniqueid": "mixlead",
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
                  "id": "obj-30",
                  "maxclass": "newobj",
                  "patching_rect": [
                    945,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixpad 0.85 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 30,
                  "rnbo_uniqueid": "mixpad",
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
                  "id": "obj-31",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1175,
                    161,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixdrums 0.75 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 31,
                  "rnbo_uniqueid": "mixdrums",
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
                  "id": "obj-32",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    207,
                    215,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param mixfx 0.75 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 32,
                  "rnbo_uniqueid": "mixfx",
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
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    10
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
                    "obj-11",
                    11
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
                    "obj-11",
                    12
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
                    "obj-11",
                    13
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
                    "obj-11",
                    14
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
                    "obj-11",
                    15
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
                    "obj-11",
                    16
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
                    "obj-11",
                    17
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-28",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    18
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-29",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    19
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-30",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    20
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-31",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    21
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-32",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    22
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
      },
      {
        "box": {
          "id": "obj-80",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            700,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "development",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-81",
          "maxclass": "attrui",
          "patching_rect": [
            293,
            700,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "harmony",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-82",
          "maxclass": "attrui",
          "patching_rect": [
            558,
            700,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "scale",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-83",
          "maxclass": "attrui",
          "patching_rect": [
            823,
            700,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "rhythm",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-84",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            732,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "dynamics",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-85",
          "maxclass": "attrui",
          "patching_rect": [
            293,
            732,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "theme",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-86",
          "maxclass": "attrui",
          "patching_rect": [
            558,
            732,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "space",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-87",
          "maxclass": "attrui",
          "patching_rect": [
            823,
            732,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixbass",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-88",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            764,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixarp",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-89",
          "maxclass": "attrui",
          "patching_rect": [
            293,
            764,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixlead",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-90",
          "maxclass": "attrui",
          "patching_rect": [
            558,
            764,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixpad",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-91",
          "maxclass": "attrui",
          "patching_rect": [
            823,
            764,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixdrums",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-92",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            796,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "mixfx",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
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
      },
      {
        "patchline": {
          "source": [
            "obj-80",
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
            "obj-81",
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
            "obj-82",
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
            "obj-83",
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
            "obj-84",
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
            "obj-85",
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
            "obj-86",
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
            "obj-87",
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
            "obj-88",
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
            "obj-89",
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
            "obj-90",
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
            "obj-91",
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
            "obj-92",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      }
    ]
  }
}