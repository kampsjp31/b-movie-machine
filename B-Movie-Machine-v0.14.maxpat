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
      1100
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
          "text": "MAIN THEME / RNBO v0.14",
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
          "text": "1. Audio on. 2. PLAY. 3. Choose scene. Change seed for a new musical world."
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "newobj",
          "patching_rect": [
            30,
            490,
            600,
            24
          ],
          "numinlets": 1,
          "numoutlets": 33,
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
              1600,
              1120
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
                    365,
                    1450,
                    500
                  ],
                  "numinlets": 33,
                  "numoutlets": 32,
                  "code": "// B-Movie Machine v0.14 | autonomous stereo score engine\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\n// Ten independently scheduled additional parts.\n@state suspenseKind12 = 0;\n@state suspenseDrone12 = 0;\n@state suspensePhase12 = new phasor();\n@state suspenseOver12 = new phasor();\n@state suspenseBeat12 = new phasor();\n@state suspenseShadeA12 = new phasor();\n@state suspenseShadeB12 = new phasor();\n@state orchCapacity = 0;\n@state orchRotation = 0;\n@state orchThemeNote = 60;\n@state orchNoteHarmony = 60;\n@state orchHoldHarmony = 0;\n@state orchLevelHarmony = 0;\n@state orchOscHarmony = new phasor();\n@state orchNoteSub = 60;\n@state orchHoldSub = 0;\n@state orchLevelSub = 0;\n@state orchOscSub = new phasor();\n@state orchNoteArpTwo = 60;\n@state orchHoldArpTwo = 0;\n@state orchLevelArpTwo = 0;\n@state orchOscArpTwo = new phasor();\n@state orchNoteKeys = 60;\n@state orchHoldKeys = 0;\n@state orchLevelKeys = 0;\n@state orchOscKeys = new phasor();\n@state orchNoteHigh = 60;\n@state orchHoldHigh = 0;\n@state orchLevelHigh = 0;\n@state orchOscHigh = new phasor();\n@state orchNoteLow = 60;\n@state orchHoldLow = 0;\n@state orchLevelLow = 0;\n@state orchOscLow = new phasor();\n@state orchNoteStabs = 60;\n@state orchHoldStabs = 0;\n@state orchLevelStabs = 0;\n@state orchOscStabs = new phasor();\n@state orchNoteBrass = 60;\n@state orchHoldBrass = 0;\n@state orchLevelBrass = 0;\n@state orchOscBrass = new phasor();\n@state orchNoteMallet = 60;\n@state orchHoldMallet = 0;\n@state orchLevelMallet = 0;\n@state orchOscMallet = new phasor();\n@state orchNoteAux = 60;\n@state orchHoldAux = 0;\n@state orchLevelAux = 0;\n@state orchOscAux = new phasor();\n@state bridgeStage = 0;\n@state bridgeAge = 0;\n@state bridgeLength = 12;\n@state bridgeTo = 0;\n@state bridgeTempo = 90;\n@state bridgeBoundary = 0;\n@state bridgePivot = 0;\n@state bridgeEnergy = 0;\n@state quietColor = 0;\n@state quietAnchor = 0;\n@state quietStage = 0;\n@state formCode = 0;\n@state formPart = 0;\n@state bmmSectionBar = 0;\n@state partLength = 4;\n@state formBlock = 0;\n@state formCycle = 0;\n@state sectionChord = -1;\n@state cueFamily = 0;\n@state cuePace = 0;\n@state cadenceHold = 0;\n@state melodyHold = 0;\n@state melodyOn = 0;\n@state melodicArp = 0;\n@state melodyGate = 0;\n@state styleCode = 0;\n@state harmonicFamily = 0;\n@state harmonicPace = 0;\n@state phraseShape = 0;\n@state chordGate = 0;\n@state chordGateSmooth = 0;\n@state arpRes = new delay();\n@state leadRes = new delay();\n@state arpFeedback = 0;\n@state leadFeedback = 0;\n@state arpExcite = 0;\n@state leadExcite = 0;\n@state arpModOsc = new phasor();\n@state leadMetalOsc = new phasor();\n@state bassDC = 0;\n@state leadDC = 0;\n@state arpDC = 0;\n@state chordDCL = 0;\n@state chordDCR = 0;\n@state ensemble = 0;\n@state kit = 0;\n@state bassModel = 0;\n@state leadModel = 0;\n@state arpModel = 0;\n@state chordModel = 0;\n@state chordCount = -1;\n@state chordHit = 0;\n@state chordAtk = 0;\n@state kickBody = 0;\n@state kickClick = 0;\n@state kickPhase = 0;\n@state snareBody = 0;\n@state snarePhase = 0;\n@state snareBuzz = 0;\n@state hatOpen = 0;\n@state clapEnv = 0;\n@state tomPhase = 0;\n@state drumNoise = 0;\n@state drumLow = 0;\n@state drumHigh = 0;\n@state hatP1 = new phasor();\n@state hatP2 = new phasor();\n@state hatP3 = new phasor();\n@state hatP4 = new phasor();\n@state hatP5 = new phasor();\n@state chordNoise = 0;\n@state filmKind = 0;\n@state filmScale = 0;\n@state filmKey = 0;\n@state filmMeter = 16;\n@state dnaA = 0.5;\n@state dnaB = 0.5;\n@state dnaC = 0.5;\n@state dnaD = 0.5;\n@state dnaE = 0.5;\n@state dnaF = 0.5;\n@state filmEra = -1;\n@state filmNumber = -1;\n@state evt = 0;\n@state cueTime = 0;\n@state phraseCount = 0;\n@state nextAlien = 0;\n@state nextSuspense = 0;\n@state nextLove = 0;\n@state harmonyAge = 0;\n@state harmonyLength = 2;\n@state motifMemory = 0;\n@state motifLast = 0;\n@state motifAccent = 0;\n@state motifCursor = 0;\n@state lastMelody = 60;\n@state lastCounter = 67;\n@state chordStep = 0;\n@state chordMode = 0;\n@state fifthSize = 7;\n@state extSize = 12;\n@state padTarget1 = 55;\n@state padTarget2 = 60;\n@state padTarget3 = 64;\n@state padTarget4 = 67;\n@state leadAttack = 0;\n@state bassAttack = 0;\n@state counterAttack = 0;\n@state arpAttack = 0;\n@state lowTexture = 0;\n@state textureEnv = 0;\n@state textureHz = 80;\n@state textureOsc = new phasor();\n@state textureOscB = new phasor();\n@state driftOsc = new phasor();\n@state bassOscB = new phasor();\n@state leadFilter = 0;\n@state padLowL = 0;\n@state padLowR = 0;\n@state reverbToneL = 0;\n@state reverbToneR = 0;\n@state cueBar = -1;\n@state phrase = 0;\n@state arc = 0.25;\n@state gateBass = 0;\n@state gateArp = 0;\n@state gateLead = 0;\n@state gatePad = 0;\n@state gateDrum = 0;\n@state gateFx = 0;\n@state pad4Hz = 196;\n@state pad4Smooth = 196;\n@state pad1Smooth = 110;\n@state pad2Smooth = 130;\n@state pad3Smooth = 164;\n@state counterHz = 330;\n@state counterEnv = 0;\n@state counterOsc = new phasor();\n@state extraPadL = new phasor();\n@state extraPadR = new phasor();\n@state subOsc = new phasor();\n@state brassOsc = new phasor();\n@state bellOsc = new phasor();\n@state swell = 0;\n@state breath = 0;\n@state smoothLead = 440;\n@state smoothBass = 55;\n@state drumGate = 0;\n@state delayL = new delay();\n@state delayR = new delay();\n@state hallA = new delay();\n@state hallB = new delay();\n@state hallC = new delay();\n@state hallD = new delay();\n@state chorusL = new delay();\n@state chorusR = new delay();\n@state gateDelay = new delay();\n@state echoL = 0;\n@state echoR = 0;\n@state rvA = 0;\n@state rvB = 0;\n@state rvC = 0;\n@state rvD = 0;\n@state clock = 1;\n@state tick = -1;\n@state bar = -1;\n@state sceneNow = 0;\n@state seedNow = 84;\n@state meter = 16;\n@state beatTempo = 100;\n@state running = 0;\n@state fade = 0;\n@state bassHz = 55;\n@state arpHz = 220;\n@state leadHz = 440;\n@state pad1Hz = 110;\n@state pad2Hz = 130.81;\n@state pad3Hz = 164.81;\n@state root = 45;\n@state chordRoot = 45;\n@state third = 3;\n@state bassEnv = 0;\n@state arpEnv = 0;\n@state leadEnv = 0;\n@state kickEnv = 0;\n@state snareEnv = 0;\n@state hatEnv = 0;\n@state tomEnv = 0;\n@state hitEnv = 0;\n@state padEnv = 0;\n@state bassFilter = 0;\n@state arpFilter = 0;\n@state padFilter = 0;\n@state oldNoise = 0;\n@state noiseLow = 0;\n@state prevLead = 0;\n@state prevPad = 0;\n@state pBass = new phasor();\n@state pArp = new phasor();\n@state pLead = new phasor();\n@state pLead2 = new phasor();\n@state p1 = new phasor();\n@state p2 = new phasor();\n@state p3 = new phasor();\n@state p4 = new phasor();\n@state p5 = new phasor();\n@state p6 = new phasor();\n@state kickOsc = new phasor();\n@state snareOsc = new phasor();\n@state tomOsc = new phasor();\n@state hitOsc = new phasor();\n@state hitOsc2 = new phasor();\n@state lfo = new phasor();\n@state hiss = new noise();\n\n// Roster order is a deterministic permutation of ten layer roles.\n// Suspense uses a stable pedal with four families of slowly shifting upper\n// structures. The pulse is a repeated cell, not independent random pitches.\n// An eight-bar film theme, harmonized with a recurring progression.\n// The title and credits share its rhythm, scale-degree cell and cadences.\n// A: I IV vi V | I IV V I. B: vi iii IV V | vi IV ii V.\nfunction bmm_titleStep13(p,kind,contrast) {\n    let n = 0;\n    if (p == 1 || p == 5) n = 3;\n    if (p == 2) n = 5;\n    if (p == 3 || p == 6) n = 4;\n    if (contrast == 1) {\n        n = 5;\n        if (p == 1) n = 2;\n        if (p == 2 || p == 5) n = 3;\n        if (p == 3 || p == 7) n = 4;\n        if (p == 6) n = 1;\n    }\n    return n;\n}\nfunction bmm_cell14(kind,k) {\n    let n = 2;\n    if (k == 1) n = 3;\n    if (k == 2) n = 4;\n    if (kind == 1 && k != 2) n = 4;\n    if (kind == 1 && k == 2) n = 2;\n    if (kind == 2) n = 4-k;\n    if (kind == 3 && k == 0) n = 0;\n    if (kind == 3 && k == 1) n = 2;\n    return n;\n}\nfunction bmm_line14(p,k,contrast) {\n    let n = 0;\n    if (contrast == 0 && p == 0) { n = 2; if (k == 1) n = 3; if (k == 2) n = 4; if (k == 3) n = 5; }\n    if (contrast == 0 && p == 1) { n = 5; if (k == 1) n = 4; if (k == 2) n = 3; if (k == 3) n = 2; }\n    if (contrast == 0 && p == 2) { n = 2; if (k == 1) n = 1; if (k == 2) n = 0; if (k == 3) n = 2; }\n    if (contrast == 0 && p == 3) { n = 1; if (k == 1) n = 4; if (k == 2) n = 4; if (k == 3) n = 4; }\n    if (contrast == 0 && p == 4) { n = 2; if (k == 1) n = 3; if (k == 2) n = 4; if (k == 3) n = 6; }\n    if (contrast == 0 && p == 5) { n = 7; if (k == 1) n = 6; if (k == 2) n = 5; if (k == 3) n = 3; }\n    if (contrast == 0 && p == 6) { n = 4; if (k == 1) n = 3; if (k == 2) n = 1; if (k == 3) n = 6; }\n    if (contrast == 0 && p == 7) { n = 0; if (k == 1) n = 0; if (k == 2) n = 0; if (k == 3) n = 0; }\n    if (contrast == 1 && p == 0) { n = 5; if (k == 1) n = 6; if (k == 2) n = 7; if (k == 3) n = 5; }\n    if (contrast == 1 && p == 1) { n = 6; if (k == 1) n = 5; if (k == 2) n = 4; if (k == 3) n = 2; }\n    if (contrast == 1 && p == 2) { n = 3; if (k == 1) n = 4; if (k == 2) n = 5; if (k == 3) n = 7; }\n    if (contrast == 1 && p == 3) { n = 8; if (k == 1) n = 6; if (k == 2) n = 4; if (k == 3) n = 4; }\n    if (contrast == 1 && p == 4) { n = 5; if (k == 1) n = 4; if (k == 2) n = 2; if (k == 3) n = 0; }\n    if (contrast == 1 && p == 5) { n = 3; if (k == 1) n = 2; if (k == 2) n = 0; if (k == 3) n = 3; }\n    if (contrast == 1 && p == 6) { n = 1; if (k == 1) n = 2; if (k == 2) n = 3; if (k == 3) n = 5; }\n    if (contrast == 1 && p == 7) { n = 4; if (k == 1) n = 4; if (k == 2) n = 4; if (k == 3) n = 4; }\n    return n;\n}\n// Three battle languages. All use a minor tonic, tension on the\n// predominant/dominant, a compressed rally, and a major victory arrival.\nfunction bmm_battleRoot13(kind,part,pos) {\n    let p = bmm_mod(pos,4);\n    let n = 0;\n    if (part == 0) { if (p == 2) n = 5; if (p == 3) n = 7; }\n    if (part == 1) { if (p == 1) n = 8; if (p == 2) n = 5; if (p == 3) n = 7; }\n    if (part == 2) {\n        n = 1; if (p == 1) n = 6; if (p == 2) n = 5; if (p == 3) n = 7;\n        if (kind == 1 && p == 1) n = 3;\n        if (kind == 2 && p == 2) n = 8;\n    }\n    if (part == 3) { n = 0; if (p == 1) n = 8; if (p == 2 || p == 3) n = 7; }\n    if (part == 4) { n = 0; if (p == 0) n = 7; }\n    return n;\n}\nfunction bmm_susPulse12(kind,pos,part,tense) {\n    let p = bmm_mod(pos,8);\n    let n = 0;\n    if (kind == 1) { if (p == 3 || p == 6) n = 7; if (p == 7 && part == 2) n = 1; }\n    if (kind == 2) { if (p == 2 || p == 5) n = 1; if (p == 7) n = 6; }\n    if (kind == 3) { if (p == 3 || p == 7) n = 12; if (p == 5 && part == 2) n = 6; }\n    if (kind == 0 && part == 2 && p == 7 && tense > 0.5) n = 1;\n    return n;\n}\n// Chord-aware tonal phrases for conventional film scores. The four\n// progressions are seeded; A returns, B moves to a contrasting region.\nfunction bmm_tonalStep12(idx,variant,part,sc) {\n    let p = bmm_mod(idx,8);\n    let v = 0;\n    if (variant == 0) { if (p == 1 || p == 5) v = 5; if (p == 2 || p == 4) v = 3; if (p == 3 || p == 6) v = 4; }\n    if (variant == 1) { if (p == 1 || p == 5) v = 3; if (p == 2 || p == 4) v = 5; if (p == 3 || p == 6) v = 4; }\n    if (variant == 2) { if (p == 1) v = 6; if (p == 2 || p == 5) v = 3; if (p == 3) v = 5; if (p == 4) v = 1; if (p == 6) v = 4; }\n    if (variant == 3) { if (p == 1 || p == 4) v = 2; if (p == 2) v = 5; if (p == 3 || p == 5) v = 3; if (p == 6) v = 4; }\n    if (sc == 1) { if (p == 1 || p == 3 || p == 5) v = 0; if (p == 6) v = 4; }\n    if (part == 2) { if (p == 0 || p == 4) v = 5; if (p == 1 || p == 5) v = 3; if (p == 2) v = 1; if (p == 3 || p == 6) v = 4; if (p == 7) v = 0; }\n    if (part == 3) { v = 3; if (p == 0 || p == 4) v = 5; if (p == 3 || p == 7) v = 4; }\n    if (part == 4) { v = 0; if (p == 0) v = 4; }\n    return v;\n}\nfunction bmm_phrase12(ss,sc,part,barpos,slot) {\n    let shape = floor(bmm_gene(ss+sc*7919,1231)*4);\n    let b = bmm_mod(barpos,4);\n    let n = 0;\n    if (shape == 0) { n = 0; if (slot == 1) n = 1; if (slot == 2) n = 2; if (slot == 3) n = 4; }\n    if (shape == 1) { n = 4; if (slot == 1) n = 3; if (slot == 2) n = 2; if (slot == 3) n = 0; }\n    if (shape == 2) { n = 0; if (slot == 1) n = 4; if (slot == 2) n = 3; if (slot == 3) n = 2; }\n    if (shape == 3) { n = 2; if (slot == 1) n = 1; if (slot == 2) n = 0; if (slot == 3) n = 2; }\n    if (b == 1 && slot >= 2) n = n-1;\n    if (b == 2) n = n+2;\n    if (b == 3) { n = 2-slot; if (slot == 3) n = 0; }\n    if (part == 2 && b != 3) n = n+2;\n    if (part == 3 && b != 3) n = 4-n;\n    return n;\n}\nfunction bmm_rank11(role,rotation) { return bmm_mod(role*3+rotation,10); }\n// Pack two 12-bit voice tokens into a single exact float32 integer.\n// MIDI pitch 7 bits, envelope 4 bits, one-sample attack flag 1 bit.\nfunction bmm_pack11(pitch,amp,attack) {\n    return floor(bmm_limit(pitch,0,127)+0.5)+128*floor(bmm_limit(amp,0,1)*15+0.5)+2048*attack;\n}\nfunction bmm_tone11(cr,th,fi,ex,idx) {\n    let r = cr;\n    let pos = bmm_mod(idx,4);\n    if (pos == 1) r = cr+th;\n    if (pos == 2) r = cr+fi;\n    if (pos == 3) r = cr+ex;\n    return r;\n}\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\nfunction bmm_frac(x) { return x-floor(x); }\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\nfunction bmm_wave(p, color) {\n    let s = sin(p*6.28318530718);\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\n    return a*0.66;\n}\nfunction bmm_motif(i, seed) {\n    let q = floor(bmm_hash(seed*7+i*13)*7);\n    let nn = 0;\n    if (q == 1) nn = 2;\n    if (q == 2) nn = 3;\n    if (q == 3) nn = 5;\n    if (q == 4) nn = 7;\n    if (q == 5) nn = 8;\n    if (q == 6) nn = 10;\n    if (i == 0 || i == 7) nn = 0;\n    if (i == 3) nn = 7;\n    if (i == 4) nn = 12;\n    return nn;\n}\nfunction bmm_mod(x,y) { return x-floor(x/y)*y; }\nfunction bmm_voice(nn,last) {\n    let x = nn;\n    if (x-last > 6) x = x-12;\n    if (-6 > x-last) x = x+12;\n    return bmm_limit(x,45,84);\n}\nfunction bmm_harm(k,sc,ad) {\n    let sh = 0;\n    if (sc == 1 || sc == 4) {\n        if (k == 1) sh = 3;\n        if (k == 2) sh = 5;\n        if (k == 3) sh = 8;\n        if (k == 4) sh = 10;\n        if (k == 5) sh = 1;\n        if (k == 6) sh = 6;\n        if (k == 7) sh = 7;\n    } else if (sc == 2 || sc == 6) {\n        if (k == 1) sh = 1;\n        if (k == 2) sh = 6;\n        if (k == 3) sh = 3;\n        if (k == 4) sh = 9;\n        if (k == 5) sh = 4;\n        if (k == 6) sh = 8;\n        if (k == 7) sh = 11;\n    } else {\n        if (k == 1) sh = 8;\n        if (k == 2) sh = 3;\n        if (k == 3) sh = 5;\n        if (k == 4) sh = 10;\n        if (k == 5) sh = 4;\n        if (k == 6) sh = 9;\n        if (k == 7) sh = 7;\n    }\n    if (0.35 > ad && (sh == 1 || sh == 4 || sh == 6 || sh == 9 || sh == 11)) sh = 5;\n    return sh;\n}\n\n// Shared genetic grammar. Hashes deliberately use a small integer modulus;\n// the browser uses exactly the same arithmetic to describe each film.\nfunction bmm_gene(ss,ii) {\n    let z = bmm_mod(ss*73+ii*7919+1543,65521);\n    z = bmm_mod(z*127+31*bmm_mod(z,251)+17,65521);\n    z = bmm_mod(z*113+19*bmm_mod(z,127)+23,65521);\n    return z/65521;\n}\nfunction bmm_degree(nn,mode) {\n    let oct = floor(nn/7); let dd = bmm_mod(nn,7);\n    let st = 0;\n    if (mode == 0) {\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\n        if (dd == 4) st = 7; if (dd == 5) st = 8; if (dd == 6) st = 10;\n    }\n    if (mode == 1) {\n        if (dd == 1) st = 2; if (dd == 2) st = 4; if (dd == 3) st = 5;\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 11;\n    }\n    if (mode == 2) {\n        if (dd == 1) st = 1; if (dd == 2) st = 3; if (dd == 3) st = 5;\n        if (dd == 4) st = 7; if (dd == 5) st = 8; if (dd == 6) st = 10;\n    }\n    if (mode == 3) {\n        if (dd == 1) st = 2; if (dd == 2) st = 4; if (dd == 3) st = 6;\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 11;\n    }\n    if (mode == 4) {\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\n        if (dd == 4) st = 6; if (dd == 5) st = 8; if (dd == 6) st = 9;\n    }\n    if (mode == 5) {\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 10;\n    }\n    return oct*12+st;\n}\nfunction bmm_themeDegree(idx,ss) {\n    let ii = bmm_mod(idx,8);\n    let nn = floor(bmm_gene(ss,20+ii)*7)-2;\n    if (ii == 0) nn = 0;\n    if (ii == 3) nn = 4;\n    if (ii == 4) nn = 5;\n    if (ii == 7) nn = 0;\n    return nn;\n}\nfunction bmm_timbre(ph,modph,typ,bright,shape) {\n    let sine = sin(ph*6.2831853);\n    let y = sine;\n    if (typ == 0) y = bmm_wave(ph,bright);\n    if (typ == 1) y = sin(ph*6.2831853+(0.5+shape*4)*sin(modph*6.2831853));\n    if (typ == 2) {\n        let pw = 0.16+0.64*shape;\n        let p = bmm_frac(ph+pw);\n        y = (ph-p+pw-0.5)*1.2;\n        y = y*bright+sine*(1-bright);\n    }\n    if (typ == 3) y = sine*(0.55+0.45*sin(modph*6.2831853));\n    if (typ == 4) y = 0.7*sine+0.22*sin(ph*18.8495559)+0.08*sin(ph*31.4159265);\n    if (typ == 5) y = 0.72*sin(ph*6.2831853+1.7*sin(modph*6.2831853))+0.28*sin(ph*14.77);\n    return y*0.85;\n}\nfunction bmm_fit(nn,previous,lo,hi) {\n    let n2 = nn;\n    if (n2-previous > 7) n2 = n2-12;\n    if (previous-n2 > 7) n2 = n2+12;\n    if (lo > n2) n2 = n2+12;\n    if (n2 > hi) n2 = n2-12;\n    return bmm_limit(n2,lo,hi);\n}\n\n// A film has a fixed ensemble, not a permanent drone or a mandatory drum kit.\n// Mask codes: 0 full, 1 no sustained bed, 2 no lead, 3 no drums,\n// 4 chamber/no arp/no drums, 5 rhythm section/no lead/no bed,\n// 6 keyboards/no bass/no drums, 7 lead and chords/no arp.\nfunction bmm_has(mask,role) {\n    let yes = 1;\n    if (role == 0 && mask == 6) yes = 0;\n    if (role == 1 && (mask == 4 || mask == 7)) yes = 0;\n    if (role == 2 && (mask == 2 || mask == 5)) yes = 0;\n    if (role == 3 && (mask == 1 || mask == 5)) yes = 0;\n    if (role == 4 && (mask == 3 || mask == 4 || mask == 6)) yes = 0;\n    return yes;\n}\n// Style is an independent seeded dimension of the film genome.\nfunction bmm_styleProg(ss,sc,idx,style,tonal) {\n    let pos = bmm_mod(idx,8);\n    let variant = floor(bmm_gene(ss,145+sc)*3);\n    let pick = 0;\n    if (style == 0) { pick = bmm_mod(pos,4); if (pick == 1) pick = 5; else if (pick == 2) pick = 2; else if (pick == 3) pick = 6; }\n    if (style == 1) { pick = bmm_mod(pos,4); if (pick == 1) pick = 3; else if (pick == 2) pick = 5; else if (pick == 3) pick = 4; }\n    if (style == 2) { pick = 0; if (pos == 2 || pos == 3) pick = 3; if (pos == 6 || pos == 7) pick = 4; }\n    if (style == 3) { pick = bmm_mod(pos*2,7); if (pos == 7) pick = 4; }\n    if (style == 4) { pick = 0; if (pos == 3 || pos == 6) pick = 1; if (pos == 7) pick = 4; }\n    if (style == 5) { pick = 0; if (pos == 4 || pos == 5) pick = 5; if (pos == 6 || pos == 7) pick = 3; }\n    if (style == 6) { pick = 0; if (pos == 2 || pos == 5) pick = 1; if (pos == 3 || pos == 7) pick = 4; }\n    if (style == 7) { pick = bmm_mod(pos*3,7); if (pos == 6) pick = 1; if (pos == 7) pick = 4; }\n    if (pos != 0 && pos != 7 && variant == 1) pick = bmm_mod(pick+2,7);\n    if (pos != 0 && variant == 2 && bmm_gene(ss,162+sc*13+pos) > 0.62) pick = floor(bmm_gene(ss,179+sc*13+pos)*7);\n    if (0.3 > tonal && pos != 0) pick = floor(bmm_gene(ss,201+sc*13+pos)*7);\n    return pick;\n}\n// Independent root movement families and harmonic clock.\nfunction bmm_root6(idx,ss,sc,fam,mode,tonal,style) {\n    let pos = bmm_mod(idx,8);\n    let rot = floor(bmm_gene(ss,241+sc)*3);\n    let v = 0;\n    if (fam == 0) v = bmm_degree(bmm_styleProg(ss,sc,idx,style,tonal),mode);\n    if (fam == 1) { if (pos == 1 || pos == 5) v = 3+rot; if (pos == 2 || pos == 6) v = 8-rot; if (pos == 3) v = 7; if (pos == 7) v = 10; }\n    if (fam == 2) { if (pos == 3 || pos == 7) v = 2+rot; if (pos == 5) v = 5; }\n    if (fam == 3) { v = bmm_mod(12-pos*(1+rot),12); if (pos == 7) v = 7; }\n    if (fam == 4) v = bmm_mod(pos*5,12);\n    if (fam == 5) { let p12 = bmm_mod(idx,12); if (p12 == 4 || p12 == 5 || p12 == 9) v = 5; if (p12 == 8 || p12 == 11) v = 7; }\n    if (fam == 6) { v = bmm_mod(pos*(2+rot),12); if (pos == 7) v = 0; }\n    if (fam == 7) { if (pos == 1 || pos == 4) v = 1; if (pos == 2 || pos == 6) v = 6; if (pos == 3 || pos == 7) v = 9; }\n    if (0.25 > tonal && pos != 0) v = bmm_mod(v+floor(bmm_gene(ss,280+sc*13+pos)*5)-2,12);\n    return v;\n}\nfunction bmm_duration6(pace,mov,sc,idx,ss,urgency) {\n    let base = 64/pow(2,pace);\n    let dur = base*pow(2,4*(0.5-mov));\n    let shape = bmm_gene(ss,300+bmm_mod(idx,8)+sc*13);\n    if (shape > 0.72) dur = dur*1.5;\n    if (0.25 > shape) dur = dur*0.5;\n    if (sc == 2 || sc == 6) dur = dur*2;\n    if (sc == 1 || sc == 4) dur = dur*(1-0.45*urgency);\n    if (0.06 > mov) dur = 128;\n    if (mov > 0.96) dur = 2;\n    return bmm_limit(2*floor(dur/2+0.5),2,128);\n}\n// Forms use four-bar blocks. 0 intro, 1 A, 2 B, 3 C, 4 coda.\n// The same A seed and local bar position return unchanged.\nfunction bmm_form7(block,form) {\n    let t = block;\n    let n = 0;\n    if (form == 0) {\n        t = bmm_mod(block,8);\n        if (t == 1 || t == 2 || t == 5 || t == 6) n = 1;\n        if (t == 3 || t == 4) n = 2;\n        if (t == 7) n = 4;\n    }\n    if (form == 1) {\n        t = bmm_mod(block,10);\n        if (t == 1 || t == 2 || t == 5 || t == 8) n = 1;\n        if (t == 3 || t == 4 || t == 7) n = 2;\n        if (t == 6) n = 3;\n        if (t == 9) n = 4;\n    }\n    if (form == 2) {\n        t = bmm_mod(block,9);\n        if (t == 1 || t == 3 || t == 5 || t == 7) n = 1;\n        if (t == 2 || t == 6) n = 2;\n        if (t == 4) n = 3;\n        if (t == 8) n = 4;\n    }\n    if (form == 3) {\n        t = bmm_mod(block,8);\n        if (t == 1 || t == 2) n = 1;\n        if (t == 3 || t == 4) n = 2;\n        if (t == 5 || t == 6) n = 3;\n        if (t == 7) n = 4;\n    }\n    return n;\n}\nfunction bmm_family7(ss,sc,base) {\n    let q = floor(bmm_gene(ss*3+sc*517,350+sc)*4);\n    let f = base;\n    if (sc == 1) { f = 2; if (q == 1) f = 3; if (q == 2) f = 6; if (q == 3) f = 0; }\n    if (sc == 2) { f = 6; if (q == 1) f = 7; if (q == 2) f = 1; if (q == 3) f = 2; }\n    if (sc == 3) { f = 0; if (q == 1) f = 3; if (q == 2) f = 4; if (q == 3) f = 1; }\n    if (sc == 4) { f = 7; if (q == 1) f = 1; if (q == 2) f = 3; if (q == 3) f = 6; }\n    if (sc == 5) f = base;\n    if (sc == 6) { f = 2; if (q == 1) f = 7; if (q == 2) f = 6; if (q == 3) f = 3; }\n    if (sc == 7) { f = 0; if (q == 1) f = 4; if (q == 2) f = 1; if (q == 3) f = 3; }\n    return f;\n}\n// Four phrase contours, independent rhythm genes, and a repeated two-bar cell.\n// Love: four related tonal ballad vocabularies, with explicit predominant,\n// dominant, and tonic arrival. Mode determines the quality of each triad.\nfunction bmm_loveStep9(idx,color,part) {\n    let p = bmm_mod(idx,8);\n    let v = 0;\n    if (color == 0) { if (p == 1 || p == 4) v = 5; if (p == 2 || p == 5) v = 3; if (p == 3 || p == 6) v = 4; }\n    if (color == 1) { if (p == 1) v = 2; if (p == 2 || p == 4) v = 5; if (p == 3) v = 3; if (p == 5) v = 1; if (p == 6) v = 4; }\n    if (color == 2) { if (p == 1 || p == 5) v = 3; if (p == 2) v = 0; if (p == 3) v = 5; if (p == 4) v = 1; if (p == 6) v = 4; }\n    if (color == 3) { if (p == 1 || p == 3) v = 4; if (p == 2) v = 5; if (p == 4) v = 3; if (p == 5) v = 1; if (p == 6) v = 4; }\n    if (part == 2) { if (p == 0 || p == 3) v = 5; if (p == 1) v = 3; if (p == 2 || p == 6) v = 4; if (p == 4) v = 1; if (p == 5) v = 3; if (p == 7) v = 0; }\n    if (part == 3) { if (p == 0 || p == 4) v = 3; if (p == 1 || p == 5) v = 0; if (p == 2 || p == 6) v = 1; if (p == 3 || p == 7) v = 4; }\n    if (part == 4) { v = 0; if (p == 0) v = 4; }\n    return v;\n}\n// A compact eight-bar vocal-style phrase, with a repeated opening cell,\n// a contrasting peak, an answering descent, and a sustained final note.\nfunction bmm_loveNote9(barpos,slot,color,part) {\n    let b = bmm_mod(barpos,8);\n    let n = 2;\n    if (b == 0 || b == 2) { n = 2; if (slot == 1) n = 3; if (slot == 2) n = 4; }\n    if (b == 1 || b == 3) { n = 4; if (slot == 1) n = 3; if (slot == 2) n = 1; }\n    if (b == 4) { n = 4; if (slot == 1) n = 5; if (slot == 2) n = 6; }\n    if (b == 5) { n = 7; if (slot == 1) n = 6; if (slot == 2) n = 4; }\n    if (b == 6) { n = 3; if (slot == 1) n = 2; if (slot == 2) n = 1; }\n    if (b == 7) n = 0;\n    if (color == 1 && b != 7) {\n        n = n-1;\n        if (b == 0 || b == 2) { n = 0; if (slot == 1) n = 4; if (slot == 2) n = 3; }\n        if (b == 1 || b == 3) { n = 2; if (slot == 1) n = 1; if (slot == 2) n = 0; }\n    }\n    if (color == 2 && 4 > b) n = 4-n;\n    if (color == 3 && b == 0 && slot == 0) n = 0;\n    if (part == 2 && b != 7) n = n+2;\n    if (part == 3 && b != 7) n = 4-n;\n    if (part == 4) n = 0;\n    return n;\n}\n// Alien contact: recognizable three-tone signals, rather than unrelated notes.\nfunction bmm_alienSignal9(color,slot,phase) {\n    let v = 0;\n    if (slot == 1) { v = 1; if (color == 1) v = 2; if (color == 2) v = 6; if (color == 3) v = 5; }\n    if (slot == 2) { v = 7; if (color == 1) v = 9; if (color == 2) v = 1; if (color == 3) v = 8; }\n    if (phase == 2 && slot != 0) v = 12-v;\n    if (phase == 3 && slot == 2) v = 12;\n    return v;\n}\nfunction bmm_hook7(ss,sc,part,idx) {\n    let h = bmm_mod(idx,16);\n    let cell = bmm_mod(h,4);\n    let g = ss+sc*7919+part*1103;\n    let shape = floor(bmm_gene(g,371)*5);\n    let n = floor(bmm_gene(g,372+cell)*4);\n    if (shape == 0) n = cell+n;\n    if (shape == 1) n = 4-cell+n;\n    if (shape == 2) { n = cell; if (cell == 1) n = 4; if (cell == 3) n = 2; }\n    if (shape == 3) { n = 2; if (cell == 1) n = 5; if (cell == 2) n = 4; }\n    if (shape == 4) n = floor(bmm_gene(g,377+cell)*7)-2;\n    if (h >= 4 && 8 > h) n = n+1;\n    if (h >= 12) n = n-1;\n    if (h == 15) n = 0;\n    return n;\n}\nfunction bmm_slot7(tt,mm,pattern) {\n    let hit = -1;\n    if (tt == 0) hit = 0;\n    if (pattern == 0) {\n        if (tt == floor(mm*0.25)) hit = 1;\n        if (tt == floor(mm*0.5)) hit = 2;\n        if (tt == floor(mm*0.75)) hit = 3;\n    }\n    if (pattern == 1) {\n        if (tt == floor(mm*0.1875)) hit = 1;\n        if (tt == floor(mm*0.375)) hit = 2;\n        if (tt == floor(mm*0.6875)) hit = 3;\n    }\n    if (pattern == 2) {\n        if (tt == floor(mm*0.375)) hit = 1;\n        if (tt == floor(mm*0.5)) hit = 2;\n        if (tt == floor(mm*0.875)) hit = 3;\n    }\n    if (pattern == 3) {\n        if (tt == floor(mm*0.5)) hit = 1;\n        if (tt == floor(mm*0.625)) hit = 2;\n        if (tt == floor(mm*0.75)) hit = 3;\n    }\n    return hit;\n}\nfunction bmm_slotTime7(mm,pattern,slot) {\n    let t = 0;\n    if (slot == 4) t = mm;\n    if (slot == 1) { t = floor(mm*0.25); if (pattern == 1) t = floor(mm*0.1875); if (pattern == 2) t = floor(mm*0.375); if (pattern == 3) t = floor(mm*0.5); }\n    if (slot == 2) { t = floor(mm*0.5); if (pattern == 1) t = floor(mm*0.375); if (pattern == 3) t = floor(mm*0.625); }\n    if (slot == 3) { t = floor(mm*0.75); if (pattern == 1) t = floor(mm*0.6875); if (pattern == 2) t = floor(mm*0.875); }\n    return t;\n}\nfunction bmm_oct7(nn,target,lo,hi) {\n    let x = nn+12*floor((target-nn)/12+0.5);\n    if (lo > x) x = x+12;\n    if (x > hi) x = x-12;\n    return x;\n}\nfunction bmm_chordnote7(nn,cr,th,fi,ex) {\n    let a = bmm_oct7(cr,nn,48,96);\n    let b = bmm_oct7(cr+th,nn,48,96);\n    let c = bmm_oct7(cr+fi,nn,48,96);\n    let q = a;\n    if (abs(q-nn) > abs(b-nn)) q = b;\n    if (abs(q-nn) > abs(c-nn)) q = c;\n    return q;\n}\nfunction bmm_phrase6(idx,ss,style) {\n    let ii = bmm_mod(idx,8);\n    let shape = floor(bmm_gene(ss,180)*4);\n    let nn = floor(bmm_gene(ss,185+ii)*9)-2;\n    if (style == 0 || style == 6) { nn = floor(bmm_gene(ss,185+bmm_mod(ii,3))*4); }\n    if (style == 2) nn = floor(bmm_gene(ss,185+ii)*5)-1;\n    if (style == 3 || style == 7) { nn = floor(ii*0.8)+floor(bmm_gene(ss,185+ii)*3)-1; }\n    if (style == 4) nn = floor(bmm_gene(ss,185+ii)*3)-1;\n    if (style == 5) nn = floor(bmm_gene(ss,185+ii)*12)-4;\n    if (shape == 1) nn = 4-nn;\n    if (shape == 2 && ii >= 4) nn = nn+3;\n    if (shape == 3 && ii == 2) nn = nn+5;\n    if (ii == 0 || ii == 7) nn = 0;\n    return nn;\n}\nfunction bmm_prog(ss,sc,idx,tonal) {\n    let pos = bmm_mod(idx,4+2*floor(bmm_gene(ss,42+sc)*3));\n    let choice = floor(bmm_gene(ss,50+sc*11+pos)*7);\n    if (pos == 0) choice = 0;\n    if (tonal > 0.65 && pos == 3) choice = 4;\n    if (sc == 6 && pos == 0) choice = 0;\n    if (sc == 6 && pos != 0 && bmm_gene(ss,59+sc) > 0.5) choice = 1;\n    return choice;\n}\n// Distinct instrument wave and articulation families, not just oscillator color.\n// 0 analog bass, 1 FM EP, 2 pulse, 3 organ, 4 pluck,\n// 5 metallic bell, 6 bowed, 7 brass, 8 mallet, 9 electric guitar,\n// 10 string machine, 11 breathy flute.\nfunction bmm_voice5(ph,mp,model,brite,env,shape) {\n    let sn = sin(ph*6.2831853); let q = sin(mp*6.2831853);\n    let z = bmm_wave(ph,brite);\n    if (model == 1) z = 0.75*sin(ph*6.2831853+(0.35+3.5*env*env)*q)+0.25*sin(ph*12.5663706);\n    if (model == 2) { let pw = 0.25+shape*0.45; z = (ph-bmm_frac(ph+pw))*1.65; }\n    if (model == 3) z = 0.45*sn+0.27*sin(ph*12.5663706)+0.18*sin(ph*18.8495559)+0.1*sin(ph*31.4159265);\n    if (model == 4) z = sn+env*(0.46*sin(ph*12.5663706)+0.3*sin(ph*25.1327412)+0.14*sin(ph*43.982297));\n    if (model == 5) z = 0.64*sin(ph*6.2831853+env*4*q)+0.26*sin(ph*17.79)+0.1*sin(ph*32.91);\n    if (model == 6) z = bmm_wave(ph,0.8)*0.75+0.25*sin(mp*6.2831853);\n    if (model == 7) z = sn+env*(0.52*sin(ph*12.5663706)+0.33*sin(ph*18.8495559)+0.18*sin(ph*25.1327412));\n    if (model == 8) z = 0.8*sn+0.35*env*env*sin(ph*25.2)+0.14*env*sin(ph*59.1);\n    if (model == 9) { let f = sn+0.8*sin(ph*12.5663706)+0.38*q; z = f/(0.35+abs(f)); }\n    if (model == 10) z = 0.6*bmm_wave(ph,0.85)+0.4*bmm_wave(mp,0.7);\n    if (model == 11) z = 0.87*sn+0.13*env*sin(ph*12.5663706);\n    if (model == 12) z = 0.35*sn+0.65*sin(ph*6.2831853+env*2*q);\n    if (model == 13) z = 0.66*sn+0.24*sin(ph*18.8495559)+0.13*sin(ph*31.4159265)+0.04*q;\n    if (model == 14) z = (ph-floor(ph*4)*0.25-0.125)*6+0.25*sin(ph*12.5663706);\n    if (model == 15) z = 0.52*sn+0.34*q+0.14*sin(ph*12.5663706+mp*6.2831853);\n    return z*0.7;\n}\nfunction bmm_decay5(model,base) {\n    let rate = base;\n    if (model == 1) rate = 3.2;\n    if (model == 4) rate = 6.5;\n    if (model == 5) rate = 2.2;\n    if (model == 8) rate = 7.5;\n    if (model == 9) rate = 4.2;\n    if (model == 6 || model == 10 || model == 11) rate = 0.9;\n    if (model == 12) rate = 3.4;\n    if (model == 14) rate = 5.5;\n    if (model == 15) rate = 4.8;\n    return rate;\n}\nlet sr = samplerate();\nlet play = in1 > 0.5;\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\nlet tension = bmm_limit(in3,0,1);\nlet danger = bmm_limit(in4,0,1);\nlet cheese = bmm_limit(in5,0,1);\nlet complexity = bmm_limit(in6,0,1);\nlet darkness = bmm_limit(in7,0,1);\nlet era = bmm_limit((in8-1978)/12,0,1);\nlet seed = floor(bmm_limit(in9,1,9999));\nlet vol = bmm_limit(in10,0,1);\nlet development = bmm_limit(in11,0,1);\nlet harmony = bmm_limit(in12,0,1);\nlet scale = bmm_limit(in13,0,1);\nlet rhythm = bmm_limit(in14,0,1);\nlet dynamics = bmm_limit(in15,0,1);\nlet theme = bmm_limit(in16,0,1);\nlet space = bmm_limit(in17,0,1);\nlet mixbass = bmm_limit(in18,0,1);\nlet mixarp = bmm_limit(in19,0,1);\nlet mixlead = bmm_limit(in20,0,1);\nlet mixpad = bmm_limit(in21,0,1);\nlet mixdrums = bmm_limit(in22,0,1);\nlet mixfx = bmm_limit(in23,0,1);\nlet tonality = bmm_limit(in24,0,1);\nlet movement = bmm_limit(in25,0,1);\nlet organization = bmm_limit(in26,0,1);\nlet melody = bmm_limit(in27,0,1);\nlet repetition = bmm_limit(in28,0,1);\nlet orchestration = bmm_limit(in29,0,1);\nlet synthetic = bmm_limit(in30,0,1);\nlet experimental = bmm_limit(in31,0,1);\nlet production = bmm_limit(in32,0,1);\nlet transitionSeconds = bmm_limit(in33,0,30);\nlet d = 1/sr;\n// Studio routing only. The legacy composition and stereo output are unchanged.\nlet studioBass = 0;\nlet studioArp = 0;\nlet studioLead = 0;\nlet studioCounter = 0;\nlet studioChord = 0;\nlet studioKick = 0;\nlet studioSnare = 0;\nlet studioHat = 0;\nlet studioOpen = 0;\nlet studioTom = 0;\nlet studioReset = 0;\nlet orchTick = 0;\nlet orchFireHarmony = 0;\nlet orchFireSub = 0;\nlet orchFireArpTwo = 0;\nlet orchFireKeys = 0;\nlet orchFireHigh = 0;\nlet orchFireLow = 0;\nlet orchFireStabs = 0;\nlet orchFireBrass = 0;\nlet orchFireMallet = 0;\nlet orchFireAux = 0;\n\n\n\n// Film genetics are evaluated only on a cue/seed boundary.\nlet restart = 0;\nif (play && running == 0) { running = 1; restart = 1; }\nif (!play) { running = 0; bridgeStage = 0; bridgeAge = 0; }\nlet changeFilm10 = seedNow != seed || filmEra != floor(in8);\nlet changeCue10 = 0;\nif (play) {\n    if (restart || changeFilm10) { bridgeStage = 0; bridgeAge = 0; changeCue10 = 1; }\n    else {\n        if (sceneNow != requested) {\n            if (0.1 > transitionSeconds) { bridgeStage = 0; bridgeAge = 0; changeCue10 = 1; }\n            else {\n                if (bridgeStage != 1 || bridgeTo != requested) {\n                    bridgeStage = 1; bridgeAge = 0; bridgeLength = max(2,transitionSeconds);\n                    bridgeTo = requested; bridgeTempo = beatTempo; bridgeBoundary = 0; bridgePivot = 0;\n                }\n            }\n        } else if (bridgeStage == 1) { bridgeStage = 0; bridgeAge = 0; }\n        if (bridgeStage == 1) {\n            bridgeAge = bridgeAge+d;\n            // Hand off at a bar boundary, with a bounded wait for very slow cues.\n            if (bridgeAge >= bridgeLength*0.5 && (bridgeBoundary == 1 || bridgeAge >= bridgeLength*0.5+3)) {\n                changeCue10 = 1; bridgeStage = 2; bridgeAge = 0;\n            }\n        } else if (bridgeStage == 2) {\n            bridgeAge = bridgeAge+d;\n            if (bridgeAge >= bridgeLength*0.5) { bridgeStage = 0; bridgeAge = 0; }\n        }\n    }\n}\nif (play && changeCue10 == 1) {\n    let newFilm = seedNow != seed || filmEra != floor(in8) || filmNumber != seed;\n    if (newFilm || restart) {\n        seedNow = seed; filmNumber = seed; filmEra = floor(in8);\n        filmKind = floor(bmm_gene(seedNow,1)*6);\n        filmScale = floor(bmm_gene(seedNow,2)*6);\n        filmKey = floor(bmm_gene(seedNow,3)*12);\n        filmMeter = 16;\n        if (bmm_gene(seedNow,4) > 0.7) filmMeter = 12;\n        dnaA = bmm_gene(seedNow,5); dnaB = bmm_gene(seedNow,6);\n        dnaC = bmm_gene(seedNow,7); dnaD = bmm_gene(seedNow,8);\n        dnaE = bmm_gene(seedNow,9); dnaF = bmm_gene(seedNow,10);\n        ensemble = floor(bmm_gene(seedNow,110)*8);\n        orchCapacity = floor(bmm_gene(seedNow*17+89,901)*11);\n        orchRotation = floor(bmm_gene(seedNow*23+117,902)*10);\n        styleCode = floor(bmm_gene(seedNow*7+113,130)*8);\n        harmonicFamily = floor(bmm_gene(seedNow*11+97,140)*8);\n        harmonicPace = floor(bmm_gene(seedNow*13+41,141)*5);\n        formCode = floor(bmm_gene(seedNow*17+83,351)*4);\n        phraseShape = floor(bmm_gene(seedNow,131)*3);\n        kit = floor(bmm_gene(seedNow,111)*4);\n        bassModel = floor(bmm_gene(seedNow,112)*5);\n        leadModel = floor(bmm_gene(seedNow,113)*16);\n        arpModel = floor(bmm_gene(seedNow,114)*16);\n        chordModel = floor(bmm_gene(seedNow,115)*16);\n        if (filmKind == 4) { leadModel = 6+floor(bmm_gene(seedNow,113)*2); chordModel = 10; }\n        if (filmKind == 3) { leadModel = 1; chordModel = 1; }\n        if (filmKind == 5) { bassModel = 4; chordModel = 3; }\n        if (filmKind == 1 && chordModel == 10) chordModel = 8;\n        // Style-specific instrumentation keeps entire ensembles distinct.\n        if (styleCode == 0) { bassModel = 2; arpModel = 2; chordModel = 10; leadModel = 0; }\n        if (styleCode == 1) { bassModel = 0; chordModel = 7; leadModel = 1; arpModel = 14; }\n        if (styleCode == 2) { bassModel = 4; chordModel = 3; leadModel = 13; arpModel = 12; }\n        if (styleCode == 3) { bassModel = 0; chordModel = 10; leadModel = 7; arpModel = 12; }\n        if (styleCode == 4) { chordModel = 8; leadModel = 15; arpModel = 5; }\n        if (styleCode == 5) { chordModel = 10; leadModel = 11; arpModel = 5; }\n        if (styleCode == 6) { bassModel = 2; chordModel = 9; leadModel = 9; arpModel = 15; }\n        if (styleCode == 7) { bassModel = 4; chordModel = 1; leadModel = 1; arpModel = 12; }\n        if (bmm_gene(seedNow,132) > 0.72) leadModel = floor(bmm_gene(seedNow,133)*16);\n        if (bmm_gene(seedNow,134) > 0.78) chordModel = floor(bmm_gene(seedNow,135)*16);\n        motifMemory = 0; motifLast = 0; motifAccent = 0;\n    }\n    studioReset = 1;\n    orchHoldHarmony = 0; orchLevelHarmony = 0;\n    orchHoldSub = 0; orchLevelSub = 0;\n    orchHoldArpTwo = 0; orchLevelArpTwo = 0;\n    orchHoldKeys = 0; orchLevelKeys = 0;\n    orchHoldHigh = 0; orchLevelHigh = 0;\n    orchHoldLow = 0; orchLevelLow = 0;\n    orchHoldStabs = 0; orchLevelStabs = 0;\n    orchHoldBrass = 0; orchLevelBrass = 0;\n    orchHoldMallet = 0; orchLevelMallet = 0;\n    orchHoldAux = 0; orchLevelAux = 0;\n    orchThemeNote = 60+filmKey;\n    sceneNow = requested;\n    cueFamily = bmm_family7(seedNow,sceneNow,harmonicFamily);\n    cuePace = bmm_limit(harmonicPace+floor(bmm_gene(seedNow+sceneNow*517,356)*3)-1,0,4);\n    if (sceneNow == 2 || sceneNow == 6) cuePace = max(0,cuePace-1);\n    if (sceneNow == 1 || sceneNow == 4) cuePace = min(4,cuePace+1);\n    if (sceneNow == 0 || sceneNow == 5) formCode = floor(bmm_gene(seedNow*17+83,351)*4);\n    else formCode = floor(bmm_gene(seedNow*17+83+sceneNow*149,351)*4);\n    quietColor = floor(bmm_gene(seedNow*23+sceneNow*131,501)*4);\n    quietAnchor = 0;\n    if (sceneNow == 3) {\n        if (quietColor == 1) quietAnchor = 3;\n        if (quietColor == 2) quietAnchor = 5;\n        if (quietColor == 3) quietAnchor = 7;\n        formCode = 0;\n        if (bmm_gene(seedNow,504) > 0.7) formCode = 2;\n    }\n    if (sceneNow == 2) { quietAnchor = 6; formCode = 3; }\n    if (sceneNow == 4 || sceneNow == 5) formCode = 3;\n    if (sceneNow == 6) { suspenseKind12 = floor(bmm_gene(seedNow*29+211,1220)*4); formCode = 3; }\n    suspenseDrone12 = 0;\n    quietStage = 0;\n    formPart = 0; bmmSectionBar = -1; partLength = 4; formBlock = 0; formCycle = 0; sectionChord = -1; cadenceHold = 0;\n    melodyHold = 0; melodyOn = 0; melodicArp = 0; melodyGate = 0;\n    clock = 1; tick = -1; bar = -1; cueBar = -1;\n    cueTime = 0; evt = 0; phraseCount = 0; motifCursor = 0;\n    nextAlien = 0.12; nextSuspense = 0.35; nextLove = 0.1;\n    harmonyAge = 999; harmonyLength = 2; chordStep = 0; chordCount = -1; chordHit = 0; chordAtk = 0; kickBody = 0; kickClick = 0; snareBody = 0; snareBuzz = 0; hatOpen = 0; clapEnv = 0;\n    bassEnv = 0; leadEnv = 0; arpEnv = 0; counterEnv = 0;\n    kickEnv = 0; snareEnv = 0; hatEnv = 0; tomEnv = 0; hitEnv = 0;\n    textureEnv = 0; chordGate = 0; chordGateSmooth = 0; arpExcite = 0; leadExcite = 0; arpFeedback = 0; leadFeedback = 0; lastMelody = 60+filmKey; lastCounter = 67+filmKey;\n}\n// A film defines a musical culture; a scene defines a different event grammar.\nlet hasBass = bmm_has(ensemble,0);\nlet hasArp = bmm_has(ensemble,1);\nlet hasLead = bmm_has(ensemble,2);\nlet hasBed = bmm_has(ensemble,3);\nlet hasKit = bmm_has(ensemble,4);\nlet cueSeed = seedNow+7919*(sceneNow+1);\nlet effectiveMode = filmScale;\nif (tonality > 0.82 && filmScale == 4) effectiveMode = 0;\nif (tonality > 0.9 && filmKind == 3) effectiveMode = 1;\nif (sceneNow == 2 && experimental > 0.4) effectiveMode = 4;\nif (sceneNow == 3) {\n    effectiveMode = 1;\n    if (quietColor == 1 || quietColor == 3) effectiveMode = 0;\n    if (0.35 > tonality && quietColor == 2) effectiveMode = 5;\n}\nif (sceneNow == 7 && tonality > 0.45) effectiveMode = 3;\nif (sceneNow == 6) effectiveMode = 2;\n// Conventional cues get a more functional option, not universal major/minor.\nlet tonalCue12 = 0;\nlet tonalVariant12 = floor(bmm_gene(seedNow*17+39,1230)*4);\nlet tonalScene12 = sceneNow;\nif (sceneNow == 5) tonalScene12 = 0;\nif (sceneNow == 0 || sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || sceneNow == 7) {\n    if (tonality > 0.86 || (tonality > 0.55 && bmm_gene(seedNow+tonalScene12*193,1232) > 0.28)) tonalCue12 = 1;\n}\nif (tonalCue12 == 1) {\n    if (effectiveMode == 4 || effectiveMode == 2) effectiveMode = 0;\n    if (sceneNow == 7) effectiveMode = 1;\n}\nlet titleKind13 = floor(bmm_gene(seedNow*19+73,1301)*4);\nlet titleRhythm13 = floor(bmm_gene(seedNow*23+97,1302)*3);\nlet battleKind13 = floor(bmm_gene(seedNow*31+131,1303)*3);\nlet titleMode13 = 1;\nif (filmScale == 0 || filmScale == 2 || filmScale == 4 || filmScale == 5) titleMode13 = 0;\nif (sceneNow == 5) effectiveMode = 1;\nif (sceneNow == 0) effectiveMode = titleMode13;\nif (sceneNow == 4) { effectiveMode = 0; if (formPart == 4) effectiveMode = 1; }\nlet bpm = 88+30*dnaA; let bm = 0.7; let am = 0.6; let lm = 0.8; let pm = 0.85; let dm = 0.45;\nif (filmKind == 0) { bpm = bpm-12; pm = 1; dm = dm*0.5; }\nif (filmKind == 1) { bpm = bpm-10; bm = 0.9; lm = 0.6; }\nif (filmKind == 2) { bpm = bpm+14; bm = 1; dm = 0.8; }\nif (filmKind == 3) { bpm = bpm-8; lm = 1; pm = 1; }\nif (filmKind == 4) { pm = 1; lm = 0.95; }\nif (filmKind == 5) { bpm = bpm+15; bm = 0.85; dm = 0.85; am = 0.9; }\nif (sceneNow == 1) { bpm = bmm_limit(bpm+30,124,158); bm = 1; am = 1; lm = 0.65; pm = 0.28; dm = 1; }\nif (sceneNow == 2) { bpm = 48+16*dnaA; bm = 0.40; am = 0.68; lm = 0.82; pm = 0.95; dm = 0; }\nif (sceneNow == 3) { bpm = 64+20*dnaA; bm = 0.48; am = 0.48; lm = 1.15; pm = 1; dm = 0.11; }\nif (sceneNow == 4) {\n    bpm = 120+24*dnaA+8*battleKind13;\n    bm = 1.02; am = 1.0; lm = 1.02; pm = 0.9; dm = 1.05;\n    if (formPart == 0) { bpm = bpm*0.92; bm = 0.8; dm = 0.65; }\n    if (formPart == 2) { bpm = bpm*1.04; lm = 0.92; }\n    if (formPart == 3) { bpm = bpm*1.07; lm = 1.15; dm = 1.12; }\n    if (formPart == 4) { bpm = bpm*0.93; lm = 1.2; dm = 0.85; }\n}\nif (sceneNow == 5) { bpm = bpm+4; lm = 1; pm = 1; dm = 0.5; }\nif (sceneNow == 6) {\n    bpm = 57+15*dnaA; bm = 0.78; am = 0.60; lm = 0.36; pm = 0.88; dm = 0.13;\n    if (suspenseKind12 == 1) { bpm = 78+20*dnaA; am = 0.9; }\n    if (suspenseKind12 == 2) { bpm = 64+20*dnaA; bm = 0.85; am = 0.7; }\n    if (suspenseKind12 == 3) { bpm = 66+16*dnaA; bm = 0.78; am = 0.6; dm = 0.23; }\n}\nif (sceneNow == 7) { bpm = bpm+8; bm = 0.85; am = 0.25; lm = 1; pm = 1; dm = 0.65; }\nif (sceneNow == 0 || sceneNow == 5) {\n    if (styleCode == 0) { bpm = 116+20*dnaA; dm = 0.85; am = 1; pm = 0.45; }\n    if (styleCode == 1) { bpm = 112+16*dnaA; dm = 0.95; am = 0.8; }\n    if (styleCode == 2) { bpm = 100+20*dnaA; dm = 0.95; bm = 1; pm = 0.75; }\n    if (styleCode == 3) { bpm = 78+24*dnaA; dm = 0.45; lm = 1; }\n    if (styleCode == 4) { bpm = 66+18*dnaA; dm = 0.15; pm = 0.7; }\n    if (styleCode == 5) { bpm = 50+22*dnaA; dm = 0; pm = 0.95; am = 0.45; }\n    if (styleCode == 6) { bpm = 120+20*dnaA; dm = 1; am = 1; pm = 0.4; }\n    if (styleCode == 7) { bpm = 70+14*dnaA; dm = 0.55; pm = 0.9; }\n}\nif (sceneNow == 5) {\n    bpm = 108+20*dnaA;\n    if (styleCode == 0 || styleCode == 1 || styleCode == 6) bpm = 120+14*dnaA;\n    if (styleCode == 2) bpm = 106+18*dnaA;\n    if (styleCode == 3 || styleCode == 5 || styleCode == 7) bpm = 94+18*dnaA;\n    bm = 0.84; am = 0.72; lm = 1.22; pm = 1; dm = 0.85;\n    if (formPart == 2) { lm = 0.94; dm = 0.72; }\n    if (formPart == 3) { lm = 1.27; dm = 0.96; }\n}\nlet phaseArc = bmm_mod(cueTime,72+48*dnaB)/(72+48*dnaB);\narc = 0.5+(0.45*sin(phaseArc*6.2831853-1.5707963))*development;\nif (sceneNow == 4) {\n    arc = 0.42+0.12*bmm_limit(bmmSectionBar/7,0,1);\n    if (formPart == 1) arc = 0.58+0.15*bmm_limit(bmmSectionBar/7,0,1);\n    if (formPart == 2) arc = 0.72+0.17*bmm_limit(bmmSectionBar/7,0,1);\n    if (formPart == 3) arc = 0.8+0.19*bmm_limit(bmmSectionBar/7,0,1);\n    if (formPart == 4) arc = 0.9-0.18*bmm_limit(bmmSectionBar/3,0,1);\n}\nif (sceneNow == 5) {\n    arc = 0.72;\n    if (formPart == 2) arc = 0.57;\n    if (formPart == 3 || formPart == 4) arc = 0.9;\n}\nlet density = bmm_limit(0.15+0.65*orchestration+0.2*arc,0,1);\nlet section = formPart;\nlet desired = bpm*(0.96+0.08*danger)*(0.96+0.08*arc);\nlet bridgeProgress10 = bmm_limit(bridgeAge/max(1,bridgeLength*0.5),0,1);\nlet bridgeEase10 = bridgeProgress10*bridgeProgress10*(3-2*bridgeProgress10);\nlet bridgeAction10 = 0;\nif (bridgeTo == 1 || bridgeTo == 4 || bridgeTo == 7) bridgeAction10 = 1;\nif (bridgeStage == 1) {\n    // A destination-tempo estimate guides the outgoing phrase. The precise\n    // target tempo takes over at the cue boundary, without resetting beatTempo.\n    let nextTempo10 = 88+30*dnaA;\n    if (filmKind == 0) nextTempo10 = nextTempo10-12;\n    if (filmKind == 1) nextTempo10 = nextTempo10-10;\n    if (filmKind == 2) nextTempo10 = nextTempo10+14;\n    if (filmKind == 3) nextTempo10 = nextTempo10-8;\n    if (filmKind == 5) nextTempo10 = nextTempo10+15;\n    if (bridgeTo == 1) nextTempo10 = bmm_limit(nextTempo10+30,124,158);\n    if (bridgeTo == 2) nextTempo10 = 48+16*dnaA;\n    if (bridgeTo == 3) nextTempo10 = 64+20*dnaA;\n    if (bridgeTo == 4) nextTempo10 = (120+24*dnaA+8*battleKind13)*0.92;\n    if (bridgeTo == 5) {\n        nextTempo10 = 108+20*dnaA;\n        if (styleCode == 0 || styleCode == 1 || styleCode == 6) nextTempo10 = 120+14*dnaA;\n        if (styleCode == 2) nextTempo10 = 106+18*dnaA;\n        if (styleCode == 3 || styleCode == 5 || styleCode == 7) nextTempo10 = 94+18*dnaA;\n    }\n    if (bridgeTo == 6) {\n        let destSus12 = floor(bmm_gene(seedNow*29+211,1220)*4);\n        nextTempo10 = 57+15*dnaA;\n        if (destSus12 == 1) nextTempo10 = 78+20*dnaA;\n        if (destSus12 == 2) nextTempo10 = 64+20*dnaA;\n        if (destSus12 == 3) nextTempo10 = 66+16*dnaA;\n    }\n    if (bridgeTo == 7) nextTempo10 = nextTempo10+8;\n    desired = bridgeTempo+(nextTempo10-bridgeTempo)*bridgeEase10*0.82;\n}\nif (sceneNow == 3) desired = desired*(1+0.12*(1-organization)*sin(cueTime*0.64));\nlet tempoSlew10 = 2;\nif (bridgeStage == 2) tempoSlew10 = 0.45+1.55*bridgeEase10;\nbeatTempo = beatTempo+(desired-beatTempo)*min(1,d*tempoSlew10);\nif (play) {\n    cueTime = cueTime+d;\n    let swing = 0;\n    if (sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || filmKind == 5) swing = (0.035+0.13*bmm_gene(seedNow,116))*(1-organization*0.45);\n    let swingTime = 1+swing;\n    if (bmm_mod(tick+1,2) == 0) swingTime = 1-swing;\n    clock = clock+beatTempo*4*d/(60*swingTime);\n    bridgeBoundary = 0;\n    if (clock >= 1) {\n        clock = clock-1; tick = tick+1; evt = evt+1;\n        orchTick = 1;\n        if (tick >= meter || tick == 0) {\n            tick = 0; bar = bar+1; cueBar = cueBar+1;\n            bridgeBoundary = 1;\n            phraseCount = floor(cueBar/4);\n            let nextBlock = floor(cueBar/4);\n            let nextPart = bmm_form7(nextBlock,formCode);\n            if (sceneNow == 0 || sceneNow == 5) {\n                let block14 = bmm_mod(nextBlock,8);\n                nextPart = 1;\n                if (block14 == 2 || block14 == 3) nextPart = 2;\n                if (block14 == 6) nextPart = 3;\n                if (block14 == 7) nextPart = 4;\n            }\n            if (cueBar == 0 || nextPart != formPart) {\n                formPart = nextPart; bmmSectionBar = 0; sectionChord = -1; harmonyAge = 999; cadenceHold = 0;\n                motifCursor = 0; melodyHold = 0; melodyOn = 0; melodicArp = 0;\n            } else { bmmSectionBar = bmmSectionBar+1; }\n            formBlock = nextBlock;\n            let fullLength = 8;\n            if (formCode == 1) fullLength = 10;\n            if (formCode == 2) fullLength = 9;\n            formCycle = floor(nextBlock/fullLength);\n            partLength = 4;\n            if (bmm_form7(nextBlock+1,formCode) == formPart) partLength = 8;\n            if (bmm_form7(max(0,nextBlock-1),formCode) == formPart && nextBlock > 0) partLength = 8;\n            if (sceneNow == 0 || sceneNow == 5) { partLength = 8; if (formPart >= 3) partLength = 4; }\n            meter = filmMeter;\n            if (sceneNow == 1) { meter = 16; if (complexity > 0.85 && dnaC > 0.7 && bmm_mod(bar,4) == 3) meter = 14; }\n            if (sceneNow == 4) {\n                meter = 16;\n                if (battleKind13 == 1 && complexity > 0.62 && formPart == 2 && bmm_mod(cueBar,4) == 3) meter = 14;\n                if (battleKind13 == 2 && complexity > 0.8 && formPart == 3 && bmm_mod(cueBar,4) == 3) meter = 20;\n            }\n            if (sceneNow == 3) { meter = 16; if (quietColor == 2) meter = 12; }\n            if (sceneNow == 2 || sceneNow == 6 || sceneNow == 5) meter = 16;\n            if (sceneNow == 7) meter = 12;\n            if (organization > 0.92) meter = 16;\n        }\n        // Independent clock: chords can change within a bar or last many bars.\n        harmonyAge = harmonyAge+1;\n        harmonyLength = bmm_duration6(cuePace,movement,sceneNow,max(0,sectionChord),seedNow+formPart*1103+sceneNow*517,danger);\n        if (formPart == 0 && movement > 0.06 && 0.96 > movement) harmonyLength = min(64,harmonyLength*2);\n        if (formPart == 2 && movement > 0.06 && 0.96 > movement) harmonyLength = max(2,harmonyLength*0.5);\n        if (formPart == 3 && movement > 0.06 && 0.96 > movement) harmonyLength = max(2,harmonyLength*0.75);\n        if (sceneNow == 3) {\n            harmonyLength = meter;\n            if (0.24 > movement) harmonyLength = meter*2;\n            if (movement > 0.78) harmonyLength = max(4,floor(meter/2));\n            if (0.06 > movement) harmonyLength = 128;\n        }\n        if (sceneNow == 2) {\n            harmonyLength = meter*2;\n            if (formPart == 2 || movement > 0.72) harmonyLength = meter;\n            if (0.22 > movement) harmonyLength = meter*4;\n            if (movement > 0.94) harmonyLength = floor(meter/2);\n        }\n        if (sceneNow == 6) {\n            harmonyLength = meter*2;\n            if (0.25 > movement || formPart == 0) harmonyLength = meter*4;\n            if (formPart == 2 && movement > 0.25 || movement > 0.78) harmonyLength = meter;\n            if (0.06 > movement) harmonyLength = 128;\n        }\n        // Preserve the movement control and independent harmonic clock.\n        // Tonal cues use simple metrical durations instead of irregular changes.\n        if (tonalCue12 == 1 && movement > 0.06 && 0.96 > movement) {\n            harmonyLength = meter;\n            if (0.28 > movement) harmonyLength = meter*2;\n            if (movement > 0.78) harmonyLength = max(4,floor(meter/2));\n            if (sceneNow == 1 && 0.65 > movement) harmonyLength = meter*2;\n        }\n        // Keep theme chords aligned to phrase bars. In battle the movement\n        // control can compress the harmonic rhythm during the rally.\n        let titleActive13 = sceneNow == 5 || sceneNow == 0;\n        if (titleActive13) harmonyLength = meter;\n        if (sceneNow == 4) {\n            harmonyLength = meter;\n            if (0.22 > movement && formPart != 4) harmonyLength = meter*2;\n            if (movement > 0.76 && (formPart == 2 || formPart == 3)) harmonyLength = floor(meter/2);\n        }\n        let cadence = 0;\n        if (sceneNow != 2 && sceneNow != 6 && movement > 0.06 && 0.96 > movement && formPart != 0 && formPart != 3) {\n            if (bmmSectionBar == partLength-1 && tick == 0) cadence = 1;\n            if (bmmSectionBar == partLength-1 && tick == floor(meter*0.5)) cadence = 2;\n        }\n        if (sceneNow == 3 || sceneNow == 2 || titleActive13 || sceneNow == 4) cadence = 0;\n        let introChange = formPart == 0 && bmmSectionBar == 2 && tick == 0 && sectionChord == 0 && movement > 0.06;\n        if (titleActive13 || sceneNow == 4) introChange = 0;\n        let titleChange13 = titleActive13 && tick == 0 && cadenceHold == 0;\n        if ((harmonyAge >= harmonyLength && cadenceHold == 0 && !titleActive13) || sectionChord == -1 || cadence > 0 || introChange || titleChange13) {\n            if (cadence > 0) cadenceHold = 1;\n            harmonyAge = 0; chordCount = chordCount+1; sectionChord = sectionChord+1;\n            let sectionSeed = seedNow+formPart*1103;\n            let harmonicChoice = bmm_gene(sectionSeed+sceneNow*7919+sectionChord*7,35);\n            let hScene = sceneNow;\n            if (sceneNow == 5 && repetition > 0.6) hScene = 0;\n            let step = bmm_styleProg(sectionSeed,hScene,sectionChord,styleCode,tonality);\n            let fam = cueFamily;\n            if (formPart == 2 && development > 0.3) fam = bmm_mod(cueFamily+1+floor(bmm_gene(cueSeed,353)*3),8);\n            if (formPart == 3 && development > 0.3) fam = bmm_mod(cueFamily+4,8);\n            if (0.2 > harmony) fam = 0;\n            if (harmony > 0.85 && tension > 0.7) fam = 7;\n            let offset = bmm_root6(sectionChord,sectionSeed,hScene,fam,effectiveMode,tonality,styleCode);\n            if (fam != 0 && fam != 5 && sectionChord > 0 && bmm_mod(sectionChord,8) != 0) {\n                if (sceneNow == 1 && bmm_mod(sectionChord,4) == 3) offset = bmm_mod(offset+2,12);\n                if (sceneNow == 2 && bmm_mod(sectionChord,4) == 2) offset = bmm_mod(offset+6,12);\n                if (sceneNow == 3 && bmm_mod(sectionChord,4) == 1) offset = bmm_mod(offset+5,12);\n                if (sceneNow == 4 && bmm_mod(sectionChord,4) == 3) offset = bmm_mod(offset+6,12);\n                if (sceneNow == 6 && bmm_mod(sectionChord,4) == 1) offset = 1;\n                if (sceneNow == 7 && bmm_mod(sectionChord,4) == 2) offset = 7;\n            }\n            // Each cue starts from a different characteristic region of the film key.\n            let anchor = 0;\n            if (sceneNow == 1) anchor = 0;\n            if (sceneNow == 2) anchor = 6;\n            if (sceneNow == 3) anchor = bmm_degree(3,effectiveMode);\n            if (sceneNow == 4) anchor = 3;\n            if (sceneNow == 6) anchor = 1;\n            if (sceneNow == 7) anchor = 7;\n            if (0.2 > harmony) anchor = bmm_degree(bmm_mod(sceneNow,7),effectiveMode);\n            if (formPart == 2 && development > 0.3) anchor = bmm_mod(anchor+3+2*floor(bmm_gene(cueSeed,354)*2),12);\n            if (formPart == 3 && development > 0.3) anchor = bmm_mod(anchor+7,12);\n            offset = bmm_mod(offset+anchor,12);\n            if (formPart == 4 && sectionChord == 0) offset = 7;\n            if (formPart == 4 && sectionChord > 0) offset = 0;\n            let approach = 7;\n            if (fam == 1 || fam == 3) approach = 8;\n            if (fam == 2 || fam == 5) approach = 10;\n            if (fam == 6 || fam == 7) approach = 6;\n            if (formPart == 4) { anchor = 0; approach = 7; }\n            if (cadence == 1) { offset = bmm_mod(anchor+approach,12); step = 4; }\n            if (cadence == 2) { offset = anchor; step = 0; }\n            if (0.22 > repetition && formCycle > 0 && cadence == 0 && harmonicChoice > 0.7) offset = bmm_mod(offset+5,12);\n            chordStep = step;\n            root = 43+filmKey; chordRoot = root+offset;\n            third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\n            fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\n            extSize = 12;\n            if (fam == 1) { third = 3+floor(harmonicChoice*2); fifthSize = 7; }\n            if (fam == 2) { third = 5; fifthSize = 7; extSize = 14; }\n            if (fam == 3) { third = 3; fifthSize = 7; extSize = 10; }\n            if (fam == 4 || fam == 5) { third = 4; fifthSize = 7; extSize = 10; }\n            if (fam == 6) { third = 5; fifthSize = 10; extSize = 15; }\n            if (fam == 7) { third = 3; fifthSize = 6; extSize = 9; }\n            if ((styleCode == 0 || styleCode == 6) && 0.45 > harmony) { third = 7; fifthSize = 12; extSize = 19; }\n            if ((styleCode == 2 || styleCode == 7 || sceneNow == 3) && harmony > 0.35 && fam != 7) extSize = 14;\n            if (harmony > 0.55 && fam == 0) extSize = bmm_degree(step+6,effectiveMode)-bmm_degree(step,effectiveMode);\n            if (tension > 0.8 && harmonicChoice > 0.3) { third = 1; fifthSize = 6; extSize = 13; }\n            if (0.15 > tension && fam == 0) { fifthSize = 7; extSize = 12; }\n            if (sceneNow == 7 && tension > 0.3 && 0.8 > tension) { third = 4; fifthSize = 7; }\n            if (sceneNow == 2 && experimental > 0.5) { third = 1+floor(dnaD*5); fifthSize = 6; extSize = 13; }\n            if (sceneNow == 3 && fam != 7) { fifthSize = 7; if (harmonicChoice > 0.5) extSize = 14; }\n            if (sceneNow == 1 && fam == 2) { third = 7; fifthSize = 12; extSize = 19; }\n            if ((cadence == 1 && approach == 7) || (formPart == 4 && sectionChord == 0)) { third = 4; fifthSize = 7; extSize = 10; }\n            if ((cadence == 2 && (fam == 0 || fam == 4 || formPart == 4)) || (formPart == 4 && sectionChord > 0)) {\n                third = bmm_degree(2,effectiveMode); fifthSize = 7; extSize = 12;\n            }\n            // Only the two quiet cues replace the existing harmony grammar.\n            if (sceneNow == 3) {\n                let phrasePos = bmm_mod(sectionChord,8);\n                step = bmm_loveStep9(phrasePos,quietColor,formPart);\n                if (bmmSectionBar == partLength-2 && movement > 0.24 && 0.78 > movement && formPart != 0 && formPart != 4) step = 4;\n                if (bmmSectionBar == partLength-1) {\n                    if (bmmSectionBar == 3 && formPart == 1 && partLength == 4) step = 0;\n                    else if (movement > 0.78 && tick == 0) step = 4;\n                    else step = 0;\n                }\n                chordStep = step;\n                chordRoot = root+quietAnchor+bmm_degree(step,effectiveMode);\n                third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\n                fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\n                extSize = 14;\n                if (harmony > 0.52) extSize = bmm_degree(step+6,effectiveMode)-bmm_degree(step,effectiveMode);\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\n                if (formPart == 4 || bmmSectionBar == partLength-1 && step == 0) { third = bmm_degree(2,effectiveMode); fifthSize = 7; extSize = 14; }\n                if (harmony > 0.86 && step == 3 && tension > 0.65) third = 3;\n            }\n            if (sceneNow == 2) {\n                let p9 = bmm_mod(sectionChord,4);\n                let alienOffset = 0;\n                quietStage = formPart;\n                if (formPart == 0 || formPart == 1) {\n                    if (p9 == 1) alienOffset = 2;\n                    if (p9 == 2) alienOffset = 5;\n                    if (p9 == 3) alienOffset = 0;\n                    if (quietColor == 1 && p9 == 1) alienOffset = 1;\n                    if (quietColor == 2 && p9 == 2) alienOffset = 6;\n                    if (quietColor == 3 && p9 == 1) alienOffset = 8;\n                    third = 5; fifthSize = 7; extSize = 14;\n                    if (quietColor == 2) { third = 2; fifthSize = 6; extSize = 13; }\n                }\n                if (formPart == 2) {\n                    if (p9 == 1) alienOffset = 1;\n                    if (p9 == 2) alienOffset = 6;\n                    if (p9 == 3) alienOffset = 3;\n                    third = 1; fifthSize = 6; extSize = 13;\n                    if (0.35 > tension) { third = 3; fifthSize = 7; extSize = 14; }\n                }\n                if (formPart == 3) {\n                    if (p9 == 1) alienOffset = 5;\n                    if (p9 == 2) alienOffset = 7;\n                    third = 4; fifthSize = 7; extSize = 14;\n                    if (quietColor == 2) third = 3;\n                }\n                if (formPart == 4) { alienOffset = 0; third = 5; fifthSize = 7; extSize = 12; }\n                if (experimental > 0.75 && formPart == 2) extSize = 13+0.35*dnaD;\n                chordRoot = root+quietAnchor+alienOffset;\n            }\n            if (tonalCue12 == 1) {\n                step = bmm_tonalStep12(sectionChord,tonalVariant12,formPart,tonalScene12);\n                if (cadence == 1) step = 4;\n                if (cadence == 2) step = 0;\n                let tonalAnchor12 = 0;\n                if (sceneNow == 4) tonalAnchor12 = 3;\n                if (sceneNow == 7) tonalAnchor12 = 7;\n                chordStep = step;\n                chordRoot = root+tonalAnchor12+bmm_degree(step,effectiveMode);\n                third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\n                fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\n                extSize = 12;\n                if (harmony > 0.55) extSize = 14;\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\n                if (tension > 0.86 && sceneNow == 4 && formPart == 2 && step != 0 && step != 4) fifthSize = 6;\n            }\n            if (titleActive13) {\n                let titleBar13 = bmm_mod(bmmSectionBar,8);\n                let titleContrast13 = 0; if (formPart == 2 || formPart == 3) titleContrast13 = 1;\n                step = bmm_titleStep13(titleBar13,titleKind13,titleContrast13);\n                let titleScale13 = titleMode13;\n                if (sceneNow == 5) titleScale13 = 1;\n                if (formPart == 4) { step = 0; if (titleBar13 == 0) step = 3; if (titleBar13 == 1) step = 4; }\n                chordStep = step;\n                chordRoot = root+bmm_degree(step,titleScale13);\n                third = bmm_degree(step+2,titleScale13)-bmm_degree(step,titleScale13);\n                fifthSize = bmm_degree(step+4,titleScale13)-bmm_degree(step,titleScale13);\n                extSize = 12; if (harmony > 0.8 && step == 0) extSize = 14;\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\n            }\n            if (sceneNow == 4) {\n                let battlePos13 = sectionChord;\n                if (formPart == 4) battlePos13 = bmmSectionBar;\n                let battleRoot13 = bmm_battleRoot13(battleKind13,formPart,battlePos13);\n                if (formPart == 3 && bmmSectionBar >= 6) battleRoot13 = 7;\n                chordRoot = root+battleRoot13;\n                third = 3; fifthSize = 7; extSize = 12;\n                if (battleRoot13 == 8 || battleRoot13 == 3) third = 4;\n                if (battleRoot13 == 1) { third = 4; extSize = 13; }\n                if (battleRoot13 == 6) { third = 3; fifthSize = 6; extSize = 9; }\n                if (battleRoot13 == 7) { third = 4; extSize = 10; if (tension > 0.68 && formPart != 4) extSize = 13; }\n                if (formPart == 4 && battleRoot13 == 0) { third = 4; fifthSize = 7; extSize = 12; }\n            }\n            if (sceneNow == 6) {\n                // The bass stays on the film tonic. Upper structures move by\n                // semitone, minor third and tritone only at phrase landmarks.\n                let p12 = bmm_mod(sectionChord,4);\n                let shift12 = 0;\n                if (formPart == 1 && p12 == 1) shift12 = 1;\n                if (formPart == 1 && p12 == 2) shift12 = 3;\n                if (formPart == 2) { shift12 = 1; if (p12 == 1 || p12 == 3) shift12 = 6; if (p12 == 2) shift12 = 3; }\n                if (formPart == 3 && p12 == 1) shift12 = 1;\n                if (formPart == 4) shift12 = 0;\n                chordRoot = root+shift12;\n                third = 3; fifthSize = 7; extSize = 13;\n                if (suspenseKind12 == 0) { third = 5; fifthSize = 7; extSize = 13; }\n                if (suspenseKind12 == 1) { third = 3; fifthSize = 7; extSize = 14; }\n                if (suspenseKind12 == 2) { third = 1; fifthSize = 6; extSize = 13; }\n                if (suspenseKind12 == 3) { third = 3; fifthSize = 6; extSize = 10; }\n                if (0.3 > tension) { third = 3; fifthSize = 7; extSize = 12; }\n                if (formPart == 2 && tension > 0.5) { third = 1; fifthSize = 6; extSize = 13; }\n                if (formPart == 4) { third = 5; fifthSize = 7; extSize = 12; }\n            }\n            padTarget1 = bmm_oct7(chordRoot+12,padTarget1,48,72);\n            padTarget2 = bmm_oct7(chordRoot+12+third,padTarget2,52,77);\n            padTarget3 = bmm_oct7(chordRoot+12+fifthSize,padTarget3,55,81);\n            padTarget4 = bmm_oct7(chordRoot+12+extSize,padTarget4,60,86);\n            pad1Hz = bmm_hz(padTarget1); pad2Hz = bmm_hz(padTarget2);\n            pad3Hz = bmm_hz(padTarget3); pad4Hz = bmm_hz(padTarget4); chordHit = 1; chordAtk = 0; studioChord = 1;\n            if (hasBass == 1 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6) { bassHz = bmm_hz(chordRoot-12); bassEnv = 0.7; bassAttack = 0; studioBass = 1; }\n        }\n        // A shared suspended dominant is the last harmonic waypoint.\n        // It is introduced only at a bar boundary, before the incoming cue.\n        if (bridgeStage == 1 && bridgePivot == 0 && bridgeAge >= bridgeLength*0.18 && tick == 0) {\n            let pivotRoot10 = root+7;\n            if (bridgeTo == 2) pivotRoot10 = root+6+7;\n            if (bridgeTo == 3) {\n                let color10 = floor(bmm_gene(seedNow*23+3*131,501)*4);\n                if (color10 == 1) pivotRoot10 = root+3+7;\n                if (color10 == 2) pivotRoot10 = root+5+7;\n                if (color10 == 3) pivotRoot10 = root+7+7;\n            }\n            chordRoot = pivotRoot10; third = 5; fifthSize = 7; extSize = 14;\n            padTarget1 = bmm_oct7(chordRoot+12,padTarget1,48,72);\n            padTarget2 = bmm_oct7(chordRoot+12+third,padTarget2,52,77);\n            padTarget3 = bmm_oct7(chordRoot+12+fifthSize,padTarget3,55,81);\n            padTarget4 = bmm_oct7(chordRoot+12+extSize,padTarget4,60,86);\n            pad1Hz = bmm_hz(padTarget1); pad2Hz = bmm_hz(padTarget2);\n            pad3Hz = bmm_hz(padTarget3); pad4Hz = bmm_hz(padTarget4);\n            chordHit = 1; chordAtk = 0; studioChord = 1;\n            cadenceHold = 1; harmonyAge = 0; bridgePivot = 1;\n        }\n        let rr = bmm_gene(seedNow+evt*13,60+sceneNow);\n        let zz = bmm_gene(seedNow+evt*23,71+sceneNow);\n        let local = bmm_mod(tick,4);\n        let patternIndex = bmm_mod(evt,8+floor(dnaC*4));\n        let phraseMod = bmm_mod(phraseCount,6);\n        let themeIndex = bmm_mod(motifCursor,8);\n        if (0.35 > repetition && phraseMod == 2) themeIndex = 7-themeIndex;\n        let degree = bmm_phrase6(themeIndex,cueSeed,styleCode);\n        if (sceneNow == 5) degree = bmm_phrase6(themeIndex,seedNow+7919,styleCode);\n        if (themeIndex == 0 || themeIndex == 4) degree = chordStep+2*floor(bmm_gene(cueSeed,129+themeIndex)*3);\n        if (0.4 > repetition && phraseMod == 3) degree = 4-degree;\n        if (0.5 > repetition && phraseMod == 4) degree = bmm_themeDegree(themeIndex,cueSeed+129);\n        if (sceneNow == 5 && phraseCount > 1) degree = bmm_themeDegree(themeIndex,seedNow+129);\n        if (0.45 > melody && zz > 0.5) degree = degree+floor(rr*9)-4;\n        let note = root+24+bmm_degree(degree,effectiveMode);\n        if (themeIndex == 0 || themeIndex == 4 || (tonality > 0.8 && local == 0)) {\n            note = chordRoot+24;\n            if (rr > 0.33) note = note+third;\n            if (rr > 0.66) note = chordRoot+24+fifthSize;\n        }\n        if (cheese > 0.7 && sceneNow != 2 && sceneNow != 6) {\n            note = chordRoot+24; if (bmm_mod(themeIndex,4) == 1) note = note+third;\n            if (bmm_mod(themeIndex,4) == 2) note = note+fifthSize;\n            if (bmm_mod(themeIndex,4) == 3) note = note+12;\n        }\n        if (tension > 0.75 && rr > 0.5) note = note+1;\n        if (0.45 > tonality && rr > tonality) note = note+floor(zz*9)-4;\n        if (experimental > 0.7 && tonality > 0.45 && rr > 0.8) note = note+0.25+0.5*zz;\n        let leadTrig = 0; let bassTrig = 0; let arpTrig = 0; let counterTrig = 0;\n        let kickTrig = 0; let snareTrig = 0; let hatTrig = 0; let tomTrig = 0;\n        let bassNote = chordRoot-12; let arpNote = chordRoot+12;\n        let chordTone = bmm_mod(patternIndex,4);\n        if (chordTone == 1) arpNote = arpNote+third;\n        if (chordTone == 2) arpNote = arpNote+fifthSize;\n        if (chordTone == 3) arpNote = arpNote+extSize;\n        // 0: opening titles \u2014 long phrases and cadences; no relentless beat.\n        if (sceneNow == 0) {\n            if (tick == 0 || (tick == 10 && melody > 0.4)) leadTrig = 1;\n            if (tick == 0) bassTrig = 1;\n            if (arc > 0.4 && bmm_mod(tick,3) == 0) arpTrig = 1;\n            if (arc > 0.6 && tick == 0 && bmm_mod(bar,4) == 0) kickTrig = 1;\n            if (tick == 7 && phraseCount > 0) counterTrig = 1;\n        }\n        // 1: chase \u2014 independent 3/5/7-cell ostinatos with syncopated accents.\n        if (sceneNow == 1) {\n            let cycleSize = 3+2*floor(dnaC*3);\n            let groove = bmm_mod(styleCode+floor(bmm_gene(seedNow,117)*3),4);\n            bassTrig = local == 0 || local == 2 || (groove == 2 && local == 3);\n            arpTrig = 1;\n            if (0.25 > rhythm && bmm_mod(evt,2) != 0) arpTrig = 0;\n            let patternPos = bmm_mod(evt,cycleSize);\n            arpNote = chordRoot+12;\n            if (patternPos == 1 || patternPos == 5) arpNote = arpNote+third;\n            if (patternPos == 2 || patternPos == 4) arpNote = arpNote+fifthSize;\n            if (patternPos == 3 || patternPos == 6) arpNote = arpNote+12;\n            bassNote = chordRoot-12;\n            if (local == 2 && groove == 1) bassNote = bassNote+12;\n            if (local == 3 && groove == 2) bassNote = bassNote+7;\n            leadTrig = bmm_mod(bar,4) == 3 && (tick == 0 || tick == 6 || tick == 11);\n            kickTrig = tick == 0 || tick == 8 || tick == 10;\n            if (groove == 0) kickTrig = local == 0;\n            if (groove == 1) kickTrig = tick == 0 || tick == 3 || tick == 6 || tick == 8 || tick == 11;\n            if (groove == 2) kickTrig = tick == 0 || tick == 6 || tick == 8 || tick == 13;\n            if (groove == 3) kickTrig = tick == 0 || tick == 2 || tick == 7 || tick == 8 || tick == 10 || tick == 14;\n            snareTrig = tick == 4 || tick == 12;\n            if (meter == 14) snareTrig = tick == 4 || tick == 10;\n            hatTrig = 1;\n            tomTrig = tick >= meter-3 && bmm_mod(bar,4) == 3;\n            if (bmm_mod(bar,4) == 3 && tick == meter-2) snareTrig = 1;\n        }\n        // 2: alien encounter \u2014 completely independent free-time event scheduler below.\n        // 3: love scene \u2014 separate elastic phrase scheduler below, sparse bass.\n        if (sceneNow == 3) {\n            bassTrig = tick == 0 && bmm_mod(bar,2) == 0;\n            if (hasLead == 0 && hasArp == 1) {\n                arpTrig = tick == 0 || tick == 4 || tick == 9;\n                arpNote = chordRoot+12+bmm_degree(bmm_themeDegree(bmm_mod(evt,8),cueSeed),effectiveMode);\n            }\n        }\n        // 4: final battle \u2014 thematic antiphony, odd meters and dramatic attacks.\n        if (sceneNow == 4) {\n            bassTrig = bmm_mod(evt,3) == 0 || tick == 0;\n            arpTrig = bmm_mod(evt,5) == 0 || (rhythm > 0.5 && local == 2);\n            leadTrig = (tick == 0 || tick == 3 || tick == 9) && bmm_mod(bar,2) == 0;\n            counterTrig = (tick == 2 || tick == 7 || tick == 11) && bmm_mod(bar,2) == 1;\n            kickTrig = tick == 0 || tick == 6 || tick == 10;\n            snareTrig = tick == 4 || tick == meter-4;\n            hatTrig = bmm_mod(tick,2) == 0 && rr > 0.2;\n            tomTrig = tick >= meter-3;\n        }\n        // 5: end credits \u2014 recapitulation of shared film material, broader resolutions.\n        if (sceneNow == 5) {\n            leadTrig = tick == 0 || tick == 6 || tick == 12;\n            bassTrig = tick == 0 || tick == 8;\n            arpTrig = bmm_mod(tick,4) == 2;\n            counterTrig = tick == 10 && phraseCount > 0;\n            kickTrig = tick == 0; snareTrig = tick == 8 && arc > 0.5;\n            hatTrig = bmm_mod(tick,4) == 0 && arc > 0.4;\n        }\n        // 6: suspense \u2014 pedal, irregular free-time gestures, sparse clock events.\n        if (sceneNow == 6) {\n            bassNote = root-12; bassTrig = tick == 0 && bmm_mod(bar,3) == 0;\n        }\n        // 7: hero arrives \u2014 compound-meter fanfare with staggered brass responses.\n        if (sceneNow == 7) {\n            leadTrig = tick == 0 || tick == 3 || tick == 6;\n            counterTrig = tick == 9;\n            bassTrig = tick == 0 || tick == 6;\n            kickTrig = tick == 0; tomTrig = tick == meter-2;\n            note = root+24+bmm_degree(bmm_mod(motifCursor,4)*2,effectiveMode);\n        }\n        // Distinct arrangement grammars for titles and credits. A chase retains its\n        // continuous rhythmic engine, and the quiet dramatic cues retain free time.\n        if (sceneNow == 0 || sceneNow == 5) {\n            if (styleCode == 0) {\n                bassTrig = local == 0 || local == 2; arpTrig = 1;\n                kickTrig = local == 0; snareTrig = tick == 4 || tick == 12; hatTrig = local == 0 || local == 2;\n                leadTrig = tick == 0 && bmm_mod(bar,2) == 1; counterTrig = 0;\n                arpNote = chordRoot+12+bmm_mod(tick,3)*7;\n            }\n            if (styleCode == 1) {\n                bassTrig = tick == 0 || tick == 3 || tick == 6 || tick == 8 || tick == 11 || tick == 14;\n                arpTrig = local == 2 || local == 3; leadTrig = tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 14;\n                kickTrig = tick == 0 || tick == 6 || tick == 8 || tick == 11; snareTrig = tick == 4 || tick == 12; hatTrig = 1;\n            }\n            if (styleCode == 2) {\n                bassTrig = tick == 0 || tick == 3 || tick == 7 || tick == 8 || tick == 10 || tick == 13 || tick == 15;\n                if (tick == 7 || tick == 13) bassNote = bassNote+12;\n                if (tick == 3 || tick == 15) bassNote = bassNote+fifthSize;\n                arpTrig = local == 1 || local == 3; leadTrig = tick == 2 || tick == 5 || tick == 11;\n                kickTrig = tick == 0 || tick == 3 || tick == 7 || tick == 10; snareTrig = tick == 4 || tick == 12; hatTrig = 1;\n            }\n            if (styleCode == 3) {\n                bassTrig = tick == 0; arpTrig = bmm_mod(tick,3) == 0;\n                leadTrig = tick == 0 || tick == 6 || tick == 9; counterTrig = tick == 3 || tick == 12;\n                kickTrig = tick == 0 && bmm_mod(bar,2) == 0; snareTrig = 0; hatTrig = 0; tomTrig = tick == meter-2;\n            }\n            if (styleCode == 4) {\n                bassTrig = tick == 0 && bmm_mod(bar,2) == 0; arpTrig = tick == 3 || tick == 11;\n                leadTrig = tick == 7 && bmm_mod(bar,3) == 1; counterTrig = tick == meter-2 && bmm_mod(bar,3) == 2;\n                kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\n            }\n            if (styleCode == 5) {\n                bassTrig = tick == 0 && bmm_mod(bar,4) == 0; arpTrig = tick == 5 && bmm_mod(bar,2) == 0;\n                leadTrig = tick == 0 && bmm_mod(bar,2) == 1; counterTrig = tick == 9 && bmm_mod(bar,2) == 0;\n                kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\n            }\n            if (styleCode == 6) {\n                bassTrig = local == 0 || local == 1 || local == 3; arpTrig = bmm_mod(evt,3) == 0;\n                leadTrig = tick == 0 || tick == 7; kickTrig = tick == 0 || tick == 2 || tick == 6 || tick == 8 || tick == 13;\n                snareTrig = tick == 4 || tick == 12 || (tick == 15 && bmm_mod(bar,4) == 3); hatTrig = 1;\n                tomTrig = tick == meter-2;\n            }\n            if (styleCode == 7) {\n                bassTrig = tick == 0 || tick == 6; arpTrig = tick == 2 || tick == 5 || tick == 8 || tick == 11;\n                leadTrig = tick == 0 || tick == 5 || tick == 9; counterTrig = tick == 11;\n                kickTrig = tick == 0 || tick == 8; snareTrig = tick == 6; hatTrig = local == 2;\n            }\n        }\n        if (styleCode == 2 && (sceneNow == 0 || sceneNow == 5 || sceneNow == 1)) { if (local == 1 || local == 3) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\n        if (styleCode == 1 && (sceneNow == 0 || sceneNow == 5)) { if (local == 2) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\n        if (styleCode == 4 || styleCode == 6) { if (tick == 0 || tick == 7 || tick == 11) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\n        // Film character modifies the composition, not simply the playback speed.\n        if (filmKind == 5 && sceneNow != 2 && sceneNow != 6 && sceneNow != 3) {\n            if (tick == 3 || tick == 11) bassTrig = 1;\n            if (tick == 6 && rr > 0.3) arpTrig = 1;\n        }\n        if (filmKind == 0 && sceneNow != 0 && sceneNow != 5 && sceneNow != 1 && sceneNow != 4 && sceneNow != 7) { kickTrig = 0; snareTrig = 0; hatTrig = 0; }\n        if (filmKind == 1 && sceneNow == 6) bassNote = root-12;\n        if (0.2 > organization && sceneNow != 1 && sceneNow != 4) {\n            if (rr > 0.5) leadTrig = 0;\n            if (zz > 0.6) arpTrig = 0;\n        }\n        if (rhythm > 0.85 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6) { if (tick == 7 || tick == 15) kickTrig = 1; }\n        if (sceneNow != 2 && sceneNow != 3 && sceneNow != 6) {\n            if (danger > 0.65) {\n                if (local == 2 || (danger > 0.85 && local == 3)) bassTrig = 1;\n                if (local == 1 || local == 3) arpTrig = 1;\n                if (tick == 7 || tick == 15) kickTrig = 1;\n                if (danger > 0.85 && bmm_mod(bar,2) == 1 && tick >= meter-3) tomTrig = 1;\n            }\n            if (0.18 > danger && sceneNow != 1) { if (local != 0) arpTrig = 0; if (tick != 0) kickTrig = 0; tomTrig = 0; }\n        }\n        if (complexity > 0.8 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6 && rr > 0.67) {\n            if (bmm_mod(evt,5) == 0) counterTrig = 1;\n            if (bmm_mod(evt,7) == 0) arpTrig = 1;\n        }\n        if (0.18 > complexity && sceneNow != 1) { if (local != 0) arpTrig = 0; counterTrig = 0; }\n        // Song-form arrangement and explicit rhythmic melodic phrases.\n        // Quiet alien/suspense cues retain separate free-time gestures.\n        let composed = 0;\n        let noteHold = 0;\n        let slot = -1;\n        let themeScene = sceneNow;\n        if (sceneNow == 5) themeScene = 0;\n        let phrasePart = formPart;\n        if (formPart == 0 || formPart == 4) phrasePart = 1;\n        let pattern = floor(bmm_gene(seedNow+themeScene*7919+phrasePart*1103,359)*4);\n        if (sceneNow != 2 && sceneNow != 6) {\n            leadTrig = 0;\n            slot = bmm_slot7(tick,meter,pattern);\n            if (sceneNow == 1 && formPart == 0 && bmmSectionBar == 0) slot = -1;\n            if (formPart == 0 && bmmSectionBar == 0) slot = -1;\n            if (formPart == 0 && 2 > bmmSectionBar && slot > 0) slot = -1;\n            if (formPart == 3 && development > 0.3 && slot > 1) slot = -1;\n            if (formPart == 4 && bmmSectionBar >= 2 && slot > 0) slot = -1;\n            if (sceneNow == 1 && bmm_mod(bmmSectionBar,4) == 3 && slot == 3) slot = -1;\n            if (sceneNow == 3 && bmm_mod(bmmSectionBar,2) == 1 && slot == 3) slot = -1;\n            if (formPart != 4 && bmm_mod(bmmSectionBar,4) == 3 && slot == 2 && melody > 0.5) slot = -1;\n            if (0.3 > theme && slot > 0 && slot != 2) slot = -1;\n            if (0.18 > theme && bmm_mod(bmmSectionBar,2) == 1) slot = -1;\n            if (theme > 0.03 && slot >= 0) {\n                let phraseIdx = bmm_mod(bmmSectionBar,4)*4+slot;\n                degree = bmm_hook7(seedNow,themeScene,phrasePart,phraseIdx);\n                if (formPart == 3 && development > 0.3) degree = 5-degree;\n                let melodyBase = root+24;\n                if (melodyBase > 74) melodyBase = melodyBase-12;\n                note = melodyBase+bmm_degree(degree,effectiveMode);\n                if (formPart == 2 && development > 0.3) note = note+3;\n                if (slot == 0 || slot == 2 || melody > 0.85) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                if (bmm_mod(bmmSectionBar,4) == 3 && slot == 3) note = bmm_oct7(chordRoot,note,55,88);\n                if (formPart == 4 && bmmSectionBar >= 2) note = bmm_oct7(root,72,55,88);\n                if (cheese > 0.75 && slot == 1) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                if (tension > 0.85 && slot == 1) note = note+1;\n                if (tonalCue12 == 1) {\n                    degree = bmm_phrase12(seedNow,tonalScene12,phrasePart,bmmSectionBar,slot);\n                    let base12 = root+24;\n                    if (sceneNow == 4) base12 = base12+3;\n                    if (sceneNow == 7) base12 = base12+7;\n                    base12 = bmm_oct7(base12,69,60,76);\n                    note = base12+bmm_degree(degree,effectiveMode);\n                    // Strong beats land on chord tones; weaker beats are\n                    // neighboring notes, keeping the phrase singable.\n                    let near12 = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                    if (slot == 0 || slot == 2 || bmm_mod(bmmSectionBar,4) == 3 && slot == 3) note = near12;\n                    else if (abs(note-near12) > 2) note = near12;\n                    if (bmmSectionBar > 0) note = bmm_oct7(note,lastMelody,55,88);\n                    if (bmmSectionBar == partLength-1 && slot == 3 || formPart == 4 && bmmSectionBar >= 2) note = bmm_oct7(chordRoot,note,55,88);\n                }\n                let nextSlot = slot+1;\n                if (formPart == 4 && bmmSectionBar >= 2) nextSlot = 4;\n                if (formPart == 3 && development > 0.3 && slot == 1) nextSlot = 4;\n                if (bmm_mod(bmmSectionBar,4) == 3 && slot == 1 && melody > 0.5) nextSlot = 3;\n                let span = max(1,bmm_slotTime7(meter,pattern,nextSlot)-tick);\n                noteHold = span*60/(beatTempo*4)*(0.5+0.47*melody)*(1-0.22*danger);\n                if (formPart == 4 && bmmSectionBar >= 2) noteHold = span*60/(beatTempo*4)*0.96;\n                composed = 1; leadTrig = 1;\n            }\n            // A returns in the same register with the same material.\n            // B introduces a new phrase and chord grammar; C strips accompaniment.\n            if (development > 0.3) {\n                if (formPart == 0) { if (sceneNow != 1) { counterTrig = 0; if (bmmSectionBar == 0) { hatTrig = 0; snareTrig = 0; } } }\n                if (formPart == 2) { if (sceneNow != 1 && sceneNow != 4 && local == 1) arpTrig = 1; }\n                if (formPart == 3) {\n                    counterTrig = 0;\n                    if (sceneNow != 1 && sceneNow != 4) { arpTrig = 0; hatTrig = 0; snareTrig = 0; if (hasBed == 1 && hasLead == 1) bassTrig = 0; }\n                    if (sceneNow == 1 || sceneNow == 4) { if (local == 1 || local == 3) arpTrig = 0; hatTrig = local == 0 || local == 2; }\n                }\n                if (formPart == 4) { counterTrig = 0; if (bmmSectionBar >= 2) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; arpTrig = 0; } }\n            }\n            if (composed && hasLead == 1) counterTrig = 0;\n        }\n        // Two purpose-built cue grammars override only their own event choices.\n        if (sceneNow == 3) {\n            leadTrig = 0; bassTrig = 0; arpTrig = 0; counterTrig = 0;\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\n            composed = 0;\n            let loveBar = bmm_mod(bmmSectionBar,8);\n            let loveSlot = -1;\n            if (tick == 0) loveSlot = 0;\n            if (tick == floor(meter*0.5)) loveSlot = 1;\n            if (tick == floor(meter*0.75) && bmm_mod(loveBar,2) == 0) loveSlot = 2;\n            if (loveBar == 7 || bmmSectionBar == partLength-1 || formPart == 4) { if (tick != 0) loveSlot = -1; }\n            if (formPart == 0 && bmmSectionBar == 0 && tick != floor(meter*0.5)) loveSlot = -1;\n            if (formPart == 0 && bmmSectionBar == 0 && tick == floor(meter*0.5)) loveSlot = 0;\n            if (0.25 > theme && loveSlot > 0) loveSlot = -1;\n            if (loveSlot >= 0 && theme > 0.03) {\n                degree = bmm_loveNote9(loveBar,loveSlot,quietColor,formPart);\n                let loveBase = bmm_oct7(root+quietAnchor,67,60,72);\n                note = loveBase+bmm_degree(degree,effectiveMode);\n                // Preserve passing tones and the melodic contour. Strong\n                // beats prefer a nearby chord tone, not a repeated pitch.\n                if (loveSlot == 0) {\n                    let loveTarget = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                    if (2 > abs(loveTarget-note)) note = loveTarget;\n                }\n                if (loveSlot == 2 && tonality > 0.9) {\n                    let loveTarget = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                    if (2 > abs(loveTarget-note)) note = loveTarget;\n                }\n                if (loveBar == 7 || bmmSectionBar == partLength-1 || formPart == 4) note = bmm_oct7(chordRoot,loveBase,55,88);\n                let loveSpan = meter-tick;\n                if (loveSlot == 0 && loveBar != 7 && bmmSectionBar != partLength-1 && formPart != 4 && theme >= 0.25) loveSpan = floor(meter*0.5);\n                if (loveSlot == 1 && bmm_mod(loveBar,2) == 0 && theme >= 0.25) loveSpan = floor(meter*0.25);\n                noteHold = max(1,loveSpan)*60/(beatTempo*4)*(0.76+0.22*melody);\n                composed = 1; leadTrig = 1;\n            }\n            if (tick == 0 || (formPart == 2 && tick == floor(meter*0.5))) {\n                bassTrig = 1; bassNote = chordRoot-12;\n                if (tick != 0) bassNote = bassNote+7;\n            }\n            if (hasLead == 1 && hasArp == 1 && orchestration > 0.25) {\n                if (tick == floor(meter*0.25) || tick == floor(meter*0.75) || (formPart == 2 && tick == floor(meter*0.5))) {\n                    arpTrig = 1; arpNote = bmm_oct7(chordRoot+third,60,48,72);\n                    if (tick >= floor(meter*0.5)) arpNote = bmm_oct7(chordRoot+fifthSize,64,48,76);\n                }\n            }\n            if (rhythm > 0.65 && formPart == 2) { kickTrig = tick == 0; hatTrig = tick == floor(meter*0.5); }\n            if (formPart == 4 && bmmSectionBar >= 2) arpTrig = 0;\n            if (hasBed == 1 && tick == 0) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n        }\n        if (sceneNow == 2) {\n            leadTrig = 0; bassTrig = 0; arpTrig = 0; counterTrig = 0;\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\n            composed = 0;\n            let alienBar = bmm_mod(bmmSectionBar,4);\n            let signalSlot = -1;\n            if (formPart == 0 || formPart == 1) {\n                if (alienBar == 0 && tick == 0) signalSlot = 0;\n                if (alienBar == 0 && tick == 10) signalSlot = 1;\n                if (alienBar == 1 && tick == 4) signalSlot = 2;\n                if (formPart == 1 && alienBar == 2 && tick == 0) signalSlot = 0;\n                if (formPart == 1 && alienBar == 3 && tick == 4) signalSlot = 2;\n            }\n            if (formPart == 2) {\n                if (tick == 0) signalSlot = 0;\n                if (tick == 5) signalSlot = 1;\n                if (tick == 11) signalSlot = 2;\n            }\n            if (formPart == 3) {\n                if (alienBar == 0 && tick == 0) signalSlot = 0;\n                if (alienBar == 0 && tick == 8) signalSlot = 1;\n                if (alienBar == 1 && tick == 0) signalSlot = 2;\n                if (alienBar == 2 && tick == 0) signalSlot = 0;\n                if (alienBar == 3 && tick == 0) signalSlot = 2;\n            }\n            if (formPart == 4 && alienBar == 0 && tick == 0) signalSlot = 0;\n            if (formPart == 4 && alienBar == 1 && tick == 8) signalSlot = 2;\n            if (0.30 > theme && signalSlot == 1) signalSlot = -1;\n            if (signalSlot >= 0 && theme > 0.03) {\n                let signalRoot = bmm_oct7(root+quietAnchor,70,60,78);\n                note = signalRoot+bmm_alienSignal9(quietColor,signalSlot,formPart);\n                if (formPart == 2 && tension > 0.75 && signalSlot == 1) note = note+1;\n                if (formPart == 3 && signalSlot == 2) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\n                noteHold = (60/beatTempo)*(0.55+0.7*melody);\n                if (formPart == 3 || signalSlot == 2) noteHold = noteHold*1.6;\n                composed = 1; leadTrig = 1;\n                if (formPart == 2 && hasLead == 1 && hasArp == 1 && signalSlot == 2) {\n                    arpTrig = 1; arpNote = note-12;\n                }\n            }\n            if (tick == 0 && (alienBar == 0 || formPart == 2 || formPart == 3 && alienBar == 2)) {\n                bassTrig = 1; bassNote = chordRoot-12;\n            }\n            if (hasLead == 1 && hasArp == 1 && formPart == 2 && (tick == 3 || tick == 9 || tick == 14)) {\n                arpTrig = 1; arpNote = bmm_oct7(chordRoot+fifthSize,60,48,72);\n                if (tick == 9) arpNote = arpNote+1;\n            }\n            if (formPart == 2 && alienBar == 0 && tick == 0 && danger > 0.45) hitEnv = 0.65;\n            if (hasBed == 1 && tick == 0 && (alienBar == 0 || formPart == 2)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n        }\n        // The battle has interlocking rhythmic accents, space for dramatic\n        // calls, and a rising rally rather than continuously maximal activity.\n        if (sceneNow == 4) {\n            leadTrig = 0; counterTrig = 0; composed = 0;\n            let battleBar13 = bmm_mod(bmmSectionBar,4);\n            let batAccent13 = tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 13;\n            if (battleKind13 == 1) batAccent13 = tick == 0 || tick == 3 || tick == 7 || tick == 9 || tick == 12;\n            if (battleKind13 == 2) batAccent13 = tick == 0 || tick == 2 || tick == 5 || tick == 8 || tick == 11 || tick == 14;\n            bassTrig = batAccent13;\n            arpTrig = bmm_mod(tick,2) == 0 || batAccent13;\n            kickTrig = batAccent13;\n            snareTrig = tick == 4 || tick == meter-4;\n            hatTrig = bmm_mod(tick,2) == 0;\n            tomTrig = 0;\n            bassNote = bmm_oct7(chordRoot,36,28,48);\n            if (tick == 6 || tick == 10 || tick == 11) bassNote = bassNote+fifthSize;\n            if (tick == meter-3 && rhythm > 0.55) bassNote = bassNote+12;\n            arpNote = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,bmm_mod(floor(tick/2)+battleBar13,4)),64,52,79);\n            if (formPart == 0) {\n                arpTrig = bmm_mod(tick,4) == 2; bassTrig = tick == 0 || tick == 8;\n                kickTrig = tick == 0 || tick == 10; snareTrig = tick == meter-4 && battleBar13 >= 2;\n                hatTrig = bmm_mod(tick,4) == 0 && battleBar13 >= 2;\n            }\n            if (formPart == 2) {\n                if (danger > 0.48) arpTrig = 1;\n                if (battleBar13 == 3 && tick >= meter-3) tomTrig = 1;\n            }\n            if (formPart == 3) {\n                if (bmmSectionBar == 0 && 8 > tick) { bassTrig = tick == 0; arpTrig = 0; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; }\n                else { arpTrig = 1; hatTrig = 1; }\n                if (battleBar13 == 3 && tick >= meter-4) tomTrig = 1;\n                if (bmmSectionBar == 7 && tick >= meter-4) { bassTrig = 0; arpTrig = 0; kickTrig = 0; hatTrig = 0; snareTrig = 0; tomTrig = 0; }\n            }\n            if (formPart == 4) {\n                bassTrig = tick == 0 || tick == 8; arpTrig = bmm_mod(tick,2) == 0;\n                kickTrig = tick == 0 || tick == 8; snareTrig = tick == 4 || tick == 12;\n                hatTrig = bmm_mod(tick,2) == 0;\n                if (bmmSectionBar >= 2) { bassTrig = tick == 0; arpTrig = tick == 0 || tick == 4; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; }\n            }\n            if (0.28 > rhythm && !batAccent13) arpTrig = 0;\n            if (0.18 > rhythm && tick != 0) { bassTrig = 0; arpTrig = 0; }\n            // Theme fragments return as rhythmically distinctive calls.\n            let batSlot13 = -1;\n            if (tick == 0) batSlot13 = 0;\n            if (tick == 3) batSlot13 = 1;\n            if (tick == 8) batSlot13 = 2;\n            if (tick == meter-3 && battleBar13 == 3) batSlot13 = 3;\n            if (formPart == 0 && battleBar13 != 3) batSlot13 = -1;\n            if (formPart == 2 && bmm_mod(battleBar13,2) == 1 && tick != 0) batSlot13 = -1;\n            if (formPart == 3 && bmmSectionBar == 7 && tick >= meter-4) batSlot13 = -1;\n            if (formPart == 4 && bmmSectionBar >= 2 && tick != 0) batSlot13 = -1;\n            if (theme > 0.03 && batSlot13 >= 0) {\n                let bt13 = chordRoot;\n                if (batSlot13 == 1) bt13 = chordRoot+third;\n                if (batSlot13 == 2) bt13 = chordRoot+fifthSize;\n                if (batSlot13 == 3) bt13 = chordRoot+12;\n                if (battleKind13 == 1 && batSlot13 == 0) bt13 = chordRoot+fifthSize;\n                if (battleKind13 == 2 && batSlot13 == 1) bt13 = chordRoot+fifthSize;\n                note = bmm_oct7(bt13,70+4*(formPart == 3),57,88);\n                if (formPart == 4 && bmmSectionBar >= 1) note = bmm_oct7(root,76,60,88);\n                degree = 0; composed = 1; leadTrig = 1;\n                noteHold = 60/beatTempo*(0.48+0.3*melody);\n                if (batSlot13 == 2) noteHold = 60/beatTempo*(1+0.5*melody);\n                if (formPart == 4 && bmmSectionBar >= 2) noteHold = 60/beatTempo*3.8;\n            }\n            if (hasArp == 0 && hasBass == 1 && arpTrig && !bassTrig && rhythm > 0.4) { bassTrig = 1; bassNote = bassNote+12; }\n            if (hasBed == 1 && batAccent13 && (formPart == 2 || formPart == 3) && tick != 0 && !(formPart == 3 && bmmSectionBar == 7 && tick >= meter-4)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n            if (formPart == 3 && bmmSectionBar == 1 && tick == 0 || formPart == 4 && bmmSectionBar == 1 && tick == 0) hitEnv = 0.95;\n        }\n        // A recognizable shared eight-bar theme: opening's A section and\n        // credits use the same motif and harmonization, in major at the end.\n        if (titleActive13) {\n            leadTrig = 0; composed = 0; counterTrig = 0;\n            let tb13 = bmm_mod(bmmSectionBar,8);\n            let tc13 = 0;\n            if (formPart == 2 || formPart == 3) tc13 = 1;\n            let u14 = floor(meter*0.25);\n            let v14 = floor(meter*0.5);\n            let w14 = floor(meter*0.75);\n            if (titleRhythm13 == 1) u14 = floor(meter*0.375);\n            if (titleRhythm13 == 2) { u14 = floor(meter*0.1875); v14 = floor(meter*0.375); }\n            if (tb13 == 1 || tb13 == 5) { u14 = floor(meter*0.375); v14 = floor(meter*0.5); }\n            if (tb13 == 3) { u14 = floor(meter*0.5); v14 = meter; }\n            if (tb13 == 7 || formPart == 4) { u14 = meter; v14 = meter; }\n            let ts13 = -1;\n            let next13 = meter;\n            if (tick == 0) { ts13 = 0; next13 = u14; }\n            if (tick == u14) { ts13 = 1; next13 = v14; }\n            if (tick == v14) ts13 = 2;\n            if ((tb13 == 1 || tb13 == 5 || tb13 == 2 && tc13 == 1) && formPart != 4) {\n                if (tick == v14) next13 = w14;\n                if (tick == w14) ts13 = 3;\n            }\n            if (formPart == 3 && tick != 0) ts13 = -1;\n            if (formPart == 4 && tb13 == 3) ts13 = -1;\n            if (theme > 0.03 && ts13 >= 0) {\n                let titleScale13 = titleMode13;\n                if (sceneNow == 5) titleScale13 = 1;\n                degree = bmm_line14(tb13,ts13,tc13);\n                if (tc13 == 0 && (tb13 == 0 || tb13 == 4)) degree = bmm_cell14(titleKind13,ts13);\n                if (formPart == 4) { degree = 7; if (tb13 == 0) degree = 5; if (tb13 == 1) degree = 6; }\n                if (tc13 == 0 && tb13 == 7) degree = 0;\n                if (tc13 == 0 && tb13 == 4 && ts13 == 2 && (titleKind13 == 1 || titleKind13 == 2)) degree = 4;\n                let home14 = bmm_oct7(root,65,60,71);\n                note = home14+bmm_degree(degree,titleScale13);\n                if (chordStep == 4 && degree == 6 && titleScale13 == 0) note = note+1;\n                let gate14 = 0.78+0.19*melody;\n                if (tb13 == 3 || tb13 == 7) gate14 = 0.73;\n                if (formPart == 4 && tb13 == 2) gate14 = 1.55;\n                noteHold = max(1,next13-tick)*60/(beatTempo*4)*gate14;\n                composed = 1; leadTrig = 1;\n            }\n            if (sceneNow == 0) {\n                bassNote = bmm_oct7(chordRoot,36,28,47);\n                bassTrig = tick == 0 || (tick == floor(meter*0.5) && rhythm > 0.48);\n                arpTrig = tick == floor(meter*0.75) && complexity > 0.4;\n                arpNote = bmm_oct7(chordRoot+fifthSize,58,50,66);\n                if (4 > cueBar) { hatTrig = 0; snareTrig = 0; tomTrig = 0; kickTrig = 0; }\n            }\n            if (sceneNow == 5) {\n                bassTrig = tick == 0 || tick == 4 || tick == 8 || tick == 12;\n                bassNote = bmm_oct7(chordRoot,36,28,47);\n                if (tick == 4 || tick == 12) bassNote = bassNote+fifthSize;\n                arpTrig = bmm_mod(tick,2) == 0;\n                if (formPart == 2) arpTrig = bmm_mod(tick,4) == 2;\n                arpNote = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(tick/2)+tb13),65,52,79);\n                kickTrig = tick == 0 || tick == 8 || tick == 10;\n                snareTrig = tick == 4 || tick == 12; hatTrig = bmm_mod(tick,2) == 0; tomTrig = tb13 == 7 && tick >= meter-3;\n                if (styleCode == 3 || styleCode == 5 || styleCode == 7) { kickTrig = tick == 0 || tick == 8; hatTrig = bmm_mod(tick,4) == 0; }\n                if (formPart == 4 && bmmSectionBar >= 2) { bassTrig = tick == 0; arpTrig = tick == 0 || tick == 4; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\n                if (0.18 > rhythm && tick != 0) { bassTrig = 0; arpTrig = 0; }\n                if (hasBed == 1 && tick == 0) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n            }\n        }\n        // Suspense: a recognizable pedal/pulse cell, no wandering lead tune.\n        if (sceneNow == 6) {\n            leadTrig = 0; counterTrig = 0; bassTrig = 0; arpTrig = 0;\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; composed = 0;\n            let susBar12 = bmm_mod(bmmSectionBar,4);\n            let susPulse12 = 0;\n            let susStep12 = floor(tick/2);\n            if (suspenseKind12 == 0) {\n                if (formPart == 1 && (tick == 0 || tick == 8)) susPulse12 = 1;\n                if (formPart == 2 && bmm_mod(tick,4) == 0) susPulse12 = 1;\n            }\n            if (suspenseKind12 == 1) {\n                if (formPart != 0 && bmm_mod(tick,2) == 0) susPulse12 = 1;\n                if (formPart == 0 && bmm_mod(tick,4) == 0) susPulse12 = 1;\n                if (formPart == 2 && danger > 0.65) { susPulse12 = 1; susStep12 = tick; }\n            }\n            if (suspenseKind12 == 2) {\n                if (tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 13) susPulse12 = 1;\n                if (formPart == 0 && tick != 0 && tick != 10) susPulse12 = 0;\n                susStep12 = floor(tick/3);\n            }\n            if (suspenseKind12 == 3) {\n                if (tick == 0 || tick == 3 || tick == 8 || tick == 11) susPulse12 = 1;\n                if (formPart == 2 && (tick == 6 || tick == 14)) susPulse12 = 1;\n            }\n            if (0.18 > rhythm && tick != 0) susPulse12 = 0;\n            if (formPart == 3 && tick != 0 && tick != 8) susPulse12 = 0;\n            if (formPart == 4 && bmmSectionBar >= 2) susPulse12 = 0;\n            let pedal12 = bmm_susPulse12(suspenseKind12,susStep12,formPart,tension);\n            bassNote = bmm_oct7(root,37,31,47)+pedal12;\n            arpNote = bmm_oct7(root,48,40,55)+pedal12;\n            if (hasArp == 1 && susPulse12 == 1) arpTrig = 1;\n            if (hasArp == 0 && susPulse12 == 1) bassTrig = 1;\n            if (hasBass == 1 && tick == 0) { bassTrig = 1; bassNote = bmm_oct7(root,35,28,44); }\n            // Isolated upper semitone/tritone calls, especially in the build.\n            if (hasLead == 1 && theme > 0.2 && ((formPart == 1 && susBar12 == 3 && tick == 10) || (formPart == 2 && susBar12 == 1 && tick == 6) || (formPart == 2 && susBar12 == 3 && tick == 12))) {\n                note = bmm_oct7(chordRoot+fifthSize,76,64,86);\n                if (susBar12 == 3) note = bmm_oct7(chordRoot+third,77,64,86);\n                noteHold = 60/beatTempo*(0.5+0.45*melody);\n                composed = 1; leadTrig = 1;\n            }\n            // A rare sharp hit is a structural punctuation, not random noise.\n            if (formPart == 2 && susBar12 == 3 && tick == 12 || formPart == 3 && bmmSectionBar == 0 && tick == 0) {\n                hitEnv = 0.55+0.4*danger;\n                if (hasKit == 1 && rhythm > 0.22) tomTrig = 1;\n                if (hasBed == 1) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n            }\n            if (suspenseKind12 == 3 && hasKit == 1 && rhythm > 0.32 && (tick == 0 || tick == 3) && formPart != 4) kickTrig = 1;\n        }\n        // Thin the outgoing attacks and gradually introduce the new pulse.\n        // Recall the first three attacks over the local triad.\n        let recall14 = bmm_mod(cueBar,4);\n        if ((sceneNow == 1 || sceneNow == 7 || sceneNow == 4 && formPart != 0) && recall14 == 0 && theme > 0.03) {\n            leadTrig = 0; counterTrig = 0; composed = 0;\n            let slot14 = -1;\n            let t14 = floor(meter*0.25);\n            let q14 = floor(meter*0.5);\n            if (titleRhythm13 == 1) t14 = floor(meter*0.375);\n            if (titleRhythm13 == 2) { t14 = floor(meter*0.1875); q14 = floor(meter*0.375); }\n            if (tick == 0) slot14 = 0;\n            if (tick == t14) slot14 = 1;\n            if (tick == q14) slot14 = 2;\n            if (slot14 >= 0) {\n                degree = bmm_cell14(titleKind13,slot14);\n                note = bmm_oct7(chordRoot,65,60,71);\n                if (degree == 2) note = note+third;\n                if (degree == 3) note = note+floor((third+fifthSize)*0.5);\n                if (degree == 4) note = note+fifthSize;\n                let len14 = t14;\n                if (slot14 == 1) len14 = q14-t14;\n                if (slot14 == 2) len14 = meter-q14;\n                noteHold = len14*0.8*60/(beatTempo*4);\n                leadTrig = 1; composed = 1;\n            }\n        }\n        if ((sceneNow == 1 || sceneNow == 7 || sceneNow == 4) && recall14 != 0 && leadTrig && melody > 0.4) {\n            note = bmm_oct7(note,lastMelody,59,82);\n        }\n        if (titleActive13 && hasLead == 1 && (leadTrig || formPart == 3)) arpTrig = 0;\n        if (titleActive13 && formPart == 4 && bmmSectionBar >= 2) {\n            arpTrig = 0; bassTrig = tick == 0 && bmmSectionBar == 2;\n            kickTrig = bassTrig; hatTrig = 0; tomTrig = 0; snareTrig = 0;\n        }\n        if (bridgeStage == 1 && bridgeAction10 == 0) {\n            if (bridgeEase10 > 0.35 && tick != 0) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\n            if (bridgeEase10 > 0.65 && tick != 0) { arpTrig = 0; bassTrig = 0; }\n        }\n        if (bridgeStage == 1 && bridgeEase10 > 0.75 && tick != 0) { leadTrig = 0; counterTrig = 0; }\n        if (bridgeStage == 2 && bridgeEase10 > 0 && 0.35 > bridgeEase10 && tick != 0) { hatTrig = 0; tomTrig = 0; }\n        if (0.15 > rhythm || hasKit == 0) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\n        if (hasLead == 0) {\n            if (leadTrig && hasArp == 1) { arpTrig = 1; arpNote = note; if (composed) melodicArp = 1; }\n            leadTrig = 0; counterTrig = 0;\n        }\n        if (hasBass == 0) bassTrig = 0;\n        if (hasArp == 0) arpTrig = 0;\n        // A drumless / padless cue is not forced to acquire a missing instrument.\n        // Reassign the driving figure to an existing chord or bass instrument.\n        if (sceneNow == 1 && hasArp == 0 && hasBass == 1 && rhythm > 0.2) { bassTrig = 1; if (local == 1 || local == 3) bassNote = bassNote+12; }\n        if (sceneNow != 2 && sceneNow != 3 && sceneNow != 6 && sceneNow != 4 && sceneNow != 5 && hasBed == 1 && (chordModel == 1 || chordModel == 4 || chordModel == 8 || chordModel == 9 || chordModel == 5)) {\n            if (tick == 0 || (sceneNow == 1 && (local == 0 || local == 3)) || (filmKind == 5 && local == 2)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\n        }\n        if (leadTrig && theme > 0.03 && (composed || (rr > 0.12*(1-theme) && (density > 0.35 || tick == 0)))) {\n            lastMelody = note;\n            if (lastMelody > 88) lastMelody = lastMelody-12;\n            if (55 > lastMelody) lastMelody = lastMelody+12;\n            leadHz = bmm_hz(lastMelody); leadEnv = 0.85;\n            if (sceneNow == 3) leadEnv = 0.79+0.12*(bmm_mod(bmmSectionBar,8) == 5);\n            if (sceneNow == 2) leadEnv = 0.72+0.18*(formPart == 2); leadAttack = 0; studioLead = 1; leadExcite = 1;\n            if (composed) {\n                melodyOn = 1;\n                melodyHold = noteHold;\n            }\n            motifLast = degree; motifMemory = degree; motifAccent = rr;\n            motifCursor = motifCursor+1;\n        }\n        if (bassTrig && density > 0.2) { bassHz = bmm_hz(bassNote); bassEnv = 0.45+0.45*zz; bassAttack = 0; studioBass = 1; }\n        if (arpTrig && (composed || melodicArp == 0 || 0 >= melodyHold || sceneNow == 6) && (density > 0.4 || sceneNow == 1 || sceneNow == 6 || hasLead == 0) && (rr > 0.16*(1-rhythm) || sceneNow == 1 || sceneNow == 6 || composed)) {\n            if (composed && hasLead == 0) {\n                melodicArp = 1; melodyOn = 1; melodyHold = noteHold;\n                if (arpNote > 88) arpNote = arpNote-12;\n                if (55 > arpNote) arpNote = arpNote+12;\n                motifCursor = motifCursor+1;\n            } else { melodicArp = 0; if (0.4 > repetition && sceneNow == 7) arpNote = arpNote+bmm_degree(floor(zz*3)-1,effectiveMode); }\n            if (melodicArp == 1) orchThemeNote = arpNote;\n            arpHz = bmm_hz(arpNote); arpEnv = 0.53+0.4*rr; if (sceneNow == 1 && local == 0) arpEnv = 1; arpAttack = 0; studioArp = 1; arpExcite = 1;\n        }\n        if (counterTrig && density > 0.55 && theme > 0.2) {\n            lastCounter = bmm_fit(root+19+bmm_degree(4-motifLast,effectiveMode),lastCounter,55,82);\n            counterHz = bmm_hz(lastCounter); counterEnv = 0.6; counterAttack = 0; studioCounter = 1;\n        }\n        if (kickTrig) { kickEnv = 1; kickBody = 0.92+0.08*rr; kickClick = 1; kickPhase = 0; studioKick = kickBody; }\n        if (snareTrig) { snareEnv = 0.85+0.15*rr; snareBody = 1; snareBuzz = 1; snarePhase = 0; studioSnare = snareEnv; clapEnv = 1; drumGate = 1; }\n        if (hatTrig) {\n            hatEnv = 0.24+0.28*zz; studioHat = 1;\n            if (local == 0 || local == 2) hatEnv = 0.57+0.28*zz;\n            if (local == 2 && (sceneNow == 1 || filmKind == 5)) { hatOpen = 0.6+0.3*rr; studioOpen = 1; }\n        }\n        if (tomTrig) { tomEnv = 0.9; tomPhase = 0; studioTom = tomEnv; }\n        if (tick == 0 && sceneNow == 7 && bmm_mod(bar,4) == 0) hitEnv = 0.9;\n    }\n    // Free time uses elapsed seconds, not the metric clock.\n    // Slow, sparse sound-design accents follow the contact motif's form.\n    if (sceneNow == 2 && cueTime >= nextAlien) {\n        let color9 = bmm_gene(seedNow+floor(cueTime*3),509);\n        nextAlien = cueTime+5+color9*7;\n        textureHz = bmm_hz(root+quietAnchor-12)*(1+experimental*0.012*color9);\n        textureEnv = 0.14+0.15*color9;\n        if (formPart == 2) { textureHz = bmm_hz(root+quietAnchor-6); textureEnv = 0.30+0.25*tension; }\n        if (formPart == 3 || formPart == 4) textureEnv = textureEnv*0.4;\n    }\n    // Quiet, seeded swells between the metric gestures. No random high notes.\n    if (sceneNow == 6 && cueTime >= nextSuspense) {\n        let sx12 = bmm_gene(seedNow+floor(cueTime*3),1225);\n        nextSuspense = cueTime+6+sx12*8;\n        textureHz = bmm_hz(root-12);\n        textureEnv = 0.16+0.15*tension;\n        if (formPart == 2) textureEnv = 0.3+0.2*tension;\n    }\n}\n// Procedural orchestra: independent note clocks and voice leading, never\n// modify the original five core roles. Budget grows and recedes with form.\nlet orchBudget11 = floor(orchCapacity*min(1,orchestration/0.7)+0.5);\nlet orchSection11 = 1;\nif (development > 0.15) {\n    if (formPart == 0) orchSection11 = 0.40+0.12*bmm_limit(bmmSectionBar,0,3);\n    if (formPart == 1) orchSection11 = 0.75;\n    if (formPart == 2) orchSection11 = 1;\n    if (formPart == 3) orchSection11 = 0.50;\n    if (formPart == 4) orchSection11 = 0.80;\n}\nif (sceneNow == 1 || sceneNow == 4 || sceneNow == 7) orchSection11 = min(1,orchSection11+0.22*scale);\nif (sceneNow == 2 || sceneNow == 6) orchSection11 = orchSection11*0.70;\nif (sceneNow == 3) orchSection11 = orchSection11*0.84;\nif (sceneNow == 4) { if (formPart == 0) orchSection11 = 0.42; if (formPart == 1) orchSection11 = 0.76; if (formPart == 2) orchSection11 = 0.88; if (formPart == 3 || formPart == 4) orchSection11 = 1; }\nif (sceneNow == 5) { if (formPart == 2) orchSection11 = 0.68; else orchSection11 = 1; }\norchBudget11 = floor(orchBudget11*orchSection11+0.5);\nif (sceneNow == 0 || sceneNow == 5) {\n    if (4 > cueBar || formPart == 3) orchBudget11 = min(1,orchBudget11);\n    if (formPart == 2) orchBudget11 = min(2,orchBudget11);\n    if (formPart == 4 && bmmSectionBar >= 2) orchBudget11 = 0;\n}\nlet orchOnHarmony = 0;\nif (orchBudget11 > bmm_rank11(0,orchRotation)) orchOnHarmony = 1;\nlet orchOnSub = 0;\nif (orchBudget11 > bmm_rank11(1,orchRotation)) orchOnSub = 1;\nlet orchOnArpTwo = 0;\nif (orchBudget11 > bmm_rank11(2,orchRotation)) orchOnArpTwo = 1;\nlet orchOnKeys = 0;\nif (orchBudget11 > bmm_rank11(3,orchRotation)) orchOnKeys = 1;\nlet orchOnHigh = 0;\nif (orchBudget11 > bmm_rank11(4,orchRotation)) orchOnHigh = 1;\nlet orchOnLow = 0;\nif (orchBudget11 > bmm_rank11(5,orchRotation)) orchOnLow = 1;\nlet orchOnStabs = 0;\nif (orchBudget11 > bmm_rank11(6,orchRotation)) orchOnStabs = 1;\nlet orchOnBrass = 0;\nif (orchBudget11 > bmm_rank11(7,orchRotation)) orchOnBrass = 1;\nlet orchOnMallet = 0;\nif (orchBudget11 > bmm_rank11(8,orchRotation)) orchOnMallet = 1;\nlet orchOnAux = 0;\nif (orchBudget11 > bmm_rank11(9,orchRotation)) orchOnAux = 1;\nif (hasLead == 0 && hasArp == 0) orchOnHarmony = 0;\nif (hasBass == 0) orchOnSub = 0;\nif (hasKit == 0) orchOnAux = 0;\nif (sceneNow == 6) {\n    orchOnHarmony = 0; orchOnKeys = 0; orchOnStabs = 0; orchOnBrass = 0; orchOnAux = 0;\n    if (formPart != 2) { orchOnArpTwo = 0; orchOnMallet = 0; }\n}\nif (play && sceneNow != 6 && orchTick == 1 && hasLead == 1 && orchBudget11 > 2 && complexity > 0.32 && theme > 0.2 && studioCounter == 0 && studioLead == 0 && (melodyOn == 0 || 0 >= melodyHold) && (tick == floor(meter*0.5) || tick == floor(meter*0.75)) && (formPart == 1 || formPart == 2)) {\n    lastCounter = bmm_chordnote7(lastMelody-5-bmm_mod(cueBar,3),chordRoot,third,fifthSize,extSize);\n    lastCounter = bmm_oct7(lastCounter,lastCounter,48,79);\n    counterHz = bmm_hz(lastCounter); counterEnv = 0.54; counterAttack = 0; studioCounter = 1;\n}\nlet beatSec11 = 60/max(35,beatTempo);\nlet arpPeriod11 = 2+floor(3*dnaC);\nif (organization > 0.85) arpPeriod11 = 2;\nif (complexity > 0.65 && 0.7 > organization) arpPeriod11 = 3;\nif (play) {\n    if (orchOnHarmony == 1 && ((studioLead == 1 && hasLead == 1 || studioArp == 1 && melodicArp == 1) && theme > 0.12)) {\n        let target11 = orchThemeNote-3;\n        if (hasLead == 1) target11 = lastMelody-3;\n        orchNoteHarmony = bmm_chordnote7(target11,chordRoot,third,fifthSize,extSize);\n        if (orchNoteHarmony >= target11+3) orchNoteHarmony = orchNoteHarmony-12;\n        orchHoldHarmony = max(0.22,melodyHold*0.82); orchLevelHarmony = .72; orchFireHarmony = 1;\n    }\n    if (orchOnSub == 1 && (orchTick == 1 && (tick == 0 || studioChord == 1))) {\n        orchNoteSub = bmm_oct7(chordRoot,31,24,43);\n        if (sceneNow == 6) orchNoteSub = bmm_oct7(root,31,24,43);\n        orchHoldSub = max(0.35,beatSec11*2.8); orchLevelSub = .72; orchFireSub = 1;\n    }\n    if (orchOnArpTwo == 1 && (orchTick == 1 && rhythm > 0.13 && ((sceneNow == 1 || sceneNow == 4 || sceneNow == 0 || sceneNow == 5) && bmm_mod(evt+orchRotation,arpPeriod11) == 1 || (sceneNow == 3 || sceneNow == 7) && bmm_mod(tick,4) == 2 || (sceneNow == 2 || sceneNow == 6) && tick == 7 && formPart == 2))) {\n        orchNoteArpTwo = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(evt/arpPeriod11)+orchRotation),76,65,88);\n        orchHoldArpTwo = beatSec11*(0.15+0.18*melody); orchLevelArpTwo = .68; orchFireArpTwo = 1;\n    }\n    if (orchOnKeys == 1 && (orchTick == 1 && (tick == 0 || tick == floor(meter*0.5) || (complexity > 0.62 && tick == floor(meter*0.75))))) {\n        orchNoteKeys = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(tick/4)+cueBar),60,48,72);\n        orchHoldKeys = beatSec11*(0.45+0.7*melody); orchLevelKeys = .74; orchFireKeys = 1;\n    }\n    if (orchOnHigh == 1 && (orchTick == 1 && (studioChord == 1 || tick == 0 || (formPart == 2 && tick == floor(meter*0.5))))) {\n        orchNoteHigh = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,1+bmm_mod(cueBar,3)),orchNoteHigh,69,86);\n        orchHoldHigh = beatSec11*(1.8+1.2*melody); orchLevelHigh = .66; orchFireHigh = 1;\n    }\n    if (orchOnLow == 1 && (orchTick == 1 && (studioChord == 1 || tick == floor(meter*0.25)))) {\n        orchNoteLow = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,2+bmm_mod(cueBar,2)),orchNoteLow,43,60);\n        orchHoldLow = beatSec11*(1.8+melody); orchLevelLow = .67; orchFireLow = 1;\n    }\n    if (orchOnStabs == 1 && (orchTick == 1 && rhythm > 0.25 && (sceneNow == 0 || sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || sceneNow == 7) && (bmm_mod(tick+orchRotation,8) == 3 || complexity > 0.55 && bmm_mod(tick,8) == 6))) {\n        orchNoteStabs = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,1+bmm_mod(evt,3)),64,55,77);\n        orchHoldStabs = beatSec11*0.28; orchLevelStabs = .83; orchFireStabs = 1;\n    }\n    if (orchOnBrass == 1 && (orchTick == 1 && (sceneNow == 0 || sceneNow == 4 || sceneNow == 7 || sceneNow == 5 || sceneNow == 1) && (formPart == 2 || formPart == 3 || formPart == 4) && (tick == 0 && bmm_mod(cueBar,2) == 0 || tick == floor(meter*0.75) && bmm_mod(cueBar,4) == 3))) {\n        orchNoteBrass = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,bmm_mod(cueBar+tick,3)),72,60,84);\n        orchHoldBrass = beatSec11*(0.7+0.5*melody); orchLevelBrass = .85; orchFireBrass = 1;\n    }\n    if (orchOnMallet == 1 && (orchTick == 1 && (sceneNow == 2 || sceneNow == 3 || sceneNow == 6 ? (tick == 3 || tick == 10) : bmm_mod(evt+2*orchRotation,5) == 2) && complexity > 0.16)) {\n        orchNoteMallet = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(evt/5)+cueBar),81,69,91);\n        orchHoldMallet = beatSec11*(0.25+0.3*melody); orchLevelMallet = .68; orchFireMallet = 1;\n    }\n    if (orchOnAux == 1 && (orchTick == 1 && rhythm > 0.2 && (sceneNow == 1 || sceneNow == 4 || sceneNow == 7 || sceneNow == 0 || sceneNow == 5) && (tick == 0 && bmm_mod(cueBar,2) == 0 || formPart == 2 && tick == meter-2))) {\n        orchNoteAux = bmm_oct7(chordRoot,48,36,60);\n        orchHoldAux = beatSec11*0.55; orchLevelAux = .86; orchFireAux = 1;\n    }\n}\nif (orchHoldHarmony > 0) orchHoldHarmony = max(0,orchHoldHarmony-d);\nif (0 >= orchHoldHarmony || orchOnHarmony == 0 || !play) orchLevelHarmony = orchLevelHarmony*max(0,1-d*3.4);\nif (orchHoldSub > 0) orchHoldSub = max(0,orchHoldSub-d);\nif (0 >= orchHoldSub || orchOnSub == 0 || !play) orchLevelSub = orchLevelSub*max(0,1-d*3.4);\nif (orchHoldArpTwo > 0) orchHoldArpTwo = max(0,orchHoldArpTwo-d);\nif (0 >= orchHoldArpTwo || orchOnArpTwo == 0 || !play) orchLevelArpTwo = orchLevelArpTwo*max(0,1-d*11);\nif (orchHoldKeys > 0) orchHoldKeys = max(0,orchHoldKeys-d);\nif (0 >= orchHoldKeys || orchOnKeys == 0 || !play) orchLevelKeys = orchLevelKeys*max(0,1-d*11);\nif (orchHoldHigh > 0) orchHoldHigh = max(0,orchHoldHigh-d);\nif (0 >= orchHoldHigh || orchOnHigh == 0 || !play) orchLevelHigh = orchLevelHigh*max(0,1-d*3.4);\nif (orchHoldLow > 0) orchHoldLow = max(0,orchHoldLow-d);\nif (0 >= orchHoldLow || orchOnLow == 0 || !play) orchLevelLow = orchLevelLow*max(0,1-d*3.4);\nif (orchHoldStabs > 0) orchHoldStabs = max(0,orchHoldStabs-d);\nif (0 >= orchHoldStabs || orchOnStabs == 0 || !play) orchLevelStabs = orchLevelStabs*max(0,1-d*11);\nif (orchHoldBrass > 0) orchHoldBrass = max(0,orchHoldBrass-d);\nif (0 >= orchHoldBrass || orchOnBrass == 0 || !play) orchLevelBrass = orchLevelBrass*max(0,1-d*11);\nif (orchHoldMallet > 0) orchHoldMallet = max(0,orchHoldMallet-d);\nif (0 >= orchHoldMallet || orchOnMallet == 0 || !play) orchLevelMallet = orchLevelMallet*max(0,1-d*11);\nif (orchHoldAux > 0) orchHoldAux = max(0,orchHoldAux-d);\nif (0 >= orchHoldAux || orchOnAux == 0 || !play) orchLevelAux = orchLevelAux*max(0,1-d*11);\n// A fixed, flexible synth architecture with seed-generated spectra and envelopes.\nlet wobble = sin(lfo.next(0.12+0.4*dnaF)*6.2831853);\nlet drift = sin(driftOsc.next(0.031+0.12*dnaD)*6.2831853);\nlet n = hiss.next(); let hn = (n-oldNoise)*0.5; oldNoise = n;\nnoiseLow = noiseLow+(n-noiseLow)*min(1,2000*d*6.2831853);\nlowTexture = lowTexture+(n-lowTexture)*min(1,90*d*6.2831853);\nlet digital = bmm_limit(0.5*era+0.5*production,0,1);\nlet bright = bmm_limit(0.1+0.55*synthetic+0.3*dnaE-0.25*darkness,0.05,1);\nlet bassType = bassModel;\nlet leadType = leadModel;\nlet padType = chordModel;\nlet arpType = arpModel;\nif (0.2 > synthetic && leadType == 2) leadType = 11;\nif (0.2 > synthetic && arpType == 2) arpType = 8;\nif (digital > 0.85 && leadType == 0) leadType = 1;\nsmoothLead = smoothLead+(leadHz-smoothLead)*min(1,d*(12+120*(1-melody)));\nsmoothBass = smoothBass+(bassHz-smoothBass)*min(1,d*90);\nlet ps = 4+18*movement;\npad1Smooth = pad1Smooth+(pad1Hz-pad1Smooth)*min(1,d*ps);\npad2Smooth = pad2Smooth+(pad2Hz-pad2Smooth)*min(1,d*ps);\npad3Smooth = pad3Smooth+(pad3Hz-pad3Smooth)*min(1,d*ps);\npad4Smooth = pad4Smooth+(pad4Hz-pad4Smooth)*min(1,d*ps);\nlet attack = 3+22*dnaF+35*(1-melody);\nif (sceneNow == 1 || sceneNow == 4) attack = attack*2;\nif (leadType == 4 || leadType == 8 || leadType == 1 || leadType == 9) attack = 200;\nif (leadType == 6 || leadType == 10) attack = 6;\nleadAttack = leadAttack+(1-leadAttack)*min(1,d*attack);\nbassAttack = bassAttack+(1-bassAttack)*min(1,d*90);\narpAttack = arpAttack+(1-arpAttack)*min(1,d*260);\nchordAtk = chordAtk+(1-chordAtk)*min(1,d*180);\ncounterAttack = counterAttack+(1-counterAttack)*min(1,d*(8+40*dnaE));\nlet bp = pBass.next(smoothBass); let bq = bassOscB.next(smoothBass*(1+floor(dnaC*4)));\nlet bass = bmm_voice5(bp,bq,bassType,bright,bassEnv,dnaA)*0.88+0.12*sin(subOsc.next(smoothBass*0.5)*6.2831853);\nlet ap = pArp.next(arpHz); let aqp = arpModOsc.next(arpHz*(1.41+dnaD*2.73));\nlet arp = bmm_voice5(ap,aqp,arpType,bright,arpEnv,dnaC);\nlet arpRead = arpRes.next((arpFeedback*0.945+arpExcite*n*0.45)*fade,max(1,sr/max(30,arpHz)));\narpFeedback = arpRead;\nif (arpType == 12) arp = arpRead*2.4+0.18*sin(ap*6.2831853);\narpExcite = arpExcite*max(0,1-d*170);\nlet lp = pLead.next(smoothLead*(1+wobble*(0.001+0.003*cheese)));\nlet lq = pLead2.next(smoothLead*(1+floor(dnaB*4)+0.003));\nlet metalPhase = leadMetalOsc.next(smoothLead*(2.73+dnaE));\nif (leadType == 15) lq = metalPhase;\nlet lead = bmm_voice5(lp,lq,leadType,bright,leadEnv,dnaE);\nlet leadRead = leadRes.next((leadFeedback*0.962+leadExcite*n*0.45)*fade,max(1,sr/max(30,smoothLead)));\nleadFeedback = leadRead;\nif (leadType == 12) lead = leadRead*2.4+0.18*sin(lp*6.2831853);\nleadExcite = leadExcite*max(0,1-d*160);\nlet pp1 = p1.next(pad1Smooth*(1+0.002*drift));\nlet pp2 = p2.next(pad2Smooth); let pp3 = p3.next(pad3Smooth);\nlet pp4 = extraPadL.next(pad4Smooth);\nlet qq1 = p4.next(pad1Smooth*1.004); let qq2 = p5.next(pad2Smooth*0.997);\nlet qq3 = p6.next(pad3Smooth*1.006); let qq4 = extraPadR.next(pad4Smooth*0.998);\nlet padL = (bmm_voice5(pp1,bmm_frac(pp1*2),padType,bright*0.45,chordHit,dnaD)+bmm_voice5(pp2,bmm_frac(pp2*3),padType,bright*0.45,chordHit,dnaD)+density*bmm_voice5(pp3,bmm_frac(pp3*2),padType,bright*0.4,chordHit,dnaE)+density*bmm_voice5(pp4,bmm_frac(pp4*2),padType,bright*0.3,chordHit,dnaE))/4;\nlet padR = (bmm_voice5(qq1,bmm_frac(qq1*2),padType,bright*0.45,chordHit,dnaD)+bmm_voice5(qq2,bmm_frac(qq2*3),padType,bright*0.45,chordHit,dnaD)+density*bmm_voice5(qq3,bmm_frac(qq3*2),padType,bright*0.4,chordHit,dnaE)+density*bmm_voice5(qq4,bmm_frac(qq4*2),padType,bright*0.3,chordHit,dnaE))/4;\nlet cp = counterOsc.next(counterHz); let cq = bellOsc.next(counterHz*(1.4+3*dnaE));\nlet counter = bmm_voice5(cp,cq,bmm_mod(leadType+3,12),bright,counterEnv,dnaE)*counterEnv*counterAttack;\nlet tx = textureOsc.next(textureHz); let ty = textureOscB.next(textureHz*(1.414+experimental*dnaF));\nlet texture = (sin(tx*6.2831853+(1+5*tension)*sin(ty*6.2831853))*0.7+lowTexture*0.3)*textureEnv;\n// DC blocking keeps pulse-based instruments and nonlinear stages centered.\nbassDC = bassDC+(bass-bassDC)*min(1,d*35); bass = bass-bassDC;\nleadDC = leadDC+(lead-leadDC)*min(1,d*35); lead = lead-leadDC;\narpDC = arpDC+(arp-arpDC)*min(1,d*35); arp = arp-arpDC;\nchordDCL = chordDCL+(padL-chordDCL)*min(1,d*35); padL = padL-chordDCL;\nchordDCR = chordDCR+(padR-chordDCR)*min(1,d*35); padR = padR-chordDCR;\nlet cut = 90+5600*pow(1-darkness,2)+1100*bright;\nif (styleCode == 6) cut = cut*1.6;\nif (styleCode == 5) cut = cut*0.55;\nbassFilter = bassFilter+(bass-bassFilter)*min(1,d*6.2831853*(cut*0.5+600*bassEnv));\nleadFilter = leadFilter+(lead-leadFilter)*min(1,d*6.2831853*cut);\narpFilter = arpFilter+(arp-arpFilter)*min(1,d*6.2831853*cut);\npadLowL = padLowL+(padL-padLowL)*min(1,d*6.2831853*cut*0.4);\npadLowR = padLowR+(padR-padLowR)*min(1,d*6.2831853*cut*0.4);\n// Four drum-machine-inspired kits. Explicit reset phase, sub body,\n// independent transient, noise layers, metallic closed/open hats and clap.\ndrumLow = drumLow+(n-drumLow)*min(1,d*6.2831853*550);\ndrumHigh = drumHigh+(n-drumHigh)*min(1,d*6.2831853*7200);\ndrumNoise = drumNoise+(n-drumNoise)*min(1,d*6.2831853*2700);\nlet baseKick = 46; let sweepKick = 78; let kd = 5.3; let snap = 0.19;\nif (kit == 1) { baseKick = 54; sweepKick = 130; kd = 9; snap = 0.31; }\nif (kit == 2) { baseKick = 59; sweepKick = 92; kd = 12; snap = 0.37; }\nif (kit == 3) { baseKick = 43; sweepKick = 60; kd = 4.2; snap = 0.12; }\nkickPhase = bmm_frac(kickPhase+d*(baseKick+sweepKick*kickClick*kickClick));\nlet kickRaw = sin(kickPhase*6.2831853)*kickBody;\nif (kit == 1 || kit == 2) kickRaw = kickRaw/(0.65+abs(kickRaw))*1.15;\nlet kick = kickRaw+snap*kickClick*(n*0.45+sin(kickPhase*12.5663706)*0.55);\nsnarePhase = bmm_frac(snarePhase+d*(168+42*snareBody));\nlet snBody = sin(snarePhase*6.2831853)+0.36*sin(snarePhase*10.89);\nlet snBand = (drumNoise-drumLow)*2.5;\nlet snare = 0.42*snBody*snareBody+0.9*snBand*snareBuzz;\nif (kit == 0) snare = snare*0.8+0.2*(n-drumLow)*snareBuzz;\nif (kit == 2) snare = snare+0.33*snBand*clapEnv*(0.6+0.4*sin(clapEnv*47));\nif (kit == 3) snare = 0.65*snBody*snareBody+0.55*snBand*snareBuzz;\nlet metal = sin(hatP1.next(317)*6.2831853)*sin(hatP2.next(593)*6.2831853)+sin(hatP3.next(823)*6.2831853)*sin(hatP4.next(1049)*6.2831853)+sin(hatP5.next(1439)*6.2831853)*0.5;\nlet hh = (n-drumNoise)*0.75+metal*0.28;\nif (kit == 2) hh = (n-drumLow)*0.85+metal*0.12;\nlet hat = hh*(hatEnv+0.65*hatOpen);\ntomPhase = bmm_frac(tomPhase+d*(65+110*tomEnv*tomEnv));\nlet tom = sin(tomPhase*6.2831853)*tomEnv+0.2*sin(tomPhase*12.5663706)*tomEnv*tomEnv;\nlet impact = (sin(hitOsc.next(36+60*hitEnv)*6.2831853)+0.4*sin(hitOsc2.next(93+60*hitEnv)*6.2831853))*hitEnv*hitEnv;\nlet brass = bmm_wave(brassOsc.next(pad1Smooth*0.5),0.85);\nmelodyHold = max(0,melodyHold-d);\nif (0 >= melodyHold) { melodyOn = 0; melodicArp = 0; }\nmelodyGate = melodyGate+(melodyOn-melodyGate)*min(1,d*35);\nlet expressive = (0.96-0.30*dynamics)+0.85*arc*dynamics;\nlet gpad = bmm_limit((0.2+0.8*density)*pm,0,1)*hasBed;\nif (sceneNow == 1) gpad = gpad*0.65;\nif (sceneNow == 2) gpad = gpad*0.8;\nif (sceneNow == 6) gpad = gpad*(0.72+0.28*sin(cueTime*0.23));\nbreath = breath+(gpad-breath)*min(1,d*0.8);\nswell = swell+(arc-swell)*min(1,d*0.7);\nlet bs = bassFilter*bassAttack*bassEnv*bm*0.39*mixbass*hasBass;\nlet ls = leadFilter*leadAttack*leadEnv*lm*(0.24+0.30*melodyGate)*mixlead*theme*hasLead;\nif (sceneNow != 2 && sceneNow != 6) ls = ls*(0.12+0.88*melodyGate);\nlet asig = arpFilter*arpAttack*arpEnv*am*0.22*mixarp*hasArp;\nif (sceneNow == 1) asig = asig*1.6;\nif (styleCode == 0 && sceneNow != 1) asig = asig*1.5;\nif (styleCode == 6) { bs = bs*1.18; asig = asig*1.1; }\nif (hasLead == 0 && sceneNow != 1) asig = asig*1.35;\nif (hasLead == 0 && melodicArp == 1) asig = asig*(1+0.6*theme);\nif (hasLead == 1 && melodyGate > 0.1) asig = asig*(1-0.38*melodyGate*theme);\nlet cs = counter*mixlead*theme*0.16*hasLead*(1-0.8*melodyGate);\nlet drums = dm*mixdrums*hasKit*(kick*0.54+snare*0.38+hat*0.19+tom*0.32);\nif (sceneNow == 1 || sceneNow == 4) drums = drums*1.2;\ndrums = drums*(0.72+0.56*danger);\nlet gsn = gateDelay.next(snare*dm*mixdrums*hasKit,sr*0.065)*drumGate*(0.1+digital*0.2);\nlet pads = breath*mixpad*hasBed*(0.32+0.12*scale);\nif (styleCode == 0 || styleCode == 6) pads = pads*0.45;\nif (styleCode == 1 || styleCode == 2 || styleCode == 4 || styleCode == 6 || styleCode == 7) pads = hasBed*mixpad*chordHit*chordAtk*(0.34+0.12*scale);\nif (padType == 1 || padType == 4 || padType == 5 || padType == 8 || padType == 9) pads = hasBed*mixpad*chordHit*chordAtk*(0.45+0.15*scale);\nif (styleCode == 1 || styleCode == 2 || styleCode == 6) {\n    chordGate = 1;\n    if (bmm_mod(tick,4) == 0 || bmm_mod(tick,4) == 1) chordGate = 0;\n    if (sceneNow == 2 || sceneNow == 3 || sceneNow == 6) chordGate = 1;\n    chordGateSmooth = chordGateSmooth+(chordGate-chordGateSmooth)*min(1,d*100);\n    pads = pads*chordGateSmooth;\n}\nif (sceneNow == 1 && padType != 1 && padType != 4 && padType != 8 && padType != 9 && padType != 5) pads = pads*0.5;\nif (sceneNow == 6 && hasBed == 0 && hasLead == 0 && hasBass == 1) bs = bs*1.3;\nif (tension > 0.7) pads = pads*(0.72+0.28*sin(cueTime*(2+6*tension)));\nif (sceneNow != 2 && sceneNow != 6) pads = pads*(1-0.25*melodyGate*theme);\nif (sceneNow == 3) pads = breath*mixpad*hasBed*(0.31+0.09*scale)*(1-0.32*melodyGate*theme);\nif (sceneNow == 2) pads = breath*mixpad*hasBed*(0.24+0.11*scale)*(0.65+0.35*development)*(1-0.22*melodyGate);\nif (sceneNow == 2 && formPart == 2) pads = pads*(1.12+0.15*tension);\nif (sceneNow == 2 && formPart == 4) pads = pads*(1-0.55*bmm_limit(bmmSectionBar/3,0,1));\nif (sceneNow == 6) {\n    pads = breath*mixpad*hasBed*(0.25+0.10*scale);\n    if (formPart == 2) pads = pads*(1+0.35*tension);\n    if (formPart == 4) pads = pads*0.65;\n}\nif (sceneNow == 5) pads = breath*mixpad*hasBed*(0.27+0.11*scale)*(1-0.28*melodyGate*theme);\nif (sceneNow == 4 && formPart == 4) pads = breath*mixpad*hasBed*(0.36+0.13*scale);\nlet ts = texture*mixfx*(0.16+0.2*danger);\nif (sceneNow == 2) ts = ts*0.65;\nlet fx = impact*mixfx*0.22;\n// Independent low pedal is audible even on a film without a pad bank.\n// Soft waves and slow beating provide continuity, with a controlled\n// tritone overtone at the high-tension point.\nlet susTarget12 = 0;\nif (sceneNow == 6 && play) {\n    susTarget12 = 0.58+0.30*tension;\n    if (suspenseKind12 == 0) susTarget12 = susTarget12*1.22;\n    if (formPart == 2) susTarget12 = susTarget12*1.1;\n    if (formPart == 4) susTarget12 = susTarget12*0.65;\n}\nsuspenseDrone12 = suspenseDrone12+(susTarget12-suspenseDrone12)*min(1,d*0.75);\nlet susHz12 = bmm_hz(root-12);\nlet susP12 = suspensePhase12.next(susHz12);\nlet susO12 = suspenseOver12.next(susHz12*1.503);\nlet susB12 = suspenseBeat12.next(susHz12*1.004);\nlet susD12 = (0.62*sin(susP12*6.2831853)+0.24*sin(susB12*6.2831853)+0.14*tension*sin(susO12*6.2831853));\nlet susShadeA12 = sin(suspenseShadeA12.next(bmm_hz(chordRoot+24+third))*6.2831853);\nlet susShadeB12 = sin(suspenseShadeB12.next(bmm_hz(chordRoot+24+fifthSize))*6.2831853);\nif (sceneNow == 6) {\n    ts = ts*0.48;\n    fx = impact*mixfx*(0.40+0.12*danger);\n    let susShadeLevel12 = 0.025+0.04*tension;\n    if (hasBed == 1) susShadeLevel12 = susShadeLevel12*0.25;\n    if (formPart == 0 || formPart == 4) susShadeLevel12 = susShadeLevel12*0.35;\n    fx = fx+(susShadeA12+susShadeB12)*susShadeLevel12*suspenseDrone12*mixfx;\n    fx = fx+(susShadeA12+susShadeB12)*hitEnv*hitEnv*mixfx*0.065;\n    fx = fx+susD12*suspenseDrone12*mixfx*0.23;\n}\nif ((sceneNow == 7 || sceneNow == 4) && hasLead == 1) fx = fx+brass*swell*leadEnv*mixfx*0.14*scale;\nlet chL = chorusL.next(padLowL*pads,sr*(0.016+wobble*0.003));\nlet chR = chorusR.next(padLowR*pads,sr*(0.021-wobble*0.003));\nlet bridgeRhythm10 = 1; let bridgeTheme10 = 1; let bridgeBed10 = 1;\nif (bridgeStage == 1) {\n    bridgeRhythm10 = 1-bridgeEase10*(0.76-0.38*bridgeAction10);\n    bridgeTheme10 = 1-0.48*bridgeEase10;\n    bridgeBed10 = 1+0.12*bridgeEase10;\n}\nif (bridgeStage == 2) {\n    bridgeRhythm10 = 0.3+0.7*bridgeEase10;\n    bridgeTheme10 = 0.48+0.52*bridgeEase10;\n    bridgeBed10 = 0.72+0.28*bridgeEase10;\n}\nbs = bs*bridgeRhythm10; asig = asig*bridgeRhythm10;\nls = ls*bridgeTheme10; cs = cs*bridgeTheme10;\ndrums = drums*bridgeRhythm10; gsn = gsn*bridgeRhythm10;\npads = pads*bridgeBed10;\nlet orchAudioHarmony = sin(orchOscHarmony.next(bmm_hz(orchNoteHarmony))*6.2831853)*orchLevelHarmony*0.065*bridgeTheme10*mixlead;\nlet orchAudioSub = sin(orchOscSub.next(bmm_hz(orchNoteSub))*6.2831853)*orchLevelSub*0.085*bridgeRhythm10*mixbass;\nlet orchAudioArpTwo = sin(orchOscArpTwo.next(bmm_hz(orchNoteArpTwo))*6.2831853)*orchLevelArpTwo*0.05*bridgeRhythm10*mixarp;\nlet orchAudioKeys = sin(orchOscKeys.next(bmm_hz(orchNoteKeys))*6.2831853)*orchLevelKeys*0.06*bridgeBed10*mixpad;\nlet orchAudioHigh = sin(orchOscHigh.next(bmm_hz(orchNoteHigh))*6.2831853)*orchLevelHigh*0.055*bridgeBed10*mixpad;\nlet orchAudioLow = sin(orchOscLow.next(bmm_hz(orchNoteLow))*6.2831853)*orchLevelLow*0.055*bridgeBed10*mixpad;\nlet orchAudioStabs = sin(orchOscStabs.next(bmm_hz(orchNoteStabs))*6.2831853)*orchLevelStabs*0.052*bridgeRhythm10*mixarp;\nlet orchAudioBrass = sin(orchOscBrass.next(bmm_hz(orchNoteBrass))*6.2831853)*orchLevelBrass*0.075*bridgeTheme10*mixlead;\nlet orchAudioMallet = sin(orchOscMallet.next(bmm_hz(orchNoteMallet))*6.2831853)*orchLevelMallet*0.045*bridgeRhythm10*mixarp;\nlet orchAudioAux = sin(orchOscAux.next(bmm_hz(orchNoteAux))*6.2831853)*orchLevelAux*0.055*bridgeRhythm10*mixdrums;\nlet orchPreviewL = orchAudioHarmony*0.85+orchAudioSub*0.48+orchAudioArpTwo*0.85+orchAudioKeys*0.48+orchAudioHigh*0.85+orchAudioLow*0.48+orchAudioStabs*0.85+orchAudioBrass*0.48+orchAudioMallet*0.85+orchAudioAux*0.48;\nlet orchPreviewR = orchAudioHarmony*0.48+orchAudioSub*0.85+orchAudioArpTwo*0.48+orchAudioKeys*0.85+orchAudioHigh*0.48+orchAudioLow*0.85+orchAudioStabs*0.48+orchAudioBrass*0.85+orchAudioMallet*0.48+orchAudioAux*0.85;\nlet dryL = (orchPreviewL+bs+ls+asig*0.7+cs*0.5+drums+gsn+padLowL*pads+chR*0.35+ts+fx)*expressive;\nlet dryR = (orchPreviewR+bs+ls*0.95+asig+cs+drums+gsn+padLowR*pads+chL*0.35+ts*0.8+fx)*expressive;\nechoL = delayL.next((ls+asig*0.6+cs+echoR*0.29)*fade,sr*(0.29+wobble*0.002));\nechoR = delayR.next((ls*0.8+cs+echoL*0.31)*fade,sr*(0.43-wobble*0.003));\nrvA = hallA.next((dryL*0.34+rvB*0.52+rvD*0.13)*fade,sr*0.071);\nrvB = hallB.next((dryR*0.34+rvA*0.48-rvC*0.14)*fade,sr*0.113);\nrvC = hallC.next((dryL*0.25+rvD*0.52-rvA*0.12)*fade,sr*0.163);\nrvD = hallD.next((dryR*0.25+rvC*0.48+rvB*0.13)*fade,sr*0.197);\nreverbToneL = reverbToneL+((rvA+rvC)-reverbToneL)*min(1,d*(1000+5000*digital));\nreverbToneR = reverbToneR+((rvB+rvD)-reverbToneR)*min(1,d*(1000+5000*digital));\nlet left = dryL+space*(echoL*0.6+reverbToneL*0.65);\nlet right = dryR+space*(echoR*0.6+reverbToneR*0.65);\nlet ldRate = 0.5+3*(1-melody)+5*danger;\nif (sceneNow == 3) ldRate = 0.6+1.5*dnaF;\nif (sceneNow == 6) ldRate = 1.6;\nif (melodyOn == 1 && hasLead == 1) ldRate = min(ldRate,1.25);\nlet leadRate7 = bmm_decay5(leadType,ldRate);\nif (melodyOn == 1 && hasLead == 1) leadRate7 = min(leadRate7,3.2);\nif ((sceneNow == 2 || sceneNow == 3) && melodyOn == 1) leadRate7 = min(leadRate7,0.65);\nif ((sceneNow == 5 || sceneNow == 4 && formPart == 4) && melodyOn == 1) leadRate7 = min(leadRate7,0.9);\nif (sceneNow == 0 || sceneNow == 5) {\n    if (melodyOn == 1) leadRate7 = min(leadRate7,0.72);\n    else leadRate7 = max(leadRate7,14);\n}\nleadEnv = leadEnv*max(0,1-d*leadRate7);\nlet bassRate9 = bmm_decay5(bassType,1.5+6*rhythm);\nif (sceneNow == 2 || sceneNow == 3) bassRate9 = min(bassRate9,0.9);\nif (sceneNow == 6 && hasArp == 1) bassRate9 = min(bassRate9,0.65);\nif (sceneNow == 6 && hasArp == 0) bassRate9 = max(bassRate9,6);\nbassEnv = bassEnv*max(0,1-d*bassRate9);\nlet arpRate7 = bmm_decay5(arpType,3+13*rhythm);\nif (melodicArp == 1) arpRate7 = min(arpRate7,3.2);\nif ((sceneNow == 2 || sceneNow == 3) && melodicArp == 1) arpRate7 = min(arpRate7,0.65);\nif ((sceneNow == 5 || sceneNow == 4 && formPart == 4) && melodicArp == 1) arpRate7 = min(arpRate7,0.9);\narpEnv = arpEnv*max(0,1-d*arpRate7);\nchordHit = chordHit*max(0,1-d*bmm_decay5(padType,2.7));\nkickBody = kickBody*max(0,1-d*kd); kickClick = kickClick*max(0,1-d*85);\nsnareBody = snareBody*max(0,1-d*24); snareBuzz = snareBuzz*max(0,1-d*(9+kit*2));\nclapEnv = clapEnv*max(0,1-d*12); hatOpen = hatOpen*max(0,1-d*6);\ncounterEnv = counterEnv*max(0,1-d*(0.6+3*dnaE));\ntextureEnv = textureEnv*max(0,1-d*(0.25+1.3*dnaD));\nkickEnv = kickEnv*max(0,1-d*11);\nsnareEnv = snareEnv*max(0,1-d*(8-3*digital));\nhatEnv = hatEnv*max(0,1-d*45);\ntomEnv = tomEnv*max(0,1-d*6);\nhitEnv = hitEnv*max(0,1-d*2.5);\ndrumGate = drumGate*max(0,1-d*4);\nlet target = 0; if (play) target = 1;\nfade = fade+(target-fade)*min(1,d*18);\nout1 = (left/(1+abs(left)))*fade*vol;\nout2 = (right/(1+abs(right)))*fade*vol;\n\n// Channels 1-2 remain ordinary stereo in Max. Channels 3-24 carry the\n// identical score's note targets, continuous envelopes, and onset flags.\n// The browser studio worklet consumes them as discrete channels, never audio.\nout3 = bassHz/2048;\nout4 = bassAttack*bassEnv*bm*mixbass*hasBass*expressive;\nout5 = arpHz/2048;\nout6 = arpAttack*arpEnv*am*mixarp*hasArp*expressive;\nout7 = leadHz/2048;\nout8 = leadAttack*leadEnv*lm*mixlead*theme*hasLead*(0.12+0.88*melodyGate)*expressive;\nif (sceneNow == 6) out8 = leadAttack*leadEnv*lm*mixlead*theme*hasLead*expressive*(0.22+0.78*melodyGate);\nif (sceneNow == 2 || sceneNow == 3) {\n    out6 = out6*(1+0.7*melodicArp*theme);\n    if (hasLead == 0) out6 = out6*(0.12+0.88*melodyGate);\n}\nout9 = counterHz/2048;\nout10 = counterEnv*counterAttack*theme*hasLead*(1-0.8*melodyGate)*expressive;\nout11 = pad1Hz/2048;\nout12 = pad2Hz/2048;\nout13 = pad3Hz/2048;\nout14 = pad4Hz/2048;\nout15 = pads*expressive;\nout16 = studioKick*hasKit;\nout17 = studioSnare*hasKit;\nout18 = studioHat*hatEnv*hasKit;\nout19 = studioOpen*hatOpen*hasKit;\nout20 = studioTom*hasKit;\nout21 = dm*mixdrums*hasKit*(0.72+0.56*danger)*expressive;\nout22 = (ts+fx)*expressive;\nout23 = fade*vol;\nout24 = (studioBass+2*studioArp+4*studioLead+8*studioCounter+16*studioChord+32*studioReset)/64;\n\n// Cinematic continuity metadata. The first 24 channels retain their layout.\nout4 = out4*bridgeRhythm10;\nout6 = out6*bridgeRhythm10;\nout8 = out8*bridgeTheme10;\nout10 = out10*bridgeTheme10;\nout21 = out21*bridgeRhythm10;\nout25 = (sceneNow+1)/8;\nout26 = 0;\nif (bridgeStage == 1) out26 = 0.01+0.48*bridgeProgress10;\nif (bridgeStage == 2) out26 = 0.5+0.49*bridgeProgress10;\n\n// Expanded orchestra, channels 27\u201332. Two 12-bit tokens per float32.\nlet orchTokenHarmony = bmm_pack11(orchNoteHarmony,orchLevelHarmony*bridgeTheme10*expressive,orchFireHarmony);\nlet orchTokenSub = bmm_pack11(orchNoteSub,orchLevelSub*bridgeRhythm10*expressive,orchFireSub);\nlet orchTokenArpTwo = bmm_pack11(orchNoteArpTwo,orchLevelArpTwo*bridgeRhythm10*expressive,orchFireArpTwo);\nlet orchTokenKeys = bmm_pack11(orchNoteKeys,orchLevelKeys*bridgeBed10*expressive,orchFireKeys);\nlet orchTokenHigh = bmm_pack11(orchNoteHigh,orchLevelHigh*bridgeBed10*expressive,orchFireHigh);\nlet orchTokenLow = bmm_pack11(orchNoteLow,orchLevelLow*bridgeBed10*expressive,orchFireLow);\nlet orchTokenStabs = bmm_pack11(orchNoteStabs,orchLevelStabs*bridgeRhythm10*expressive,orchFireStabs);\nlet orchTokenBrass = bmm_pack11(orchNoteBrass,orchLevelBrass*bridgeTheme10*expressive,orchFireBrass);\nlet orchTokenMallet = bmm_pack11(orchNoteMallet,orchLevelMallet*bridgeRhythm10*expressive,orchFireMallet);\nlet orchTokenAux = bmm_pack11(orchNoteAux,orchLevelAux*bridgeRhythm10*expressive,orchFireAux);\nout27 = (orchTokenHarmony+4096*orchTokenSub)/16777216;\nout28 = (orchTokenArpTwo+4096*orchTokenKeys)/16777216;\nout29 = (orchTokenHigh+4096*orchTokenLow)/16777216;\nout30 = (orchTokenStabs+4096*orchTokenBrass)/16777216;\nout31 = (orchTokenMallet+4096*orchTokenAux)/16777216;\nout32 = (1*orchOnHarmony+2*orchOnSub+4*orchOnArpTwo+8*orchOnKeys+16*orchOnHigh+32*orchOnLow+64*orchOnStabs+128*orchOnBrass+256*orchOnMallet+512*orchOnAux)/1024;\n",
                  "rnbo_extra_attributes": {
                    "code": "// B-Movie Machine v0.14 | autonomous stereo score engine\r\n// Inputs: play, scene, tension, danger, cheese, complexity, darkness,\r\n// era (1978-1990), seed, volume. All except scene/era/seed are 0..1.\r\n// Ten independently scheduled additional parts.\r\n@state suspenseKind12 = 0;\r\n@state suspenseDrone12 = 0;\r\n@state suspensePhase12 = new phasor();\r\n@state suspenseOver12 = new phasor();\r\n@state suspenseBeat12 = new phasor();\r\n@state suspenseShadeA12 = new phasor();\r\n@state suspenseShadeB12 = new phasor();\r\n@state orchCapacity = 0;\r\n@state orchRotation = 0;\r\n@state orchThemeNote = 60;\r\n@state orchNoteHarmony = 60;\r\n@state orchHoldHarmony = 0;\r\n@state orchLevelHarmony = 0;\r\n@state orchOscHarmony = new phasor();\r\n@state orchNoteSub = 60;\r\n@state orchHoldSub = 0;\r\n@state orchLevelSub = 0;\r\n@state orchOscSub = new phasor();\r\n@state orchNoteArpTwo = 60;\r\n@state orchHoldArpTwo = 0;\r\n@state orchLevelArpTwo = 0;\r\n@state orchOscArpTwo = new phasor();\r\n@state orchNoteKeys = 60;\r\n@state orchHoldKeys = 0;\r\n@state orchLevelKeys = 0;\r\n@state orchOscKeys = new phasor();\r\n@state orchNoteHigh = 60;\r\n@state orchHoldHigh = 0;\r\n@state orchLevelHigh = 0;\r\n@state orchOscHigh = new phasor();\r\n@state orchNoteLow = 60;\r\n@state orchHoldLow = 0;\r\n@state orchLevelLow = 0;\r\n@state orchOscLow = new phasor();\r\n@state orchNoteStabs = 60;\r\n@state orchHoldStabs = 0;\r\n@state orchLevelStabs = 0;\r\n@state orchOscStabs = new phasor();\r\n@state orchNoteBrass = 60;\r\n@state orchHoldBrass = 0;\r\n@state orchLevelBrass = 0;\r\n@state orchOscBrass = new phasor();\r\n@state orchNoteMallet = 60;\r\n@state orchHoldMallet = 0;\r\n@state orchLevelMallet = 0;\r\n@state orchOscMallet = new phasor();\r\n@state orchNoteAux = 60;\r\n@state orchHoldAux = 0;\r\n@state orchLevelAux = 0;\r\n@state orchOscAux = new phasor();\r\n@state bridgeStage = 0;\r\n@state bridgeAge = 0;\r\n@state bridgeLength = 12;\r\n@state bridgeTo = 0;\r\n@state bridgeTempo = 90;\r\n@state bridgeBoundary = 0;\r\n@state bridgePivot = 0;\r\n@state bridgeEnergy = 0;\r\n@state quietColor = 0;\r\n@state quietAnchor = 0;\r\n@state quietStage = 0;\r\n@state formCode = 0;\r\n@state formPart = 0;\r\n@state bmmSectionBar = 0;\r\n@state partLength = 4;\r\n@state formBlock = 0;\r\n@state formCycle = 0;\r\n@state sectionChord = -1;\r\n@state cueFamily = 0;\r\n@state cuePace = 0;\r\n@state cadenceHold = 0;\r\n@state melodyHold = 0;\r\n@state melodyOn = 0;\r\n@state melodicArp = 0;\r\n@state melodyGate = 0;\r\n@state styleCode = 0;\r\n@state harmonicFamily = 0;\r\n@state harmonicPace = 0;\r\n@state phraseShape = 0;\r\n@state chordGate = 0;\r\n@state chordGateSmooth = 0;\r\n@state arpRes = new delay();\r\n@state leadRes = new delay();\r\n@state arpFeedback = 0;\r\n@state leadFeedback = 0;\r\n@state arpExcite = 0;\r\n@state leadExcite = 0;\r\n@state arpModOsc = new phasor();\r\n@state leadMetalOsc = new phasor();\r\n@state bassDC = 0;\r\n@state leadDC = 0;\r\n@state arpDC = 0;\r\n@state chordDCL = 0;\r\n@state chordDCR = 0;\r\n@state ensemble = 0;\r\n@state kit = 0;\r\n@state bassModel = 0;\r\n@state leadModel = 0;\r\n@state arpModel = 0;\r\n@state chordModel = 0;\r\n@state chordCount = -1;\r\n@state chordHit = 0;\r\n@state chordAtk = 0;\r\n@state kickBody = 0;\r\n@state kickClick = 0;\r\n@state kickPhase = 0;\r\n@state snareBody = 0;\r\n@state snarePhase = 0;\r\n@state snareBuzz = 0;\r\n@state hatOpen = 0;\r\n@state clapEnv = 0;\r\n@state tomPhase = 0;\r\n@state drumNoise = 0;\r\n@state drumLow = 0;\r\n@state drumHigh = 0;\r\n@state hatP1 = new phasor();\r\n@state hatP2 = new phasor();\r\n@state hatP3 = new phasor();\r\n@state hatP4 = new phasor();\r\n@state hatP5 = new phasor();\r\n@state chordNoise = 0;\r\n@state filmKind = 0;\r\n@state filmScale = 0;\r\n@state filmKey = 0;\r\n@state filmMeter = 16;\r\n@state dnaA = 0.5;\r\n@state dnaB = 0.5;\r\n@state dnaC = 0.5;\r\n@state dnaD = 0.5;\r\n@state dnaE = 0.5;\r\n@state dnaF = 0.5;\r\n@state filmEra = -1;\r\n@state filmNumber = -1;\r\n@state evt = 0;\r\n@state cueTime = 0;\r\n@state phraseCount = 0;\r\n@state nextAlien = 0;\r\n@state nextSuspense = 0;\r\n@state nextLove = 0;\r\n@state harmonyAge = 0;\r\n@state harmonyLength = 2;\r\n@state motifMemory = 0;\r\n@state motifLast = 0;\r\n@state motifAccent = 0;\r\n@state motifCursor = 0;\r\n@state lastMelody = 60;\r\n@state lastCounter = 67;\r\n@state chordStep = 0;\r\n@state chordMode = 0;\r\n@state fifthSize = 7;\r\n@state extSize = 12;\r\n@state padTarget1 = 55;\r\n@state padTarget2 = 60;\r\n@state padTarget3 = 64;\r\n@state padTarget4 = 67;\r\n@state leadAttack = 0;\r\n@state bassAttack = 0;\r\n@state counterAttack = 0;\r\n@state arpAttack = 0;\r\n@state lowTexture = 0;\r\n@state textureEnv = 0;\r\n@state textureHz = 80;\r\n@state textureOsc = new phasor();\r\n@state textureOscB = new phasor();\r\n@state driftOsc = new phasor();\r\n@state bassOscB = new phasor();\r\n@state leadFilter = 0;\r\n@state padLowL = 0;\r\n@state padLowR = 0;\r\n@state reverbToneL = 0;\r\n@state reverbToneR = 0;\r\n@state cueBar = -1;\r\n@state phrase = 0;\r\n@state arc = 0.25;\r\n@state gateBass = 0;\r\n@state gateArp = 0;\r\n@state gateLead = 0;\r\n@state gatePad = 0;\r\n@state gateDrum = 0;\r\n@state gateFx = 0;\r\n@state pad4Hz = 196;\r\n@state pad4Smooth = 196;\r\n@state pad1Smooth = 110;\r\n@state pad2Smooth = 130;\r\n@state pad3Smooth = 164;\r\n@state counterHz = 330;\r\n@state counterEnv = 0;\r\n@state counterOsc = new phasor();\r\n@state extraPadL = new phasor();\r\n@state extraPadR = new phasor();\r\n@state subOsc = new phasor();\r\n@state brassOsc = new phasor();\r\n@state bellOsc = new phasor();\r\n@state swell = 0;\r\n@state breath = 0;\r\n@state smoothLead = 440;\r\n@state smoothBass = 55;\r\n@state drumGate = 0;\r\n@state delayL = new delay();\r\n@state delayR = new delay();\r\n@state hallA = new delay();\r\n@state hallB = new delay();\r\n@state hallC = new delay();\r\n@state hallD = new delay();\r\n@state chorusL = new delay();\r\n@state chorusR = new delay();\r\n@state gateDelay = new delay();\r\n@state echoL = 0;\r\n@state echoR = 0;\r\n@state rvA = 0;\r\n@state rvB = 0;\r\n@state rvC = 0;\r\n@state rvD = 0;\r\n@state clock = 1;\r\n@state tick = -1;\r\n@state bar = -1;\r\n@state sceneNow = 0;\r\n@state seedNow = 84;\r\n@state meter = 16;\r\n@state beatTempo = 100;\r\n@state running = 0;\r\n@state fade = 0;\r\n@state bassHz = 55;\r\n@state arpHz = 220;\r\n@state leadHz = 440;\r\n@state pad1Hz = 110;\r\n@state pad2Hz = 130.81;\r\n@state pad3Hz = 164.81;\r\n@state root = 45;\r\n@state chordRoot = 45;\r\n@state third = 3;\r\n@state bassEnv = 0;\r\n@state arpEnv = 0;\r\n@state leadEnv = 0;\r\n@state kickEnv = 0;\r\n@state snareEnv = 0;\r\n@state hatEnv = 0;\r\n@state tomEnv = 0;\r\n@state hitEnv = 0;\r\n@state padEnv = 0;\r\n@state bassFilter = 0;\r\n@state arpFilter = 0;\r\n@state padFilter = 0;\r\n@state oldNoise = 0;\r\n@state noiseLow = 0;\r\n@state prevLead = 0;\r\n@state prevPad = 0;\r\n@state pBass = new phasor();\r\n@state pArp = new phasor();\r\n@state pLead = new phasor();\r\n@state pLead2 = new phasor();\r\n@state p1 = new phasor();\r\n@state p2 = new phasor();\r\n@state p3 = new phasor();\r\n@state p4 = new phasor();\r\n@state p5 = new phasor();\r\n@state p6 = new phasor();\r\n@state kickOsc = new phasor();\r\n@state snareOsc = new phasor();\r\n@state tomOsc = new phasor();\r\n@state hitOsc = new phasor();\r\n@state hitOsc2 = new phasor();\r\n@state lfo = new phasor();\r\n@state hiss = new noise();\r\n\r\n// Roster order is a deterministic permutation of ten layer roles.\r\n// Suspense uses a stable pedal with four families of slowly shifting upper\r\n// structures. The pulse is a repeated cell, not independent random pitches.\r\n// An eight-bar film theme, harmonized with a recurring progression.\r\n// The title and credits share its rhythm, scale-degree cell and cadences.\r\n// A: I IV vi V | I IV V I. B: vi iii IV V | vi IV ii V.\r\nfunction bmm_titleStep13(p,kind,contrast) {\r\n    let n = 0;\r\n    if (p == 1 || p == 5) n = 3;\r\n    if (p == 2) n = 5;\r\n    if (p == 3 || p == 6) n = 4;\r\n    if (contrast == 1) {\r\n        n = 5;\r\n        if (p == 1) n = 2;\r\n        if (p == 2 || p == 5) n = 3;\r\n        if (p == 3 || p == 7) n = 4;\r\n        if (p == 6) n = 1;\r\n    }\r\n    return n;\r\n}\r\nfunction bmm_cell14(kind,k) {\r\n    let n = 2;\r\n    if (k == 1) n = 3;\r\n    if (k == 2) n = 4;\r\n    if (kind == 1 && k != 2) n = 4;\r\n    if (kind == 1 && k == 2) n = 2;\r\n    if (kind == 2) n = 4-k;\r\n    if (kind == 3 && k == 0) n = 0;\r\n    if (kind == 3 && k == 1) n = 2;\r\n    return n;\r\n}\r\nfunction bmm_line14(p,k,contrast) {\r\n    let n = 0;\r\n    if (contrast == 0 && p == 0) { n = 2; if (k == 1) n = 3; if (k == 2) n = 4; if (k == 3) n = 5; }\r\n    if (contrast == 0 && p == 1) { n = 5; if (k == 1) n = 4; if (k == 2) n = 3; if (k == 3) n = 2; }\r\n    if (contrast == 0 && p == 2) { n = 2; if (k == 1) n = 1; if (k == 2) n = 0; if (k == 3) n = 2; }\r\n    if (contrast == 0 && p == 3) { n = 1; if (k == 1) n = 4; if (k == 2) n = 4; if (k == 3) n = 4; }\r\n    if (contrast == 0 && p == 4) { n = 2; if (k == 1) n = 3; if (k == 2) n = 4; if (k == 3) n = 6; }\r\n    if (contrast == 0 && p == 5) { n = 7; if (k == 1) n = 6; if (k == 2) n = 5; if (k == 3) n = 3; }\r\n    if (contrast == 0 && p == 6) { n = 4; if (k == 1) n = 3; if (k == 2) n = 1; if (k == 3) n = 6; }\r\n    if (contrast == 0 && p == 7) { n = 0; if (k == 1) n = 0; if (k == 2) n = 0; if (k == 3) n = 0; }\r\n    if (contrast == 1 && p == 0) { n = 5; if (k == 1) n = 6; if (k == 2) n = 7; if (k == 3) n = 5; }\r\n    if (contrast == 1 && p == 1) { n = 6; if (k == 1) n = 5; if (k == 2) n = 4; if (k == 3) n = 2; }\r\n    if (contrast == 1 && p == 2) { n = 3; if (k == 1) n = 4; if (k == 2) n = 5; if (k == 3) n = 7; }\r\n    if (contrast == 1 && p == 3) { n = 8; if (k == 1) n = 6; if (k == 2) n = 4; if (k == 3) n = 4; }\r\n    if (contrast == 1 && p == 4) { n = 5; if (k == 1) n = 4; if (k == 2) n = 2; if (k == 3) n = 0; }\r\n    if (contrast == 1 && p == 5) { n = 3; if (k == 1) n = 2; if (k == 2) n = 0; if (k == 3) n = 3; }\r\n    if (contrast == 1 && p == 6) { n = 1; if (k == 1) n = 2; if (k == 2) n = 3; if (k == 3) n = 5; }\r\n    if (contrast == 1 && p == 7) { n = 4; if (k == 1) n = 4; if (k == 2) n = 4; if (k == 3) n = 4; }\r\n    return n;\r\n}\r\n// Three battle languages. All use a minor tonic, tension on the\r\n// predominant/dominant, a compressed rally, and a major victory arrival.\r\nfunction bmm_battleRoot13(kind,part,pos) {\r\n    let p = bmm_mod(pos,4);\r\n    let n = 0;\r\n    if (part == 0) { if (p == 2) n = 5; if (p == 3) n = 7; }\r\n    if (part == 1) { if (p == 1) n = 8; if (p == 2) n = 5; if (p == 3) n = 7; }\r\n    if (part == 2) {\r\n        n = 1; if (p == 1) n = 6; if (p == 2) n = 5; if (p == 3) n = 7;\r\n        if (kind == 1 && p == 1) n = 3;\r\n        if (kind == 2 && p == 2) n = 8;\r\n    }\r\n    if (part == 3) { n = 0; if (p == 1) n = 8; if (p == 2 || p == 3) n = 7; }\r\n    if (part == 4) { n = 0; if (p == 0) n = 7; }\r\n    return n;\r\n}\r\nfunction bmm_susPulse12(kind,pos,part,tense) {\r\n    let p = bmm_mod(pos,8);\r\n    let n = 0;\r\n    if (kind == 1) { if (p == 3 || p == 6) n = 7; if (p == 7 && part == 2) n = 1; }\r\n    if (kind == 2) { if (p == 2 || p == 5) n = 1; if (p == 7) n = 6; }\r\n    if (kind == 3) { if (p == 3 || p == 7) n = 12; if (p == 5 && part == 2) n = 6; }\r\n    if (kind == 0 && part == 2 && p == 7 && tense > 0.5) n = 1;\r\n    return n;\r\n}\r\n// Chord-aware tonal phrases for conventional film scores. The four\r\n// progressions are seeded; A returns, B moves to a contrasting region.\r\nfunction bmm_tonalStep12(idx,variant,part,sc) {\r\n    let p = bmm_mod(idx,8);\r\n    let v = 0;\r\n    if (variant == 0) { if (p == 1 || p == 5) v = 5; if (p == 2 || p == 4) v = 3; if (p == 3 || p == 6) v = 4; }\r\n    if (variant == 1) { if (p == 1 || p == 5) v = 3; if (p == 2 || p == 4) v = 5; if (p == 3 || p == 6) v = 4; }\r\n    if (variant == 2) { if (p == 1) v = 6; if (p == 2 || p == 5) v = 3; if (p == 3) v = 5; if (p == 4) v = 1; if (p == 6) v = 4; }\r\n    if (variant == 3) { if (p == 1 || p == 4) v = 2; if (p == 2) v = 5; if (p == 3 || p == 5) v = 3; if (p == 6) v = 4; }\r\n    if (sc == 1) { if (p == 1 || p == 3 || p == 5) v = 0; if (p == 6) v = 4; }\r\n    if (part == 2) { if (p == 0 || p == 4) v = 5; if (p == 1 || p == 5) v = 3; if (p == 2) v = 1; if (p == 3 || p == 6) v = 4; if (p == 7) v = 0; }\r\n    if (part == 3) { v = 3; if (p == 0 || p == 4) v = 5; if (p == 3 || p == 7) v = 4; }\r\n    if (part == 4) { v = 0; if (p == 0) v = 4; }\r\n    return v;\r\n}\r\nfunction bmm_phrase12(ss,sc,part,barpos,slot) {\r\n    let shape = floor(bmm_gene(ss+sc*7919,1231)*4);\r\n    let b = bmm_mod(barpos,4);\r\n    let n = 0;\r\n    if (shape == 0) { n = 0; if (slot == 1) n = 1; if (slot == 2) n = 2; if (slot == 3) n = 4; }\r\n    if (shape == 1) { n = 4; if (slot == 1) n = 3; if (slot == 2) n = 2; if (slot == 3) n = 0; }\r\n    if (shape == 2) { n = 0; if (slot == 1) n = 4; if (slot == 2) n = 3; if (slot == 3) n = 2; }\r\n    if (shape == 3) { n = 2; if (slot == 1) n = 1; if (slot == 2) n = 0; if (slot == 3) n = 2; }\r\n    if (b == 1 && slot >= 2) n = n-1;\r\n    if (b == 2) n = n+2;\r\n    if (b == 3) { n = 2-slot; if (slot == 3) n = 0; }\r\n    if (part == 2 && b != 3) n = n+2;\r\n    if (part == 3 && b != 3) n = 4-n;\r\n    return n;\r\n}\r\nfunction bmm_rank11(role,rotation) { return bmm_mod(role*3+rotation,10); }\r\n// Pack two 12-bit voice tokens into a single exact float32 integer.\r\n// MIDI pitch 7 bits, envelope 4 bits, one-sample attack flag 1 bit.\r\nfunction bmm_pack11(pitch,amp,attack) {\r\n    return floor(bmm_limit(pitch,0,127)+0.5)+128*floor(bmm_limit(amp,0,1)*15+0.5)+2048*attack;\r\n}\r\nfunction bmm_tone11(cr,th,fi,ex,idx) {\r\n    let r = cr;\r\n    let pos = bmm_mod(idx,4);\r\n    if (pos == 1) r = cr+th;\r\n    if (pos == 2) r = cr+fi;\r\n    if (pos == 3) r = cr+ex;\r\n    return r;\r\n}\r\nfunction bmm_limit(x, lo, hi) { return min(hi,max(lo,x)); }\r\nfunction bmm_frac(x) { return x-floor(x); }\r\nfunction bmm_hash(x) { return bmm_frac(sin(x*12.9898+78.233)*43758.5453); }\r\nfunction bmm_hz(n) { return 440*pow(2,(n-69)/12); }\r\nfunction bmm_wave(p, color) {\r\n    let s = sin(p*6.28318530718);\r\n    let a = s + color*(0.45*sin(p*12.56637061436)+0.24*sin(p*18.84955592154)+0.12*sin(p*25.13274122872));\r\n    return a*0.66;\r\n}\r\nfunction bmm_motif(i, seed) {\r\n    let q = floor(bmm_hash(seed*7+i*13)*7);\r\n    let nn = 0;\r\n    if (q == 1) nn = 2;\r\n    if (q == 2) nn = 3;\r\n    if (q == 3) nn = 5;\r\n    if (q == 4) nn = 7;\r\n    if (q == 5) nn = 8;\r\n    if (q == 6) nn = 10;\r\n    if (i == 0 || i == 7) nn = 0;\r\n    if (i == 3) nn = 7;\r\n    if (i == 4) nn = 12;\r\n    return nn;\r\n}\r\nfunction bmm_mod(x,y) { return x-floor(x/y)*y; }\r\nfunction bmm_voice(nn,last) {\r\n    let x = nn;\r\n    if (x-last > 6) x = x-12;\r\n    if (-6 > x-last) x = x+12;\r\n    return bmm_limit(x,45,84);\r\n}\r\nfunction bmm_harm(k,sc,ad) {\r\n    let sh = 0;\r\n    if (sc == 1 || sc == 4) {\r\n        if (k == 1) sh = 3;\r\n        if (k == 2) sh = 5;\r\n        if (k == 3) sh = 8;\r\n        if (k == 4) sh = 10;\r\n        if (k == 5) sh = 1;\r\n        if (k == 6) sh = 6;\r\n        if (k == 7) sh = 7;\r\n    } else if (sc == 2 || sc == 6) {\r\n        if (k == 1) sh = 1;\r\n        if (k == 2) sh = 6;\r\n        if (k == 3) sh = 3;\r\n        if (k == 4) sh = 9;\r\n        if (k == 5) sh = 4;\r\n        if (k == 6) sh = 8;\r\n        if (k == 7) sh = 11;\r\n    } else {\r\n        if (k == 1) sh = 8;\r\n        if (k == 2) sh = 3;\r\n        if (k == 3) sh = 5;\r\n        if (k == 4) sh = 10;\r\n        if (k == 5) sh = 4;\r\n        if (k == 6) sh = 9;\r\n        if (k == 7) sh = 7;\r\n    }\r\n    if (0.35 > ad && (sh == 1 || sh == 4 || sh == 6 || sh == 9 || sh == 11)) sh = 5;\r\n    return sh;\r\n}\r\n\r\n// Shared genetic grammar. Hashes deliberately use a small integer modulus;\r\n// the browser uses exactly the same arithmetic to describe each film.\r\nfunction bmm_gene(ss,ii) {\r\n    let z = bmm_mod(ss*73+ii*7919+1543,65521);\r\n    z = bmm_mod(z*127+31*bmm_mod(z,251)+17,65521);\r\n    z = bmm_mod(z*113+19*bmm_mod(z,127)+23,65521);\r\n    return z/65521;\r\n}\r\nfunction bmm_degree(nn,mode) {\r\n    let oct = floor(nn/7); let dd = bmm_mod(nn,7);\r\n    let st = 0;\r\n    if (mode == 0) {\r\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\r\n        if (dd == 4) st = 7; if (dd == 5) st = 8; if (dd == 6) st = 10;\r\n    }\r\n    if (mode == 1) {\r\n        if (dd == 1) st = 2; if (dd == 2) st = 4; if (dd == 3) st = 5;\r\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 11;\r\n    }\r\n    if (mode == 2) {\r\n        if (dd == 1) st = 1; if (dd == 2) st = 3; if (dd == 3) st = 5;\r\n        if (dd == 4) st = 7; if (dd == 5) st = 8; if (dd == 6) st = 10;\r\n    }\r\n    if (mode == 3) {\r\n        if (dd == 1) st = 2; if (dd == 2) st = 4; if (dd == 3) st = 6;\r\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 11;\r\n    }\r\n    if (mode == 4) {\r\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\r\n        if (dd == 4) st = 6; if (dd == 5) st = 8; if (dd == 6) st = 9;\r\n    }\r\n    if (mode == 5) {\r\n        if (dd == 1) st = 2; if (dd == 2) st = 3; if (dd == 3) st = 5;\r\n        if (dd == 4) st = 7; if (dd == 5) st = 9; if (dd == 6) st = 10;\r\n    }\r\n    return oct*12+st;\r\n}\r\nfunction bmm_themeDegree(idx,ss) {\r\n    let ii = bmm_mod(idx,8);\r\n    let nn = floor(bmm_gene(ss,20+ii)*7)-2;\r\n    if (ii == 0) nn = 0;\r\n    if (ii == 3) nn = 4;\r\n    if (ii == 4) nn = 5;\r\n    if (ii == 7) nn = 0;\r\n    return nn;\r\n}\r\nfunction bmm_timbre(ph,modph,typ,bright,shape) {\r\n    let sine = sin(ph*6.2831853);\r\n    let y = sine;\r\n    if (typ == 0) y = bmm_wave(ph,bright);\r\n    if (typ == 1) y = sin(ph*6.2831853+(0.5+shape*4)*sin(modph*6.2831853));\r\n    if (typ == 2) {\r\n        let pw = 0.16+0.64*shape;\r\n        let p = bmm_frac(ph+pw);\r\n        y = (ph-p+pw-0.5)*1.2;\r\n        y = y*bright+sine*(1-bright);\r\n    }\r\n    if (typ == 3) y = sine*(0.55+0.45*sin(modph*6.2831853));\r\n    if (typ == 4) y = 0.7*sine+0.22*sin(ph*18.8495559)+0.08*sin(ph*31.4159265);\r\n    if (typ == 5) y = 0.72*sin(ph*6.2831853+1.7*sin(modph*6.2831853))+0.28*sin(ph*14.77);\r\n    return y*0.85;\r\n}\r\nfunction bmm_fit(nn,previous,lo,hi) {\r\n    let n2 = nn;\r\n    if (n2-previous > 7) n2 = n2-12;\r\n    if (previous-n2 > 7) n2 = n2+12;\r\n    if (lo > n2) n2 = n2+12;\r\n    if (n2 > hi) n2 = n2-12;\r\n    return bmm_limit(n2,lo,hi);\r\n}\r\n\r\n// A film has a fixed ensemble, not a permanent drone or a mandatory drum kit.\r\n// Mask codes: 0 full, 1 no sustained bed, 2 no lead, 3 no drums,\r\n// 4 chamber/no arp/no drums, 5 rhythm section/no lead/no bed,\r\n// 6 keyboards/no bass/no drums, 7 lead and chords/no arp.\r\nfunction bmm_has(mask,role) {\r\n    let yes = 1;\r\n    if (role == 0 && mask == 6) yes = 0;\r\n    if (role == 1 && (mask == 4 || mask == 7)) yes = 0;\r\n    if (role == 2 && (mask == 2 || mask == 5)) yes = 0;\r\n    if (role == 3 && (mask == 1 || mask == 5)) yes = 0;\r\n    if (role == 4 && (mask == 3 || mask == 4 || mask == 6)) yes = 0;\r\n    return yes;\r\n}\r\n// Style is an independent seeded dimension of the film genome.\r\nfunction bmm_styleProg(ss,sc,idx,style,tonal) {\r\n    let pos = bmm_mod(idx,8);\r\n    let variant = floor(bmm_gene(ss,145+sc)*3);\r\n    let pick = 0;\r\n    if (style == 0) { pick = bmm_mod(pos,4); if (pick == 1) pick = 5; else if (pick == 2) pick = 2; else if (pick == 3) pick = 6; }\r\n    if (style == 1) { pick = bmm_mod(pos,4); if (pick == 1) pick = 3; else if (pick == 2) pick = 5; else if (pick == 3) pick = 4; }\r\n    if (style == 2) { pick = 0; if (pos == 2 || pos == 3) pick = 3; if (pos == 6 || pos == 7) pick = 4; }\r\n    if (style == 3) { pick = bmm_mod(pos*2,7); if (pos == 7) pick = 4; }\r\n    if (style == 4) { pick = 0; if (pos == 3 || pos == 6) pick = 1; if (pos == 7) pick = 4; }\r\n    if (style == 5) { pick = 0; if (pos == 4 || pos == 5) pick = 5; if (pos == 6 || pos == 7) pick = 3; }\r\n    if (style == 6) { pick = 0; if (pos == 2 || pos == 5) pick = 1; if (pos == 3 || pos == 7) pick = 4; }\r\n    if (style == 7) { pick = bmm_mod(pos*3,7); if (pos == 6) pick = 1; if (pos == 7) pick = 4; }\r\n    if (pos != 0 && pos != 7 && variant == 1) pick = bmm_mod(pick+2,7);\r\n    if (pos != 0 && variant == 2 && bmm_gene(ss,162+sc*13+pos) > 0.62) pick = floor(bmm_gene(ss,179+sc*13+pos)*7);\r\n    if (0.3 > tonal && pos != 0) pick = floor(bmm_gene(ss,201+sc*13+pos)*7);\r\n    return pick;\r\n}\r\n// Independent root movement families and harmonic clock.\r\nfunction bmm_root6(idx,ss,sc,fam,mode,tonal,style) {\r\n    let pos = bmm_mod(idx,8);\r\n    let rot = floor(bmm_gene(ss,241+sc)*3);\r\n    let v = 0;\r\n    if (fam == 0) v = bmm_degree(bmm_styleProg(ss,sc,idx,style,tonal),mode);\r\n    if (fam == 1) { if (pos == 1 || pos == 5) v = 3+rot; if (pos == 2 || pos == 6) v = 8-rot; if (pos == 3) v = 7; if (pos == 7) v = 10; }\r\n    if (fam == 2) { if (pos == 3 || pos == 7) v = 2+rot; if (pos == 5) v = 5; }\r\n    if (fam == 3) { v = bmm_mod(12-pos*(1+rot),12); if (pos == 7) v = 7; }\r\n    if (fam == 4) v = bmm_mod(pos*5,12);\r\n    if (fam == 5) { let p12 = bmm_mod(idx,12); if (p12 == 4 || p12 == 5 || p12 == 9) v = 5; if (p12 == 8 || p12 == 11) v = 7; }\r\n    if (fam == 6) { v = bmm_mod(pos*(2+rot),12); if (pos == 7) v = 0; }\r\n    if (fam == 7) { if (pos == 1 || pos == 4) v = 1; if (pos == 2 || pos == 6) v = 6; if (pos == 3 || pos == 7) v = 9; }\r\n    if (0.25 > tonal && pos != 0) v = bmm_mod(v+floor(bmm_gene(ss,280+sc*13+pos)*5)-2,12);\r\n    return v;\r\n}\r\nfunction bmm_duration6(pace,mov,sc,idx,ss,urgency) {\r\n    let base = 64/pow(2,pace);\r\n    let dur = base*pow(2,4*(0.5-mov));\r\n    let shape = bmm_gene(ss,300+bmm_mod(idx,8)+sc*13);\r\n    if (shape > 0.72) dur = dur*1.5;\r\n    if (0.25 > shape) dur = dur*0.5;\r\n    if (sc == 2 || sc == 6) dur = dur*2;\r\n    if (sc == 1 || sc == 4) dur = dur*(1-0.45*urgency);\r\n    if (0.06 > mov) dur = 128;\r\n    if (mov > 0.96) dur = 2;\r\n    return bmm_limit(2*floor(dur/2+0.5),2,128);\r\n}\r\n// Forms use four-bar blocks. 0 intro, 1 A, 2 B, 3 C, 4 coda.\r\n// The same A seed and local bar position return unchanged.\r\nfunction bmm_form7(block,form) {\r\n    let t = block;\r\n    let n = 0;\r\n    if (form == 0) {\r\n        t = bmm_mod(block,8);\r\n        if (t == 1 || t == 2 || t == 5 || t == 6) n = 1;\r\n        if (t == 3 || t == 4) n = 2;\r\n        if (t == 7) n = 4;\r\n    }\r\n    if (form == 1) {\r\n        t = bmm_mod(block,10);\r\n        if (t == 1 || t == 2 || t == 5 || t == 8) n = 1;\r\n        if (t == 3 || t == 4 || t == 7) n = 2;\r\n        if (t == 6) n = 3;\r\n        if (t == 9) n = 4;\r\n    }\r\n    if (form == 2) {\r\n        t = bmm_mod(block,9);\r\n        if (t == 1 || t == 3 || t == 5 || t == 7) n = 1;\r\n        if (t == 2 || t == 6) n = 2;\r\n        if (t == 4) n = 3;\r\n        if (t == 8) n = 4;\r\n    }\r\n    if (form == 3) {\r\n        t = bmm_mod(block,8);\r\n        if (t == 1 || t == 2) n = 1;\r\n        if (t == 3 || t == 4) n = 2;\r\n        if (t == 5 || t == 6) n = 3;\r\n        if (t == 7) n = 4;\r\n    }\r\n    return n;\r\n}\r\nfunction bmm_family7(ss,sc,base) {\r\n    let q = floor(bmm_gene(ss*3+sc*517,350+sc)*4);\r\n    let f = base;\r\n    if (sc == 1) { f = 2; if (q == 1) f = 3; if (q == 2) f = 6; if (q == 3) f = 0; }\r\n    if (sc == 2) { f = 6; if (q == 1) f = 7; if (q == 2) f = 1; if (q == 3) f = 2; }\r\n    if (sc == 3) { f = 0; if (q == 1) f = 3; if (q == 2) f = 4; if (q == 3) f = 1; }\r\n    if (sc == 4) { f = 7; if (q == 1) f = 1; if (q == 2) f = 3; if (q == 3) f = 6; }\r\n    if (sc == 5) f = base;\r\n    if (sc == 6) { f = 2; if (q == 1) f = 7; if (q == 2) f = 6; if (q == 3) f = 3; }\r\n    if (sc == 7) { f = 0; if (q == 1) f = 4; if (q == 2) f = 1; if (q == 3) f = 3; }\r\n    return f;\r\n}\r\n// Four phrase contours, independent rhythm genes, and a repeated two-bar cell.\r\n// Love: four related tonal ballad vocabularies, with explicit predominant,\r\n// dominant, and tonic arrival. Mode determines the quality of each triad.\r\nfunction bmm_loveStep9(idx,color,part) {\r\n    let p = bmm_mod(idx,8);\r\n    let v = 0;\r\n    if (color == 0) { if (p == 1 || p == 4) v = 5; if (p == 2 || p == 5) v = 3; if (p == 3 || p == 6) v = 4; }\r\n    if (color == 1) { if (p == 1) v = 2; if (p == 2 || p == 4) v = 5; if (p == 3) v = 3; if (p == 5) v = 1; if (p == 6) v = 4; }\r\n    if (color == 2) { if (p == 1 || p == 5) v = 3; if (p == 2) v = 0; if (p == 3) v = 5; if (p == 4) v = 1; if (p == 6) v = 4; }\r\n    if (color == 3) { if (p == 1 || p == 3) v = 4; if (p == 2) v = 5; if (p == 4) v = 3; if (p == 5) v = 1; if (p == 6) v = 4; }\r\n    if (part == 2) { if (p == 0 || p == 3) v = 5; if (p == 1) v = 3; if (p == 2 || p == 6) v = 4; if (p == 4) v = 1; if (p == 5) v = 3; if (p == 7) v = 0; }\r\n    if (part == 3) { if (p == 0 || p == 4) v = 3; if (p == 1 || p == 5) v = 0; if (p == 2 || p == 6) v = 1; if (p == 3 || p == 7) v = 4; }\r\n    if (part == 4) { v = 0; if (p == 0) v = 4; }\r\n    return v;\r\n}\r\n// A compact eight-bar vocal-style phrase, with a repeated opening cell,\r\n// a contrasting peak, an answering descent, and a sustained final note.\r\nfunction bmm_loveNote9(barpos,slot,color,part) {\r\n    let b = bmm_mod(barpos,8);\r\n    let n = 2;\r\n    if (b == 0 || b == 2) { n = 2; if (slot == 1) n = 3; if (slot == 2) n = 4; }\r\n    if (b == 1 || b == 3) { n = 4; if (slot == 1) n = 3; if (slot == 2) n = 1; }\r\n    if (b == 4) { n = 4; if (slot == 1) n = 5; if (slot == 2) n = 6; }\r\n    if (b == 5) { n = 7; if (slot == 1) n = 6; if (slot == 2) n = 4; }\r\n    if (b == 6) { n = 3; if (slot == 1) n = 2; if (slot == 2) n = 1; }\r\n    if (b == 7) n = 0;\r\n    if (color == 1 && b != 7) {\r\n        n = n-1;\r\n        if (b == 0 || b == 2) { n = 0; if (slot == 1) n = 4; if (slot == 2) n = 3; }\r\n        if (b == 1 || b == 3) { n = 2; if (slot == 1) n = 1; if (slot == 2) n = 0; }\r\n    }\r\n    if (color == 2 && 4 > b) n = 4-n;\r\n    if (color == 3 && b == 0 && slot == 0) n = 0;\r\n    if (part == 2 && b != 7) n = n+2;\r\n    if (part == 3 && b != 7) n = 4-n;\r\n    if (part == 4) n = 0;\r\n    return n;\r\n}\r\n// Alien contact: recognizable three-tone signals, rather than unrelated notes.\r\nfunction bmm_alienSignal9(color,slot,phase) {\r\n    let v = 0;\r\n    if (slot == 1) { v = 1; if (color == 1) v = 2; if (color == 2) v = 6; if (color == 3) v = 5; }\r\n    if (slot == 2) { v = 7; if (color == 1) v = 9; if (color == 2) v = 1; if (color == 3) v = 8; }\r\n    if (phase == 2 && slot != 0) v = 12-v;\r\n    if (phase == 3 && slot == 2) v = 12;\r\n    return v;\r\n}\r\nfunction bmm_hook7(ss,sc,part,idx) {\r\n    let h = bmm_mod(idx,16);\r\n    let cell = bmm_mod(h,4);\r\n    let g = ss+sc*7919+part*1103;\r\n    let shape = floor(bmm_gene(g,371)*5);\r\n    let n = floor(bmm_gene(g,372+cell)*4);\r\n    if (shape == 0) n = cell+n;\r\n    if (shape == 1) n = 4-cell+n;\r\n    if (shape == 2) { n = cell; if (cell == 1) n = 4; if (cell == 3) n = 2; }\r\n    if (shape == 3) { n = 2; if (cell == 1) n = 5; if (cell == 2) n = 4; }\r\n    if (shape == 4) n = floor(bmm_gene(g,377+cell)*7)-2;\r\n    if (h >= 4 && 8 > h) n = n+1;\r\n    if (h >= 12) n = n-1;\r\n    if (h == 15) n = 0;\r\n    return n;\r\n}\r\nfunction bmm_slot7(tt,mm,pattern) {\r\n    let hit = -1;\r\n    if (tt == 0) hit = 0;\r\n    if (pattern == 0) {\r\n        if (tt == floor(mm*0.25)) hit = 1;\r\n        if (tt == floor(mm*0.5)) hit = 2;\r\n        if (tt == floor(mm*0.75)) hit = 3;\r\n    }\r\n    if (pattern == 1) {\r\n        if (tt == floor(mm*0.1875)) hit = 1;\r\n        if (tt == floor(mm*0.375)) hit = 2;\r\n        if (tt == floor(mm*0.6875)) hit = 3;\r\n    }\r\n    if (pattern == 2) {\r\n        if (tt == floor(mm*0.375)) hit = 1;\r\n        if (tt == floor(mm*0.5)) hit = 2;\r\n        if (tt == floor(mm*0.875)) hit = 3;\r\n    }\r\n    if (pattern == 3) {\r\n        if (tt == floor(mm*0.5)) hit = 1;\r\n        if (tt == floor(mm*0.625)) hit = 2;\r\n        if (tt == floor(mm*0.75)) hit = 3;\r\n    }\r\n    return hit;\r\n}\r\nfunction bmm_slotTime7(mm,pattern,slot) {\r\n    let t = 0;\r\n    if (slot == 4) t = mm;\r\n    if (slot == 1) { t = floor(mm*0.25); if (pattern == 1) t = floor(mm*0.1875); if (pattern == 2) t = floor(mm*0.375); if (pattern == 3) t = floor(mm*0.5); }\r\n    if (slot == 2) { t = floor(mm*0.5); if (pattern == 1) t = floor(mm*0.375); if (pattern == 3) t = floor(mm*0.625); }\r\n    if (slot == 3) { t = floor(mm*0.75); if (pattern == 1) t = floor(mm*0.6875); if (pattern == 2) t = floor(mm*0.875); }\r\n    return t;\r\n}\r\nfunction bmm_oct7(nn,target,lo,hi) {\r\n    let x = nn+12*floor((target-nn)/12+0.5);\r\n    if (lo > x) x = x+12;\r\n    if (x > hi) x = x-12;\r\n    return x;\r\n}\r\nfunction bmm_chordnote7(nn,cr,th,fi,ex) {\r\n    let a = bmm_oct7(cr,nn,48,96);\r\n    let b = bmm_oct7(cr+th,nn,48,96);\r\n    let c = bmm_oct7(cr+fi,nn,48,96);\r\n    let q = a;\r\n    if (abs(q-nn) > abs(b-nn)) q = b;\r\n    if (abs(q-nn) > abs(c-nn)) q = c;\r\n    return q;\r\n}\r\nfunction bmm_phrase6(idx,ss,style) {\r\n    let ii = bmm_mod(idx,8);\r\n    let shape = floor(bmm_gene(ss,180)*4);\r\n    let nn = floor(bmm_gene(ss,185+ii)*9)-2;\r\n    if (style == 0 || style == 6) { nn = floor(bmm_gene(ss,185+bmm_mod(ii,3))*4); }\r\n    if (style == 2) nn = floor(bmm_gene(ss,185+ii)*5)-1;\r\n    if (style == 3 || style == 7) { nn = floor(ii*0.8)+floor(bmm_gene(ss,185+ii)*3)-1; }\r\n    if (style == 4) nn = floor(bmm_gene(ss,185+ii)*3)-1;\r\n    if (style == 5) nn = floor(bmm_gene(ss,185+ii)*12)-4;\r\n    if (shape == 1) nn = 4-nn;\r\n    if (shape == 2 && ii >= 4) nn = nn+3;\r\n    if (shape == 3 && ii == 2) nn = nn+5;\r\n    if (ii == 0 || ii == 7) nn = 0;\r\n    return nn;\r\n}\r\nfunction bmm_prog(ss,sc,idx,tonal) {\r\n    let pos = bmm_mod(idx,4+2*floor(bmm_gene(ss,42+sc)*3));\r\n    let choice = floor(bmm_gene(ss,50+sc*11+pos)*7);\r\n    if (pos == 0) choice = 0;\r\n    if (tonal > 0.65 && pos == 3) choice = 4;\r\n    if (sc == 6 && pos == 0) choice = 0;\r\n    if (sc == 6 && pos != 0 && bmm_gene(ss,59+sc) > 0.5) choice = 1;\r\n    return choice;\r\n}\r\n// Distinct instrument wave and articulation families, not just oscillator color.\r\n// 0 analog bass, 1 FM EP, 2 pulse, 3 organ, 4 pluck,\r\n// 5 metallic bell, 6 bowed, 7 brass, 8 mallet, 9 electric guitar,\r\n// 10 string machine, 11 breathy flute.\r\nfunction bmm_voice5(ph,mp,model,brite,env,shape) {\r\n    let sn = sin(ph*6.2831853); let q = sin(mp*6.2831853);\r\n    let z = bmm_wave(ph,brite);\r\n    if (model == 1) z = 0.75*sin(ph*6.2831853+(0.35+3.5*env*env)*q)+0.25*sin(ph*12.5663706);\r\n    if (model == 2) { let pw = 0.25+shape*0.45; z = (ph-bmm_frac(ph+pw))*1.65; }\r\n    if (model == 3) z = 0.45*sn+0.27*sin(ph*12.5663706)+0.18*sin(ph*18.8495559)+0.1*sin(ph*31.4159265);\r\n    if (model == 4) z = sn+env*(0.46*sin(ph*12.5663706)+0.3*sin(ph*25.1327412)+0.14*sin(ph*43.982297));\r\n    if (model == 5) z = 0.64*sin(ph*6.2831853+env*4*q)+0.26*sin(ph*17.79)+0.1*sin(ph*32.91);\r\n    if (model == 6) z = bmm_wave(ph,0.8)*0.75+0.25*sin(mp*6.2831853);\r\n    if (model == 7) z = sn+env*(0.52*sin(ph*12.5663706)+0.33*sin(ph*18.8495559)+0.18*sin(ph*25.1327412));\r\n    if (model == 8) z = 0.8*sn+0.35*env*env*sin(ph*25.2)+0.14*env*sin(ph*59.1);\r\n    if (model == 9) { let f = sn+0.8*sin(ph*12.5663706)+0.38*q; z = f/(0.35+abs(f)); }\r\n    if (model == 10) z = 0.6*bmm_wave(ph,0.85)+0.4*bmm_wave(mp,0.7);\r\n    if (model == 11) z = 0.87*sn+0.13*env*sin(ph*12.5663706);\r\n    if (model == 12) z = 0.35*sn+0.65*sin(ph*6.2831853+env*2*q);\r\n    if (model == 13) z = 0.66*sn+0.24*sin(ph*18.8495559)+0.13*sin(ph*31.4159265)+0.04*q;\r\n    if (model == 14) z = (ph-floor(ph*4)*0.25-0.125)*6+0.25*sin(ph*12.5663706);\r\n    if (model == 15) z = 0.52*sn+0.34*q+0.14*sin(ph*12.5663706+mp*6.2831853);\r\n    return z*0.7;\r\n}\r\nfunction bmm_decay5(model,base) {\r\n    let rate = base;\r\n    if (model == 1) rate = 3.2;\r\n    if (model == 4) rate = 6.5;\r\n    if (model == 5) rate = 2.2;\r\n    if (model == 8) rate = 7.5;\r\n    if (model == 9) rate = 4.2;\r\n    if (model == 6 || model == 10 || model == 11) rate = 0.9;\r\n    if (model == 12) rate = 3.4;\r\n    if (model == 14) rate = 5.5;\r\n    if (model == 15) rate = 4.8;\r\n    return rate;\r\n}\r\nlet sr = samplerate();\r\nlet play = in1 > 0.5;\r\nlet requested = floor(bmm_limit(in2,0,7)+0.5);\r\nlet tension = bmm_limit(in3,0,1);\r\nlet danger = bmm_limit(in4,0,1);\r\nlet cheese = bmm_limit(in5,0,1);\r\nlet complexity = bmm_limit(in6,0,1);\r\nlet darkness = bmm_limit(in7,0,1);\r\nlet era = bmm_limit((in8-1978)/12,0,1);\r\nlet seed = floor(bmm_limit(in9,1,9999));\r\nlet vol = bmm_limit(in10,0,1);\r\nlet development = bmm_limit(in11,0,1);\r\nlet harmony = bmm_limit(in12,0,1);\r\nlet scale = bmm_limit(in13,0,1);\r\nlet rhythm = bmm_limit(in14,0,1);\r\nlet dynamics = bmm_limit(in15,0,1);\r\nlet theme = bmm_limit(in16,0,1);\r\nlet space = bmm_limit(in17,0,1);\r\nlet mixbass = bmm_limit(in18,0,1);\r\nlet mixarp = bmm_limit(in19,0,1);\r\nlet mixlead = bmm_limit(in20,0,1);\r\nlet mixpad = bmm_limit(in21,0,1);\r\nlet mixdrums = bmm_limit(in22,0,1);\r\nlet mixfx = bmm_limit(in23,0,1);\r\nlet tonality = bmm_limit(in24,0,1);\r\nlet movement = bmm_limit(in25,0,1);\r\nlet organization = bmm_limit(in26,0,1);\r\nlet melody = bmm_limit(in27,0,1);\r\nlet repetition = bmm_limit(in28,0,1);\r\nlet orchestration = bmm_limit(in29,0,1);\r\nlet synthetic = bmm_limit(in30,0,1);\r\nlet experimental = bmm_limit(in31,0,1);\r\nlet production = bmm_limit(in32,0,1);\r\nlet transitionSeconds = bmm_limit(in33,0,30);\r\nlet d = 1/sr;\r\n// Studio routing only. The legacy composition and stereo output are unchanged.\r\nlet studioBass = 0;\r\nlet studioArp = 0;\r\nlet studioLead = 0;\r\nlet studioCounter = 0;\r\nlet studioChord = 0;\r\nlet studioKick = 0;\r\nlet studioSnare = 0;\r\nlet studioHat = 0;\r\nlet studioOpen = 0;\r\nlet studioTom = 0;\r\nlet studioReset = 0;\r\nlet orchTick = 0;\r\nlet orchFireHarmony = 0;\r\nlet orchFireSub = 0;\r\nlet orchFireArpTwo = 0;\r\nlet orchFireKeys = 0;\r\nlet orchFireHigh = 0;\r\nlet orchFireLow = 0;\r\nlet orchFireStabs = 0;\r\nlet orchFireBrass = 0;\r\nlet orchFireMallet = 0;\r\nlet orchFireAux = 0;\r\n\r\n\r\n\r\n// Film genetics are evaluated only on a cue/seed boundary.\r\nlet restart = 0;\r\nif (play && running == 0) { running = 1; restart = 1; }\r\nif (!play) { running = 0; bridgeStage = 0; bridgeAge = 0; }\r\nlet changeFilm10 = seedNow != seed || filmEra != floor(in8);\r\nlet changeCue10 = 0;\r\nif (play) {\r\n    if (restart || changeFilm10) { bridgeStage = 0; bridgeAge = 0; changeCue10 = 1; }\r\n    else {\r\n        if (sceneNow != requested) {\r\n            if (0.1 > transitionSeconds) { bridgeStage = 0; bridgeAge = 0; changeCue10 = 1; }\r\n            else {\r\n                if (bridgeStage != 1 || bridgeTo != requested) {\r\n                    bridgeStage = 1; bridgeAge = 0; bridgeLength = max(2,transitionSeconds);\r\n                    bridgeTo = requested; bridgeTempo = beatTempo; bridgeBoundary = 0; bridgePivot = 0;\r\n                }\r\n            }\r\n        } else if (bridgeStage == 1) { bridgeStage = 0; bridgeAge = 0; }\r\n        if (bridgeStage == 1) {\r\n            bridgeAge = bridgeAge+d;\r\n            // Hand off at a bar boundary, with a bounded wait for very slow cues.\r\n            if (bridgeAge >= bridgeLength*0.5 && (bridgeBoundary == 1 || bridgeAge >= bridgeLength*0.5+3)) {\r\n                changeCue10 = 1; bridgeStage = 2; bridgeAge = 0;\r\n            }\r\n        } else if (bridgeStage == 2) {\r\n            bridgeAge = bridgeAge+d;\r\n            if (bridgeAge >= bridgeLength*0.5) { bridgeStage = 0; bridgeAge = 0; }\r\n        }\r\n    }\r\n}\r\nif (play && changeCue10 == 1) {\r\n    let newFilm = seedNow != seed || filmEra != floor(in8) || filmNumber != seed;\r\n    if (newFilm || restart) {\r\n        seedNow = seed; filmNumber = seed; filmEra = floor(in8);\r\n        filmKind = floor(bmm_gene(seedNow,1)*6);\r\n        filmScale = floor(bmm_gene(seedNow,2)*6);\r\n        filmKey = floor(bmm_gene(seedNow,3)*12);\r\n        filmMeter = 16;\r\n        if (bmm_gene(seedNow,4) > 0.7) filmMeter = 12;\r\n        dnaA = bmm_gene(seedNow,5); dnaB = bmm_gene(seedNow,6);\r\n        dnaC = bmm_gene(seedNow,7); dnaD = bmm_gene(seedNow,8);\r\n        dnaE = bmm_gene(seedNow,9); dnaF = bmm_gene(seedNow,10);\r\n        ensemble = floor(bmm_gene(seedNow,110)*8);\r\n        orchCapacity = floor(bmm_gene(seedNow*17+89,901)*11);\r\n        orchRotation = floor(bmm_gene(seedNow*23+117,902)*10);\r\n        styleCode = floor(bmm_gene(seedNow*7+113,130)*8);\r\n        harmonicFamily = floor(bmm_gene(seedNow*11+97,140)*8);\r\n        harmonicPace = floor(bmm_gene(seedNow*13+41,141)*5);\r\n        formCode = floor(bmm_gene(seedNow*17+83,351)*4);\r\n        phraseShape = floor(bmm_gene(seedNow,131)*3);\r\n        kit = floor(bmm_gene(seedNow,111)*4);\r\n        bassModel = floor(bmm_gene(seedNow,112)*5);\r\n        leadModel = floor(bmm_gene(seedNow,113)*16);\r\n        arpModel = floor(bmm_gene(seedNow,114)*16);\r\n        chordModel = floor(bmm_gene(seedNow,115)*16);\r\n        if (filmKind == 4) { leadModel = 6+floor(bmm_gene(seedNow,113)*2); chordModel = 10; }\r\n        if (filmKind == 3) { leadModel = 1; chordModel = 1; }\r\n        if (filmKind == 5) { bassModel = 4; chordModel = 3; }\r\n        if (filmKind == 1 && chordModel == 10) chordModel = 8;\r\n        // Style-specific instrumentation keeps entire ensembles distinct.\r\n        if (styleCode == 0) { bassModel = 2; arpModel = 2; chordModel = 10; leadModel = 0; }\r\n        if (styleCode == 1) { bassModel = 0; chordModel = 7; leadModel = 1; arpModel = 14; }\r\n        if (styleCode == 2) { bassModel = 4; chordModel = 3; leadModel = 13; arpModel = 12; }\r\n        if (styleCode == 3) { bassModel = 0; chordModel = 10; leadModel = 7; arpModel = 12; }\r\n        if (styleCode == 4) { chordModel = 8; leadModel = 15; arpModel = 5; }\r\n        if (styleCode == 5) { chordModel = 10; leadModel = 11; arpModel = 5; }\r\n        if (styleCode == 6) { bassModel = 2; chordModel = 9; leadModel = 9; arpModel = 15; }\r\n        if (styleCode == 7) { bassModel = 4; chordModel = 1; leadModel = 1; arpModel = 12; }\r\n        if (bmm_gene(seedNow,132) > 0.72) leadModel = floor(bmm_gene(seedNow,133)*16);\r\n        if (bmm_gene(seedNow,134) > 0.78) chordModel = floor(bmm_gene(seedNow,135)*16);\r\n        motifMemory = 0; motifLast = 0; motifAccent = 0;\r\n    }\r\n    studioReset = 1;\r\n    orchHoldHarmony = 0; orchLevelHarmony = 0;\r\n    orchHoldSub = 0; orchLevelSub = 0;\r\n    orchHoldArpTwo = 0; orchLevelArpTwo = 0;\r\n    orchHoldKeys = 0; orchLevelKeys = 0;\r\n    orchHoldHigh = 0; orchLevelHigh = 0;\r\n    orchHoldLow = 0; orchLevelLow = 0;\r\n    orchHoldStabs = 0; orchLevelStabs = 0;\r\n    orchHoldBrass = 0; orchLevelBrass = 0;\r\n    orchHoldMallet = 0; orchLevelMallet = 0;\r\n    orchHoldAux = 0; orchLevelAux = 0;\r\n    orchThemeNote = 60+filmKey;\r\n    sceneNow = requested;\r\n    cueFamily = bmm_family7(seedNow,sceneNow,harmonicFamily);\r\n    cuePace = bmm_limit(harmonicPace+floor(bmm_gene(seedNow+sceneNow*517,356)*3)-1,0,4);\r\n    if (sceneNow == 2 || sceneNow == 6) cuePace = max(0,cuePace-1);\r\n    if (sceneNow == 1 || sceneNow == 4) cuePace = min(4,cuePace+1);\r\n    if (sceneNow == 0 || sceneNow == 5) formCode = floor(bmm_gene(seedNow*17+83,351)*4);\r\n    else formCode = floor(bmm_gene(seedNow*17+83+sceneNow*149,351)*4);\r\n    quietColor = floor(bmm_gene(seedNow*23+sceneNow*131,501)*4);\r\n    quietAnchor = 0;\r\n    if (sceneNow == 3) {\r\n        if (quietColor == 1) quietAnchor = 3;\r\n        if (quietColor == 2) quietAnchor = 5;\r\n        if (quietColor == 3) quietAnchor = 7;\r\n        formCode = 0;\r\n        if (bmm_gene(seedNow,504) > 0.7) formCode = 2;\r\n    }\r\n    if (sceneNow == 2) { quietAnchor = 6; formCode = 3; }\r\n    if (sceneNow == 4 || sceneNow == 5) formCode = 3;\r\n    if (sceneNow == 6) { suspenseKind12 = floor(bmm_gene(seedNow*29+211,1220)*4); formCode = 3; }\r\n    suspenseDrone12 = 0;\r\n    quietStage = 0;\r\n    formPart = 0; bmmSectionBar = -1; partLength = 4; formBlock = 0; formCycle = 0; sectionChord = -1; cadenceHold = 0;\r\n    melodyHold = 0; melodyOn = 0; melodicArp = 0; melodyGate = 0;\r\n    clock = 1; tick = -1; bar = -1; cueBar = -1;\r\n    cueTime = 0; evt = 0; phraseCount = 0; motifCursor = 0;\r\n    nextAlien = 0.12; nextSuspense = 0.35; nextLove = 0.1;\r\n    harmonyAge = 999; harmonyLength = 2; chordStep = 0; chordCount = -1; chordHit = 0; chordAtk = 0; kickBody = 0; kickClick = 0; snareBody = 0; snareBuzz = 0; hatOpen = 0; clapEnv = 0;\r\n    bassEnv = 0; leadEnv = 0; arpEnv = 0; counterEnv = 0;\r\n    kickEnv = 0; snareEnv = 0; hatEnv = 0; tomEnv = 0; hitEnv = 0;\r\n    textureEnv = 0; chordGate = 0; chordGateSmooth = 0; arpExcite = 0; leadExcite = 0; arpFeedback = 0; leadFeedback = 0; lastMelody = 60+filmKey; lastCounter = 67+filmKey;\r\n}\r\n// A film defines a musical culture; a scene defines a different event grammar.\r\nlet hasBass = bmm_has(ensemble,0);\r\nlet hasArp = bmm_has(ensemble,1);\r\nlet hasLead = bmm_has(ensemble,2);\r\nlet hasBed = bmm_has(ensemble,3);\r\nlet hasKit = bmm_has(ensemble,4);\r\nlet cueSeed = seedNow+7919*(sceneNow+1);\r\nlet effectiveMode = filmScale;\r\nif (tonality > 0.82 && filmScale == 4) effectiveMode = 0;\r\nif (tonality > 0.9 && filmKind == 3) effectiveMode = 1;\r\nif (sceneNow == 2 && experimental > 0.4) effectiveMode = 4;\r\nif (sceneNow == 3) {\r\n    effectiveMode = 1;\r\n    if (quietColor == 1 || quietColor == 3) effectiveMode = 0;\r\n    if (0.35 > tonality && quietColor == 2) effectiveMode = 5;\r\n}\r\nif (sceneNow == 7 && tonality > 0.45) effectiveMode = 3;\r\nif (sceneNow == 6) effectiveMode = 2;\r\n// Conventional cues get a more functional option, not universal major/minor.\r\nlet tonalCue12 = 0;\r\nlet tonalVariant12 = floor(bmm_gene(seedNow*17+39,1230)*4);\r\nlet tonalScene12 = sceneNow;\r\nif (sceneNow == 5) tonalScene12 = 0;\r\nif (sceneNow == 0 || sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || sceneNow == 7) {\r\n    if (tonality > 0.86 || (tonality > 0.55 && bmm_gene(seedNow+tonalScene12*193,1232) > 0.28)) tonalCue12 = 1;\r\n}\r\nif (tonalCue12 == 1) {\r\n    if (effectiveMode == 4 || effectiveMode == 2) effectiveMode = 0;\r\n    if (sceneNow == 7) effectiveMode = 1;\r\n}\r\nlet titleKind13 = floor(bmm_gene(seedNow*19+73,1301)*4);\r\nlet titleRhythm13 = floor(bmm_gene(seedNow*23+97,1302)*3);\r\nlet battleKind13 = floor(bmm_gene(seedNow*31+131,1303)*3);\r\nlet titleMode13 = 1;\r\nif (filmScale == 0 || filmScale == 2 || filmScale == 4 || filmScale == 5) titleMode13 = 0;\r\nif (sceneNow == 5) effectiveMode = 1;\r\nif (sceneNow == 0) effectiveMode = titleMode13;\r\nif (sceneNow == 4) { effectiveMode = 0; if (formPart == 4) effectiveMode = 1; }\r\nlet bpm = 88+30*dnaA; let bm = 0.7; let am = 0.6; let lm = 0.8; let pm = 0.85; let dm = 0.45;\r\nif (filmKind == 0) { bpm = bpm-12; pm = 1; dm = dm*0.5; }\r\nif (filmKind == 1) { bpm = bpm-10; bm = 0.9; lm = 0.6; }\r\nif (filmKind == 2) { bpm = bpm+14; bm = 1; dm = 0.8; }\r\nif (filmKind == 3) { bpm = bpm-8; lm = 1; pm = 1; }\r\nif (filmKind == 4) { pm = 1; lm = 0.95; }\r\nif (filmKind == 5) { bpm = bpm+15; bm = 0.85; dm = 0.85; am = 0.9; }\r\nif (sceneNow == 1) { bpm = bmm_limit(bpm+30,124,158); bm = 1; am = 1; lm = 0.65; pm = 0.28; dm = 1; }\r\nif (sceneNow == 2) { bpm = 48+16*dnaA; bm = 0.40; am = 0.68; lm = 0.82; pm = 0.95; dm = 0; }\r\nif (sceneNow == 3) { bpm = 64+20*dnaA; bm = 0.48; am = 0.48; lm = 1.15; pm = 1; dm = 0.11; }\r\nif (sceneNow == 4) {\r\n    bpm = 120+24*dnaA+8*battleKind13;\r\n    bm = 1.02; am = 1.0; lm = 1.02; pm = 0.9; dm = 1.05;\r\n    if (formPart == 0) { bpm = bpm*0.92; bm = 0.8; dm = 0.65; }\r\n    if (formPart == 2) { bpm = bpm*1.04; lm = 0.92; }\r\n    if (formPart == 3) { bpm = bpm*1.07; lm = 1.15; dm = 1.12; }\r\n    if (formPart == 4) { bpm = bpm*0.93; lm = 1.2; dm = 0.85; }\r\n}\r\nif (sceneNow == 5) { bpm = bpm+4; lm = 1; pm = 1; dm = 0.5; }\r\nif (sceneNow == 6) {\r\n    bpm = 57+15*dnaA; bm = 0.78; am = 0.60; lm = 0.36; pm = 0.88; dm = 0.13;\r\n    if (suspenseKind12 == 1) { bpm = 78+20*dnaA; am = 0.9; }\r\n    if (suspenseKind12 == 2) { bpm = 64+20*dnaA; bm = 0.85; am = 0.7; }\r\n    if (suspenseKind12 == 3) { bpm = 66+16*dnaA; bm = 0.78; am = 0.6; dm = 0.23; }\r\n}\r\nif (sceneNow == 7) { bpm = bpm+8; bm = 0.85; am = 0.25; lm = 1; pm = 1; dm = 0.65; }\r\nif (sceneNow == 0 || sceneNow == 5) {\r\n    if (styleCode == 0) { bpm = 116+20*dnaA; dm = 0.85; am = 1; pm = 0.45; }\r\n    if (styleCode == 1) { bpm = 112+16*dnaA; dm = 0.95; am = 0.8; }\r\n    if (styleCode == 2) { bpm = 100+20*dnaA; dm = 0.95; bm = 1; pm = 0.75; }\r\n    if (styleCode == 3) { bpm = 78+24*dnaA; dm = 0.45; lm = 1; }\r\n    if (styleCode == 4) { bpm = 66+18*dnaA; dm = 0.15; pm = 0.7; }\r\n    if (styleCode == 5) { bpm = 50+22*dnaA; dm = 0; pm = 0.95; am = 0.45; }\r\n    if (styleCode == 6) { bpm = 120+20*dnaA; dm = 1; am = 1; pm = 0.4; }\r\n    if (styleCode == 7) { bpm = 70+14*dnaA; dm = 0.55; pm = 0.9; }\r\n}\r\nif (sceneNow == 5) {\r\n    bpm = 108+20*dnaA;\r\n    if (styleCode == 0 || styleCode == 1 || styleCode == 6) bpm = 120+14*dnaA;\r\n    if (styleCode == 2) bpm = 106+18*dnaA;\r\n    if (styleCode == 3 || styleCode == 5 || styleCode == 7) bpm = 94+18*dnaA;\r\n    bm = 0.84; am = 0.72; lm = 1.22; pm = 1; dm = 0.85;\r\n    if (formPart == 2) { lm = 0.94; dm = 0.72; }\r\n    if (formPart == 3) { lm = 1.27; dm = 0.96; }\r\n}\r\nlet phaseArc = bmm_mod(cueTime,72+48*dnaB)/(72+48*dnaB);\r\narc = 0.5+(0.45*sin(phaseArc*6.2831853-1.5707963))*development;\r\nif (sceneNow == 4) {\r\n    arc = 0.42+0.12*bmm_limit(bmmSectionBar/7,0,1);\r\n    if (formPart == 1) arc = 0.58+0.15*bmm_limit(bmmSectionBar/7,0,1);\r\n    if (formPart == 2) arc = 0.72+0.17*bmm_limit(bmmSectionBar/7,0,1);\r\n    if (formPart == 3) arc = 0.8+0.19*bmm_limit(bmmSectionBar/7,0,1);\r\n    if (formPart == 4) arc = 0.9-0.18*bmm_limit(bmmSectionBar/3,0,1);\r\n}\r\nif (sceneNow == 5) {\r\n    arc = 0.72;\r\n    if (formPart == 2) arc = 0.57;\r\n    if (formPart == 3 || formPart == 4) arc = 0.9;\r\n}\r\nlet density = bmm_limit(0.15+0.65*orchestration+0.2*arc,0,1);\r\nlet section = formPart;\r\nlet desired = bpm*(0.96+0.08*danger)*(0.96+0.08*arc);\r\nlet bridgeProgress10 = bmm_limit(bridgeAge/max(1,bridgeLength*0.5),0,1);\r\nlet bridgeEase10 = bridgeProgress10*bridgeProgress10*(3-2*bridgeProgress10);\r\nlet bridgeAction10 = 0;\r\nif (bridgeTo == 1 || bridgeTo == 4 || bridgeTo == 7) bridgeAction10 = 1;\r\nif (bridgeStage == 1) {\r\n    // A destination-tempo estimate guides the outgoing phrase. The precise\r\n    // target tempo takes over at the cue boundary, without resetting beatTempo.\r\n    let nextTempo10 = 88+30*dnaA;\r\n    if (filmKind == 0) nextTempo10 = nextTempo10-12;\r\n    if (filmKind == 1) nextTempo10 = nextTempo10-10;\r\n    if (filmKind == 2) nextTempo10 = nextTempo10+14;\r\n    if (filmKind == 3) nextTempo10 = nextTempo10-8;\r\n    if (filmKind == 5) nextTempo10 = nextTempo10+15;\r\n    if (bridgeTo == 1) nextTempo10 = bmm_limit(nextTempo10+30,124,158);\r\n    if (bridgeTo == 2) nextTempo10 = 48+16*dnaA;\r\n    if (bridgeTo == 3) nextTempo10 = 64+20*dnaA;\r\n    if (bridgeTo == 4) nextTempo10 = (120+24*dnaA+8*battleKind13)*0.92;\r\n    if (bridgeTo == 5) {\r\n        nextTempo10 = 108+20*dnaA;\r\n        if (styleCode == 0 || styleCode == 1 || styleCode == 6) nextTempo10 = 120+14*dnaA;\r\n        if (styleCode == 2) nextTempo10 = 106+18*dnaA;\r\n        if (styleCode == 3 || styleCode == 5 || styleCode == 7) nextTempo10 = 94+18*dnaA;\r\n    }\r\n    if (bridgeTo == 6) {\r\n        let destSus12 = floor(bmm_gene(seedNow*29+211,1220)*4);\r\n        nextTempo10 = 57+15*dnaA;\r\n        if (destSus12 == 1) nextTempo10 = 78+20*dnaA;\r\n        if (destSus12 == 2) nextTempo10 = 64+20*dnaA;\r\n        if (destSus12 == 3) nextTempo10 = 66+16*dnaA;\r\n    }\r\n    if (bridgeTo == 7) nextTempo10 = nextTempo10+8;\r\n    desired = bridgeTempo+(nextTempo10-bridgeTempo)*bridgeEase10*0.82;\r\n}\r\nif (sceneNow == 3) desired = desired*(1+0.12*(1-organization)*sin(cueTime*0.64));\r\nlet tempoSlew10 = 2;\r\nif (bridgeStage == 2) tempoSlew10 = 0.45+1.55*bridgeEase10;\r\nbeatTempo = beatTempo+(desired-beatTempo)*min(1,d*tempoSlew10);\r\nif (play) {\r\n    cueTime = cueTime+d;\r\n    let swing = 0;\r\n    if (sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || filmKind == 5) swing = (0.035+0.13*bmm_gene(seedNow,116))*(1-organization*0.45);\r\n    let swingTime = 1+swing;\r\n    if (bmm_mod(tick+1,2) == 0) swingTime = 1-swing;\r\n    clock = clock+beatTempo*4*d/(60*swingTime);\r\n    bridgeBoundary = 0;\r\n    if (clock >= 1) {\r\n        clock = clock-1; tick = tick+1; evt = evt+1;\r\n        orchTick = 1;\r\n        if (tick >= meter || tick == 0) {\r\n            tick = 0; bar = bar+1; cueBar = cueBar+1;\r\n            bridgeBoundary = 1;\r\n            phraseCount = floor(cueBar/4);\r\n            let nextBlock = floor(cueBar/4);\r\n            let nextPart = bmm_form7(nextBlock,formCode);\r\n            if (sceneNow == 0 || sceneNow == 5) {\r\n                let block14 = bmm_mod(nextBlock,8);\r\n                nextPart = 1;\r\n                if (block14 == 2 || block14 == 3) nextPart = 2;\r\n                if (block14 == 6) nextPart = 3;\r\n                if (block14 == 7) nextPart = 4;\r\n            }\r\n            if (cueBar == 0 || nextPart != formPart) {\r\n                formPart = nextPart; bmmSectionBar = 0; sectionChord = -1; harmonyAge = 999; cadenceHold = 0;\r\n                motifCursor = 0; melodyHold = 0; melodyOn = 0; melodicArp = 0;\r\n            } else { bmmSectionBar = bmmSectionBar+1; }\r\n            formBlock = nextBlock;\r\n            let fullLength = 8;\r\n            if (formCode == 1) fullLength = 10;\r\n            if (formCode == 2) fullLength = 9;\r\n            formCycle = floor(nextBlock/fullLength);\r\n            partLength = 4;\r\n            if (bmm_form7(nextBlock+1,formCode) == formPart) partLength = 8;\r\n            if (bmm_form7(max(0,nextBlock-1),formCode) == formPart && nextBlock > 0) partLength = 8;\r\n            if (sceneNow == 0 || sceneNow == 5) { partLength = 8; if (formPart >= 3) partLength = 4; }\r\n            meter = filmMeter;\r\n            if (sceneNow == 1) { meter = 16; if (complexity > 0.85 && dnaC > 0.7 && bmm_mod(bar,4) == 3) meter = 14; }\r\n            if (sceneNow == 4) {\r\n                meter = 16;\r\n                if (battleKind13 == 1 && complexity > 0.62 && formPart == 2 && bmm_mod(cueBar,4) == 3) meter = 14;\r\n                if (battleKind13 == 2 && complexity > 0.8 && formPart == 3 && bmm_mod(cueBar,4) == 3) meter = 20;\r\n            }\r\n            if (sceneNow == 3) { meter = 16; if (quietColor == 2) meter = 12; }\r\n            if (sceneNow == 2 || sceneNow == 6 || sceneNow == 5) meter = 16;\r\n            if (sceneNow == 7) meter = 12;\r\n            if (organization > 0.92) meter = 16;\r\n        }\r\n        // Independent clock: chords can change within a bar or last many bars.\r\n        harmonyAge = harmonyAge+1;\r\n        harmonyLength = bmm_duration6(cuePace,movement,sceneNow,max(0,sectionChord),seedNow+formPart*1103+sceneNow*517,danger);\r\n        if (formPart == 0 && movement > 0.06 && 0.96 > movement) harmonyLength = min(64,harmonyLength*2);\r\n        if (formPart == 2 && movement > 0.06 && 0.96 > movement) harmonyLength = max(2,harmonyLength*0.5);\r\n        if (formPart == 3 && movement > 0.06 && 0.96 > movement) harmonyLength = max(2,harmonyLength*0.75);\r\n        if (sceneNow == 3) {\r\n            harmonyLength = meter;\r\n            if (0.24 > movement) harmonyLength = meter*2;\r\n            if (movement > 0.78) harmonyLength = max(4,floor(meter/2));\r\n            if (0.06 > movement) harmonyLength = 128;\r\n        }\r\n        if (sceneNow == 2) {\r\n            harmonyLength = meter*2;\r\n            if (formPart == 2 || movement > 0.72) harmonyLength = meter;\r\n            if (0.22 > movement) harmonyLength = meter*4;\r\n            if (movement > 0.94) harmonyLength = floor(meter/2);\r\n        }\r\n        if (sceneNow == 6) {\r\n            harmonyLength = meter*2;\r\n            if (0.25 > movement || formPart == 0) harmonyLength = meter*4;\r\n            if (formPart == 2 && movement > 0.25 || movement > 0.78) harmonyLength = meter;\r\n            if (0.06 > movement) harmonyLength = 128;\r\n        }\r\n        // Preserve the movement control and independent harmonic clock.\r\n        // Tonal cues use simple metrical durations instead of irregular changes.\r\n        if (tonalCue12 == 1 && movement > 0.06 && 0.96 > movement) {\r\n            harmonyLength = meter;\r\n            if (0.28 > movement) harmonyLength = meter*2;\r\n            if (movement > 0.78) harmonyLength = max(4,floor(meter/2));\r\n            if (sceneNow == 1 && 0.65 > movement) harmonyLength = meter*2;\r\n        }\r\n        // Keep theme chords aligned to phrase bars. In battle the movement\r\n        // control can compress the harmonic rhythm during the rally.\r\n        let titleActive13 = sceneNow == 5 || sceneNow == 0;\r\n        if (titleActive13) harmonyLength = meter;\r\n        if (sceneNow == 4) {\r\n            harmonyLength = meter;\r\n            if (0.22 > movement && formPart != 4) harmonyLength = meter*2;\r\n            if (movement > 0.76 && (formPart == 2 || formPart == 3)) harmonyLength = floor(meter/2);\r\n        }\r\n        let cadence = 0;\r\n        if (sceneNow != 2 && sceneNow != 6 && movement > 0.06 && 0.96 > movement && formPart != 0 && formPart != 3) {\r\n            if (bmmSectionBar == partLength-1 && tick == 0) cadence = 1;\r\n            if (bmmSectionBar == partLength-1 && tick == floor(meter*0.5)) cadence = 2;\r\n        }\r\n        if (sceneNow == 3 || sceneNow == 2 || titleActive13 || sceneNow == 4) cadence = 0;\r\n        let introChange = formPart == 0 && bmmSectionBar == 2 && tick == 0 && sectionChord == 0 && movement > 0.06;\r\n        if (titleActive13 || sceneNow == 4) introChange = 0;\r\n        let titleChange13 = titleActive13 && tick == 0 && cadenceHold == 0;\r\n        if ((harmonyAge >= harmonyLength && cadenceHold == 0 && !titleActive13) || sectionChord == -1 || cadence > 0 || introChange || titleChange13) {\r\n            if (cadence > 0) cadenceHold = 1;\r\n            harmonyAge = 0; chordCount = chordCount+1; sectionChord = sectionChord+1;\r\n            let sectionSeed = seedNow+formPart*1103;\r\n            let harmonicChoice = bmm_gene(sectionSeed+sceneNow*7919+sectionChord*7,35);\r\n            let hScene = sceneNow;\r\n            if (sceneNow == 5 && repetition > 0.6) hScene = 0;\r\n            let step = bmm_styleProg(sectionSeed,hScene,sectionChord,styleCode,tonality);\r\n            let fam = cueFamily;\r\n            if (formPart == 2 && development > 0.3) fam = bmm_mod(cueFamily+1+floor(bmm_gene(cueSeed,353)*3),8);\r\n            if (formPart == 3 && development > 0.3) fam = bmm_mod(cueFamily+4,8);\r\n            if (0.2 > harmony) fam = 0;\r\n            if (harmony > 0.85 && tension > 0.7) fam = 7;\r\n            let offset = bmm_root6(sectionChord,sectionSeed,hScene,fam,effectiveMode,tonality,styleCode);\r\n            if (fam != 0 && fam != 5 && sectionChord > 0 && bmm_mod(sectionChord,8) != 0) {\r\n                if (sceneNow == 1 && bmm_mod(sectionChord,4) == 3) offset = bmm_mod(offset+2,12);\r\n                if (sceneNow == 2 && bmm_mod(sectionChord,4) == 2) offset = bmm_mod(offset+6,12);\r\n                if (sceneNow == 3 && bmm_mod(sectionChord,4) == 1) offset = bmm_mod(offset+5,12);\r\n                if (sceneNow == 4 && bmm_mod(sectionChord,4) == 3) offset = bmm_mod(offset+6,12);\r\n                if (sceneNow == 6 && bmm_mod(sectionChord,4) == 1) offset = 1;\r\n                if (sceneNow == 7 && bmm_mod(sectionChord,4) == 2) offset = 7;\r\n            }\r\n            // Each cue starts from a different characteristic region of the film key.\r\n            let anchor = 0;\r\n            if (sceneNow == 1) anchor = 0;\r\n            if (sceneNow == 2) anchor = 6;\r\n            if (sceneNow == 3) anchor = bmm_degree(3,effectiveMode);\r\n            if (sceneNow == 4) anchor = 3;\r\n            if (sceneNow == 6) anchor = 1;\r\n            if (sceneNow == 7) anchor = 7;\r\n            if (0.2 > harmony) anchor = bmm_degree(bmm_mod(sceneNow,7),effectiveMode);\r\n            if (formPart == 2 && development > 0.3) anchor = bmm_mod(anchor+3+2*floor(bmm_gene(cueSeed,354)*2),12);\r\n            if (formPart == 3 && development > 0.3) anchor = bmm_mod(anchor+7,12);\r\n            offset = bmm_mod(offset+anchor,12);\r\n            if (formPart == 4 && sectionChord == 0) offset = 7;\r\n            if (formPart == 4 && sectionChord > 0) offset = 0;\r\n            let approach = 7;\r\n            if (fam == 1 || fam == 3) approach = 8;\r\n            if (fam == 2 || fam == 5) approach = 10;\r\n            if (fam == 6 || fam == 7) approach = 6;\r\n            if (formPart == 4) { anchor = 0; approach = 7; }\r\n            if (cadence == 1) { offset = bmm_mod(anchor+approach,12); step = 4; }\r\n            if (cadence == 2) { offset = anchor; step = 0; }\r\n            if (0.22 > repetition && formCycle > 0 && cadence == 0 && harmonicChoice > 0.7) offset = bmm_mod(offset+5,12);\r\n            chordStep = step;\r\n            root = 43+filmKey; chordRoot = root+offset;\r\n            third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\r\n            fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\r\n            extSize = 12;\r\n            if (fam == 1) { third = 3+floor(harmonicChoice*2); fifthSize = 7; }\r\n            if (fam == 2) { third = 5; fifthSize = 7; extSize = 14; }\r\n            if (fam == 3) { third = 3; fifthSize = 7; extSize = 10; }\r\n            if (fam == 4 || fam == 5) { third = 4; fifthSize = 7; extSize = 10; }\r\n            if (fam == 6) { third = 5; fifthSize = 10; extSize = 15; }\r\n            if (fam == 7) { third = 3; fifthSize = 6; extSize = 9; }\r\n            if ((styleCode == 0 || styleCode == 6) && 0.45 > harmony) { third = 7; fifthSize = 12; extSize = 19; }\r\n            if ((styleCode == 2 || styleCode == 7 || sceneNow == 3) && harmony > 0.35 && fam != 7) extSize = 14;\r\n            if (harmony > 0.55 && fam == 0) extSize = bmm_degree(step+6,effectiveMode)-bmm_degree(step,effectiveMode);\r\n            if (tension > 0.8 && harmonicChoice > 0.3) { third = 1; fifthSize = 6; extSize = 13; }\r\n            if (0.15 > tension && fam == 0) { fifthSize = 7; extSize = 12; }\r\n            if (sceneNow == 7 && tension > 0.3 && 0.8 > tension) { third = 4; fifthSize = 7; }\r\n            if (sceneNow == 2 && experimental > 0.5) { third = 1+floor(dnaD*5); fifthSize = 6; extSize = 13; }\r\n            if (sceneNow == 3 && fam != 7) { fifthSize = 7; if (harmonicChoice > 0.5) extSize = 14; }\r\n            if (sceneNow == 1 && fam == 2) { third = 7; fifthSize = 12; extSize = 19; }\r\n            if ((cadence == 1 && approach == 7) || (formPart == 4 && sectionChord == 0)) { third = 4; fifthSize = 7; extSize = 10; }\r\n            if ((cadence == 2 && (fam == 0 || fam == 4 || formPart == 4)) || (formPart == 4 && sectionChord > 0)) {\r\n                third = bmm_degree(2,effectiveMode); fifthSize = 7; extSize = 12;\r\n            }\r\n            // Only the two quiet cues replace the existing harmony grammar.\r\n            if (sceneNow == 3) {\r\n                let phrasePos = bmm_mod(sectionChord,8);\r\n                step = bmm_loveStep9(phrasePos,quietColor,formPart);\r\n                if (bmmSectionBar == partLength-2 && movement > 0.24 && 0.78 > movement && formPart != 0 && formPart != 4) step = 4;\r\n                if (bmmSectionBar == partLength-1) {\r\n                    if (bmmSectionBar == 3 && formPart == 1 && partLength == 4) step = 0;\r\n                    else if (movement > 0.78 && tick == 0) step = 4;\r\n                    else step = 0;\r\n                }\r\n                chordStep = step;\r\n                chordRoot = root+quietAnchor+bmm_degree(step,effectiveMode);\r\n                third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\r\n                fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\r\n                extSize = 14;\r\n                if (harmony > 0.52) extSize = bmm_degree(step+6,effectiveMode)-bmm_degree(step,effectiveMode);\r\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\r\n                if (formPart == 4 || bmmSectionBar == partLength-1 && step == 0) { third = bmm_degree(2,effectiveMode); fifthSize = 7; extSize = 14; }\r\n                if (harmony > 0.86 && step == 3 && tension > 0.65) third = 3;\r\n            }\r\n            if (sceneNow == 2) {\r\n                let p9 = bmm_mod(sectionChord,4);\r\n                let alienOffset = 0;\r\n                quietStage = formPart;\r\n                if (formPart == 0 || formPart == 1) {\r\n                    if (p9 == 1) alienOffset = 2;\r\n                    if (p9 == 2) alienOffset = 5;\r\n                    if (p9 == 3) alienOffset = 0;\r\n                    if (quietColor == 1 && p9 == 1) alienOffset = 1;\r\n                    if (quietColor == 2 && p9 == 2) alienOffset = 6;\r\n                    if (quietColor == 3 && p9 == 1) alienOffset = 8;\r\n                    third = 5; fifthSize = 7; extSize = 14;\r\n                    if (quietColor == 2) { third = 2; fifthSize = 6; extSize = 13; }\r\n                }\r\n                if (formPart == 2) {\r\n                    if (p9 == 1) alienOffset = 1;\r\n                    if (p9 == 2) alienOffset = 6;\r\n                    if (p9 == 3) alienOffset = 3;\r\n                    third = 1; fifthSize = 6; extSize = 13;\r\n                    if (0.35 > tension) { third = 3; fifthSize = 7; extSize = 14; }\r\n                }\r\n                if (formPart == 3) {\r\n                    if (p9 == 1) alienOffset = 5;\r\n                    if (p9 == 2) alienOffset = 7;\r\n                    third = 4; fifthSize = 7; extSize = 14;\r\n                    if (quietColor == 2) third = 3;\r\n                }\r\n                if (formPart == 4) { alienOffset = 0; third = 5; fifthSize = 7; extSize = 12; }\r\n                if (experimental > 0.75 && formPart == 2) extSize = 13+0.35*dnaD;\r\n                chordRoot = root+quietAnchor+alienOffset;\r\n            }\r\n            if (tonalCue12 == 1) {\r\n                step = bmm_tonalStep12(sectionChord,tonalVariant12,formPart,tonalScene12);\r\n                if (cadence == 1) step = 4;\r\n                if (cadence == 2) step = 0;\r\n                let tonalAnchor12 = 0;\r\n                if (sceneNow == 4) tonalAnchor12 = 3;\r\n                if (sceneNow == 7) tonalAnchor12 = 7;\r\n                chordStep = step;\r\n                chordRoot = root+tonalAnchor12+bmm_degree(step,effectiveMode);\r\n                third = bmm_degree(step+2,effectiveMode)-bmm_degree(step,effectiveMode);\r\n                fifthSize = bmm_degree(step+4,effectiveMode)-bmm_degree(step,effectiveMode);\r\n                extSize = 12;\r\n                if (harmony > 0.55) extSize = 14;\r\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\r\n                if (tension > 0.86 && sceneNow == 4 && formPart == 2 && step != 0 && step != 4) fifthSize = 6;\r\n            }\r\n            if (titleActive13) {\r\n                let titleBar13 = bmm_mod(bmmSectionBar,8);\r\n                let titleContrast13 = 0; if (formPart == 2 || formPart == 3) titleContrast13 = 1;\r\n                step = bmm_titleStep13(titleBar13,titleKind13,titleContrast13);\r\n                let titleScale13 = titleMode13;\r\n                if (sceneNow == 5) titleScale13 = 1;\r\n                if (formPart == 4) { step = 0; if (titleBar13 == 0) step = 3; if (titleBar13 == 1) step = 4; }\r\n                chordStep = step;\r\n                chordRoot = root+bmm_degree(step,titleScale13);\r\n                third = bmm_degree(step+2,titleScale13)-bmm_degree(step,titleScale13);\r\n                fifthSize = bmm_degree(step+4,titleScale13)-bmm_degree(step,titleScale13);\r\n                extSize = 12; if (harmony > 0.8 && step == 0) extSize = 14;\r\n                if (step == 4) { third = 4; fifthSize = 7; extSize = 10; }\r\n            }\r\n            if (sceneNow == 4) {\r\n                let battlePos13 = sectionChord;\r\n                if (formPart == 4) battlePos13 = bmmSectionBar;\r\n                let battleRoot13 = bmm_battleRoot13(battleKind13,formPart,battlePos13);\r\n                if (formPart == 3 && bmmSectionBar >= 6) battleRoot13 = 7;\r\n                chordRoot = root+battleRoot13;\r\n                third = 3; fifthSize = 7; extSize = 12;\r\n                if (battleRoot13 == 8 || battleRoot13 == 3) third = 4;\r\n                if (battleRoot13 == 1) { third = 4; extSize = 13; }\r\n                if (battleRoot13 == 6) { third = 3; fifthSize = 6; extSize = 9; }\r\n                if (battleRoot13 == 7) { third = 4; extSize = 10; if (tension > 0.68 && formPart != 4) extSize = 13; }\r\n                if (formPart == 4 && battleRoot13 == 0) { third = 4; fifthSize = 7; extSize = 12; }\r\n            }\r\n            if (sceneNow == 6) {\r\n                // The bass stays on the film tonic. Upper structures move by\r\n                // semitone, minor third and tritone only at phrase landmarks.\r\n                let p12 = bmm_mod(sectionChord,4);\r\n                let shift12 = 0;\r\n                if (formPart == 1 && p12 == 1) shift12 = 1;\r\n                if (formPart == 1 && p12 == 2) shift12 = 3;\r\n                if (formPart == 2) { shift12 = 1; if (p12 == 1 || p12 == 3) shift12 = 6; if (p12 == 2) shift12 = 3; }\r\n                if (formPart == 3 && p12 == 1) shift12 = 1;\r\n                if (formPart == 4) shift12 = 0;\r\n                chordRoot = root+shift12;\r\n                third = 3; fifthSize = 7; extSize = 13;\r\n                if (suspenseKind12 == 0) { third = 5; fifthSize = 7; extSize = 13; }\r\n                if (suspenseKind12 == 1) { third = 3; fifthSize = 7; extSize = 14; }\r\n                if (suspenseKind12 == 2) { third = 1; fifthSize = 6; extSize = 13; }\r\n                if (suspenseKind12 == 3) { third = 3; fifthSize = 6; extSize = 10; }\r\n                if (0.3 > tension) { third = 3; fifthSize = 7; extSize = 12; }\r\n                if (formPart == 2 && tension > 0.5) { third = 1; fifthSize = 6; extSize = 13; }\r\n                if (formPart == 4) { third = 5; fifthSize = 7; extSize = 12; }\r\n            }\r\n            padTarget1 = bmm_oct7(chordRoot+12,padTarget1,48,72);\r\n            padTarget2 = bmm_oct7(chordRoot+12+third,padTarget2,52,77);\r\n            padTarget3 = bmm_oct7(chordRoot+12+fifthSize,padTarget3,55,81);\r\n            padTarget4 = bmm_oct7(chordRoot+12+extSize,padTarget4,60,86);\r\n            pad1Hz = bmm_hz(padTarget1); pad2Hz = bmm_hz(padTarget2);\r\n            pad3Hz = bmm_hz(padTarget3); pad4Hz = bmm_hz(padTarget4); chordHit = 1; chordAtk = 0; studioChord = 1;\r\n            if (hasBass == 1 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6) { bassHz = bmm_hz(chordRoot-12); bassEnv = 0.7; bassAttack = 0; studioBass = 1; }\r\n        }\r\n        // A shared suspended dominant is the last harmonic waypoint.\r\n        // It is introduced only at a bar boundary, before the incoming cue.\r\n        if (bridgeStage == 1 && bridgePivot == 0 && bridgeAge >= bridgeLength*0.18 && tick == 0) {\r\n            let pivotRoot10 = root+7;\r\n            if (bridgeTo == 2) pivotRoot10 = root+6+7;\r\n            if (bridgeTo == 3) {\r\n                let color10 = floor(bmm_gene(seedNow*23+3*131,501)*4);\r\n                if (color10 == 1) pivotRoot10 = root+3+7;\r\n                if (color10 == 2) pivotRoot10 = root+5+7;\r\n                if (color10 == 3) pivotRoot10 = root+7+7;\r\n            }\r\n            chordRoot = pivotRoot10; third = 5; fifthSize = 7; extSize = 14;\r\n            padTarget1 = bmm_oct7(chordRoot+12,padTarget1,48,72);\r\n            padTarget2 = bmm_oct7(chordRoot+12+third,padTarget2,52,77);\r\n            padTarget3 = bmm_oct7(chordRoot+12+fifthSize,padTarget3,55,81);\r\n            padTarget4 = bmm_oct7(chordRoot+12+extSize,padTarget4,60,86);\r\n            pad1Hz = bmm_hz(padTarget1); pad2Hz = bmm_hz(padTarget2);\r\n            pad3Hz = bmm_hz(padTarget3); pad4Hz = bmm_hz(padTarget4);\r\n            chordHit = 1; chordAtk = 0; studioChord = 1;\r\n            cadenceHold = 1; harmonyAge = 0; bridgePivot = 1;\r\n        }\r\n        let rr = bmm_gene(seedNow+evt*13,60+sceneNow);\r\n        let zz = bmm_gene(seedNow+evt*23,71+sceneNow);\r\n        let local = bmm_mod(tick,4);\r\n        let patternIndex = bmm_mod(evt,8+floor(dnaC*4));\r\n        let phraseMod = bmm_mod(phraseCount,6);\r\n        let themeIndex = bmm_mod(motifCursor,8);\r\n        if (0.35 > repetition && phraseMod == 2) themeIndex = 7-themeIndex;\r\n        let degree = bmm_phrase6(themeIndex,cueSeed,styleCode);\r\n        if (sceneNow == 5) degree = bmm_phrase6(themeIndex,seedNow+7919,styleCode);\r\n        if (themeIndex == 0 || themeIndex == 4) degree = chordStep+2*floor(bmm_gene(cueSeed,129+themeIndex)*3);\r\n        if (0.4 > repetition && phraseMod == 3) degree = 4-degree;\r\n        if (0.5 > repetition && phraseMod == 4) degree = bmm_themeDegree(themeIndex,cueSeed+129);\r\n        if (sceneNow == 5 && phraseCount > 1) degree = bmm_themeDegree(themeIndex,seedNow+129);\r\n        if (0.45 > melody && zz > 0.5) degree = degree+floor(rr*9)-4;\r\n        let note = root+24+bmm_degree(degree,effectiveMode);\r\n        if (themeIndex == 0 || themeIndex == 4 || (tonality > 0.8 && local == 0)) {\r\n            note = chordRoot+24;\r\n            if (rr > 0.33) note = note+third;\r\n            if (rr > 0.66) note = chordRoot+24+fifthSize;\r\n        }\r\n        if (cheese > 0.7 && sceneNow != 2 && sceneNow != 6) {\r\n            note = chordRoot+24; if (bmm_mod(themeIndex,4) == 1) note = note+third;\r\n            if (bmm_mod(themeIndex,4) == 2) note = note+fifthSize;\r\n            if (bmm_mod(themeIndex,4) == 3) note = note+12;\r\n        }\r\n        if (tension > 0.75 && rr > 0.5) note = note+1;\r\n        if (0.45 > tonality && rr > tonality) note = note+floor(zz*9)-4;\r\n        if (experimental > 0.7 && tonality > 0.45 && rr > 0.8) note = note+0.25+0.5*zz;\r\n        let leadTrig = 0; let bassTrig = 0; let arpTrig = 0; let counterTrig = 0;\r\n        let kickTrig = 0; let snareTrig = 0; let hatTrig = 0; let tomTrig = 0;\r\n        let bassNote = chordRoot-12; let arpNote = chordRoot+12;\r\n        let chordTone = bmm_mod(patternIndex,4);\r\n        if (chordTone == 1) arpNote = arpNote+third;\r\n        if (chordTone == 2) arpNote = arpNote+fifthSize;\r\n        if (chordTone == 3) arpNote = arpNote+extSize;\r\n        // 0: opening titles \u2014 long phrases and cadences; no relentless beat.\r\n        if (sceneNow == 0) {\r\n            if (tick == 0 || (tick == 10 && melody > 0.4)) leadTrig = 1;\r\n            if (tick == 0) bassTrig = 1;\r\n            if (arc > 0.4 && bmm_mod(tick,3) == 0) arpTrig = 1;\r\n            if (arc > 0.6 && tick == 0 && bmm_mod(bar,4) == 0) kickTrig = 1;\r\n            if (tick == 7 && phraseCount > 0) counterTrig = 1;\r\n        }\r\n        // 1: chase \u2014 independent 3/5/7-cell ostinatos with syncopated accents.\r\n        if (sceneNow == 1) {\r\n            let cycleSize = 3+2*floor(dnaC*3);\r\n            let groove = bmm_mod(styleCode+floor(bmm_gene(seedNow,117)*3),4);\r\n            bassTrig = local == 0 || local == 2 || (groove == 2 && local == 3);\r\n            arpTrig = 1;\r\n            if (0.25 > rhythm && bmm_mod(evt,2) != 0) arpTrig = 0;\r\n            let patternPos = bmm_mod(evt,cycleSize);\r\n            arpNote = chordRoot+12;\r\n            if (patternPos == 1 || patternPos == 5) arpNote = arpNote+third;\r\n            if (patternPos == 2 || patternPos == 4) arpNote = arpNote+fifthSize;\r\n            if (patternPos == 3 || patternPos == 6) arpNote = arpNote+12;\r\n            bassNote = chordRoot-12;\r\n            if (local == 2 && groove == 1) bassNote = bassNote+12;\r\n            if (local == 3 && groove == 2) bassNote = bassNote+7;\r\n            leadTrig = bmm_mod(bar,4) == 3 && (tick == 0 || tick == 6 || tick == 11);\r\n            kickTrig = tick == 0 || tick == 8 || tick == 10;\r\n            if (groove == 0) kickTrig = local == 0;\r\n            if (groove == 1) kickTrig = tick == 0 || tick == 3 || tick == 6 || tick == 8 || tick == 11;\r\n            if (groove == 2) kickTrig = tick == 0 || tick == 6 || tick == 8 || tick == 13;\r\n            if (groove == 3) kickTrig = tick == 0 || tick == 2 || tick == 7 || tick == 8 || tick == 10 || tick == 14;\r\n            snareTrig = tick == 4 || tick == 12;\r\n            if (meter == 14) snareTrig = tick == 4 || tick == 10;\r\n            hatTrig = 1;\r\n            tomTrig = tick >= meter-3 && bmm_mod(bar,4) == 3;\r\n            if (bmm_mod(bar,4) == 3 && tick == meter-2) snareTrig = 1;\r\n        }\r\n        // 2: alien encounter \u2014 completely independent free-time event scheduler below.\r\n        // 3: love scene \u2014 separate elastic phrase scheduler below, sparse bass.\r\n        if (sceneNow == 3) {\r\n            bassTrig = tick == 0 && bmm_mod(bar,2) == 0;\r\n            if (hasLead == 0 && hasArp == 1) {\r\n                arpTrig = tick == 0 || tick == 4 || tick == 9;\r\n                arpNote = chordRoot+12+bmm_degree(bmm_themeDegree(bmm_mod(evt,8),cueSeed),effectiveMode);\r\n            }\r\n        }\r\n        // 4: final battle \u2014 thematic antiphony, odd meters and dramatic attacks.\r\n        if (sceneNow == 4) {\r\n            bassTrig = bmm_mod(evt,3) == 0 || tick == 0;\r\n            arpTrig = bmm_mod(evt,5) == 0 || (rhythm > 0.5 && local == 2);\r\n            leadTrig = (tick == 0 || tick == 3 || tick == 9) && bmm_mod(bar,2) == 0;\r\n            counterTrig = (tick == 2 || tick == 7 || tick == 11) && bmm_mod(bar,2) == 1;\r\n            kickTrig = tick == 0 || tick == 6 || tick == 10;\r\n            snareTrig = tick == 4 || tick == meter-4;\r\n            hatTrig = bmm_mod(tick,2) == 0 && rr > 0.2;\r\n            tomTrig = tick >= meter-3;\r\n        }\r\n        // 5: end credits \u2014 recapitulation of shared film material, broader resolutions.\r\n        if (sceneNow == 5) {\r\n            leadTrig = tick == 0 || tick == 6 || tick == 12;\r\n            bassTrig = tick == 0 || tick == 8;\r\n            arpTrig = bmm_mod(tick,4) == 2;\r\n            counterTrig = tick == 10 && phraseCount > 0;\r\n            kickTrig = tick == 0; snareTrig = tick == 8 && arc > 0.5;\r\n            hatTrig = bmm_mod(tick,4) == 0 && arc > 0.4;\r\n        }\r\n        // 6: suspense \u2014 pedal, irregular free-time gestures, sparse clock events.\r\n        if (sceneNow == 6) {\r\n            bassNote = root-12; bassTrig = tick == 0 && bmm_mod(bar,3) == 0;\r\n        }\r\n        // 7: hero arrives \u2014 compound-meter fanfare with staggered brass responses.\r\n        if (sceneNow == 7) {\r\n            leadTrig = tick == 0 || tick == 3 || tick == 6;\r\n            counterTrig = tick == 9;\r\n            bassTrig = tick == 0 || tick == 6;\r\n            kickTrig = tick == 0; tomTrig = tick == meter-2;\r\n            note = root+24+bmm_degree(bmm_mod(motifCursor,4)*2,effectiveMode);\r\n        }\r\n        // Distinct arrangement grammars for titles and credits. A chase retains its\r\n        // continuous rhythmic engine, and the quiet dramatic cues retain free time.\r\n        if (sceneNow == 0 || sceneNow == 5) {\r\n            if (styleCode == 0) {\r\n                bassTrig = local == 0 || local == 2; arpTrig = 1;\r\n                kickTrig = local == 0; snareTrig = tick == 4 || tick == 12; hatTrig = local == 0 || local == 2;\r\n                leadTrig = tick == 0 && bmm_mod(bar,2) == 1; counterTrig = 0;\r\n                arpNote = chordRoot+12+bmm_mod(tick,3)*7;\r\n            }\r\n            if (styleCode == 1) {\r\n                bassTrig = tick == 0 || tick == 3 || tick == 6 || tick == 8 || tick == 11 || tick == 14;\r\n                arpTrig = local == 2 || local == 3; leadTrig = tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 14;\r\n                kickTrig = tick == 0 || tick == 6 || tick == 8 || tick == 11; snareTrig = tick == 4 || tick == 12; hatTrig = 1;\r\n            }\r\n            if (styleCode == 2) {\r\n                bassTrig = tick == 0 || tick == 3 || tick == 7 || tick == 8 || tick == 10 || tick == 13 || tick == 15;\r\n                if (tick == 7 || tick == 13) bassNote = bassNote+12;\r\n                if (tick == 3 || tick == 15) bassNote = bassNote+fifthSize;\r\n                arpTrig = local == 1 || local == 3; leadTrig = tick == 2 || tick == 5 || tick == 11;\r\n                kickTrig = tick == 0 || tick == 3 || tick == 7 || tick == 10; snareTrig = tick == 4 || tick == 12; hatTrig = 1;\r\n            }\r\n            if (styleCode == 3) {\r\n                bassTrig = tick == 0; arpTrig = bmm_mod(tick,3) == 0;\r\n                leadTrig = tick == 0 || tick == 6 || tick == 9; counterTrig = tick == 3 || tick == 12;\r\n                kickTrig = tick == 0 && bmm_mod(bar,2) == 0; snareTrig = 0; hatTrig = 0; tomTrig = tick == meter-2;\r\n            }\r\n            if (styleCode == 4) {\r\n                bassTrig = tick == 0 && bmm_mod(bar,2) == 0; arpTrig = tick == 3 || tick == 11;\r\n                leadTrig = tick == 7 && bmm_mod(bar,3) == 1; counterTrig = tick == meter-2 && bmm_mod(bar,3) == 2;\r\n                kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\r\n            }\r\n            if (styleCode == 5) {\r\n                bassTrig = tick == 0 && bmm_mod(bar,4) == 0; arpTrig = tick == 5 && bmm_mod(bar,2) == 0;\r\n                leadTrig = tick == 0 && bmm_mod(bar,2) == 1; counterTrig = tick == 9 && bmm_mod(bar,2) == 0;\r\n                kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\r\n            }\r\n            if (styleCode == 6) {\r\n                bassTrig = local == 0 || local == 1 || local == 3; arpTrig = bmm_mod(evt,3) == 0;\r\n                leadTrig = tick == 0 || tick == 7; kickTrig = tick == 0 || tick == 2 || tick == 6 || tick == 8 || tick == 13;\r\n                snareTrig = tick == 4 || tick == 12 || (tick == 15 && bmm_mod(bar,4) == 3); hatTrig = 1;\r\n                tomTrig = tick == meter-2;\r\n            }\r\n            if (styleCode == 7) {\r\n                bassTrig = tick == 0 || tick == 6; arpTrig = tick == 2 || tick == 5 || tick == 8 || tick == 11;\r\n                leadTrig = tick == 0 || tick == 5 || tick == 9; counterTrig = tick == 11;\r\n                kickTrig = tick == 0 || tick == 8; snareTrig = tick == 6; hatTrig = local == 2;\r\n            }\r\n        }\r\n        if (styleCode == 2 && (sceneNow == 0 || sceneNow == 5 || sceneNow == 1)) { if (local == 1 || local == 3) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\r\n        if (styleCode == 1 && (sceneNow == 0 || sceneNow == 5)) { if (local == 2) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\r\n        if (styleCode == 4 || styleCode == 6) { if (tick == 0 || tick == 7 || tick == 11) { chordHit = 1; chordAtk = 0; studioChord = 1; } }\r\n        // Film character modifies the composition, not simply the playback speed.\r\n        if (filmKind == 5 && sceneNow != 2 && sceneNow != 6 && sceneNow != 3) {\r\n            if (tick == 3 || tick == 11) bassTrig = 1;\r\n            if (tick == 6 && rr > 0.3) arpTrig = 1;\r\n        }\r\n        if (filmKind == 0 && sceneNow != 0 && sceneNow != 5 && sceneNow != 1 && sceneNow != 4 && sceneNow != 7) { kickTrig = 0; snareTrig = 0; hatTrig = 0; }\r\n        if (filmKind == 1 && sceneNow == 6) bassNote = root-12;\r\n        if (0.2 > organization && sceneNow != 1 && sceneNow != 4) {\r\n            if (rr > 0.5) leadTrig = 0;\r\n            if (zz > 0.6) arpTrig = 0;\r\n        }\r\n        if (rhythm > 0.85 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6) { if (tick == 7 || tick == 15) kickTrig = 1; }\r\n        if (sceneNow != 2 && sceneNow != 3 && sceneNow != 6) {\r\n            if (danger > 0.65) {\r\n                if (local == 2 || (danger > 0.85 && local == 3)) bassTrig = 1;\r\n                if (local == 1 || local == 3) arpTrig = 1;\r\n                if (tick == 7 || tick == 15) kickTrig = 1;\r\n                if (danger > 0.85 && bmm_mod(bar,2) == 1 && tick >= meter-3) tomTrig = 1;\r\n            }\r\n            if (0.18 > danger && sceneNow != 1) { if (local != 0) arpTrig = 0; if (tick != 0) kickTrig = 0; tomTrig = 0; }\r\n        }\r\n        if (complexity > 0.8 && sceneNow != 2 && sceneNow != 3 && sceneNow != 6 && rr > 0.67) {\r\n            if (bmm_mod(evt,5) == 0) counterTrig = 1;\r\n            if (bmm_mod(evt,7) == 0) arpTrig = 1;\r\n        }\r\n        if (0.18 > complexity && sceneNow != 1) { if (local != 0) arpTrig = 0; counterTrig = 0; }\r\n        // Song-form arrangement and explicit rhythmic melodic phrases.\r\n        // Quiet alien/suspense cues retain separate free-time gestures.\r\n        let composed = 0;\r\n        let noteHold = 0;\r\n        let slot = -1;\r\n        let themeScene = sceneNow;\r\n        if (sceneNow == 5) themeScene = 0;\r\n        let phrasePart = formPart;\r\n        if (formPart == 0 || formPart == 4) phrasePart = 1;\r\n        let pattern = floor(bmm_gene(seedNow+themeScene*7919+phrasePart*1103,359)*4);\r\n        if (sceneNow != 2 && sceneNow != 6) {\r\n            leadTrig = 0;\r\n            slot = bmm_slot7(tick,meter,pattern);\r\n            if (sceneNow == 1 && formPart == 0 && bmmSectionBar == 0) slot = -1;\r\n            if (formPart == 0 && bmmSectionBar == 0) slot = -1;\r\n            if (formPart == 0 && 2 > bmmSectionBar && slot > 0) slot = -1;\r\n            if (formPart == 3 && development > 0.3 && slot > 1) slot = -1;\r\n            if (formPart == 4 && bmmSectionBar >= 2 && slot > 0) slot = -1;\r\n            if (sceneNow == 1 && bmm_mod(bmmSectionBar,4) == 3 && slot == 3) slot = -1;\r\n            if (sceneNow == 3 && bmm_mod(bmmSectionBar,2) == 1 && slot == 3) slot = -1;\r\n            if (formPart != 4 && bmm_mod(bmmSectionBar,4) == 3 && slot == 2 && melody > 0.5) slot = -1;\r\n            if (0.3 > theme && slot > 0 && slot != 2) slot = -1;\r\n            if (0.18 > theme && bmm_mod(bmmSectionBar,2) == 1) slot = -1;\r\n            if (theme > 0.03 && slot >= 0) {\r\n                let phraseIdx = bmm_mod(bmmSectionBar,4)*4+slot;\r\n                degree = bmm_hook7(seedNow,themeScene,phrasePart,phraseIdx);\r\n                if (formPart == 3 && development > 0.3) degree = 5-degree;\r\n                let melodyBase = root+24;\r\n                if (melodyBase > 74) melodyBase = melodyBase-12;\r\n                note = melodyBase+bmm_degree(degree,effectiveMode);\r\n                if (formPart == 2 && development > 0.3) note = note+3;\r\n                if (slot == 0 || slot == 2 || melody > 0.85) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                if (bmm_mod(bmmSectionBar,4) == 3 && slot == 3) note = bmm_oct7(chordRoot,note,55,88);\r\n                if (formPart == 4 && bmmSectionBar >= 2) note = bmm_oct7(root,72,55,88);\r\n                if (cheese > 0.75 && slot == 1) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                if (tension > 0.85 && slot == 1) note = note+1;\r\n                if (tonalCue12 == 1) {\r\n                    degree = bmm_phrase12(seedNow,tonalScene12,phrasePart,bmmSectionBar,slot);\r\n                    let base12 = root+24;\r\n                    if (sceneNow == 4) base12 = base12+3;\r\n                    if (sceneNow == 7) base12 = base12+7;\r\n                    base12 = bmm_oct7(base12,69,60,76);\r\n                    note = base12+bmm_degree(degree,effectiveMode);\r\n                    // Strong beats land on chord tones; weaker beats are\r\n                    // neighboring notes, keeping the phrase singable.\r\n                    let near12 = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                    if (slot == 0 || slot == 2 || bmm_mod(bmmSectionBar,4) == 3 && slot == 3) note = near12;\r\n                    else if (abs(note-near12) > 2) note = near12;\r\n                    if (bmmSectionBar > 0) note = bmm_oct7(note,lastMelody,55,88);\r\n                    if (bmmSectionBar == partLength-1 && slot == 3 || formPart == 4 && bmmSectionBar >= 2) note = bmm_oct7(chordRoot,note,55,88);\r\n                }\r\n                let nextSlot = slot+1;\r\n                if (formPart == 4 && bmmSectionBar >= 2) nextSlot = 4;\r\n                if (formPart == 3 && development > 0.3 && slot == 1) nextSlot = 4;\r\n                if (bmm_mod(bmmSectionBar,4) == 3 && slot == 1 && melody > 0.5) nextSlot = 3;\r\n                let span = max(1,bmm_slotTime7(meter,pattern,nextSlot)-tick);\r\n                noteHold = span*60/(beatTempo*4)*(0.5+0.47*melody)*(1-0.22*danger);\r\n                if (formPart == 4 && bmmSectionBar >= 2) noteHold = span*60/(beatTempo*4)*0.96;\r\n                composed = 1; leadTrig = 1;\r\n            }\r\n            // A returns in the same register with the same material.\r\n            // B introduces a new phrase and chord grammar; C strips accompaniment.\r\n            if (development > 0.3) {\r\n                if (formPart == 0) { if (sceneNow != 1) { counterTrig = 0; if (bmmSectionBar == 0) { hatTrig = 0; snareTrig = 0; } } }\r\n                if (formPart == 2) { if (sceneNow != 1 && sceneNow != 4 && local == 1) arpTrig = 1; }\r\n                if (formPart == 3) {\r\n                    counterTrig = 0;\r\n                    if (sceneNow != 1 && sceneNow != 4) { arpTrig = 0; hatTrig = 0; snareTrig = 0; if (hasBed == 1 && hasLead == 1) bassTrig = 0; }\r\n                    if (sceneNow == 1 || sceneNow == 4) { if (local == 1 || local == 3) arpTrig = 0; hatTrig = local == 0 || local == 2; }\r\n                }\r\n                if (formPart == 4) { counterTrig = 0; if (bmmSectionBar >= 2) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; arpTrig = 0; } }\r\n            }\r\n            if (composed && hasLead == 1) counterTrig = 0;\r\n        }\r\n        // Two purpose-built cue grammars override only their own event choices.\r\n        if (sceneNow == 3) {\r\n            leadTrig = 0; bassTrig = 0; arpTrig = 0; counterTrig = 0;\r\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\r\n            composed = 0;\r\n            let loveBar = bmm_mod(bmmSectionBar,8);\r\n            let loveSlot = -1;\r\n            if (tick == 0) loveSlot = 0;\r\n            if (tick == floor(meter*0.5)) loveSlot = 1;\r\n            if (tick == floor(meter*0.75) && bmm_mod(loveBar,2) == 0) loveSlot = 2;\r\n            if (loveBar == 7 || bmmSectionBar == partLength-1 || formPart == 4) { if (tick != 0) loveSlot = -1; }\r\n            if (formPart == 0 && bmmSectionBar == 0 && tick != floor(meter*0.5)) loveSlot = -1;\r\n            if (formPart == 0 && bmmSectionBar == 0 && tick == floor(meter*0.5)) loveSlot = 0;\r\n            if (0.25 > theme && loveSlot > 0) loveSlot = -1;\r\n            if (loveSlot >= 0 && theme > 0.03) {\r\n                degree = bmm_loveNote9(loveBar,loveSlot,quietColor,formPart);\r\n                let loveBase = bmm_oct7(root+quietAnchor,67,60,72);\r\n                note = loveBase+bmm_degree(degree,effectiveMode);\r\n                // Preserve passing tones and the melodic contour. Strong\r\n                // beats prefer a nearby chord tone, not a repeated pitch.\r\n                if (loveSlot == 0) {\r\n                    let loveTarget = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                    if (2 > abs(loveTarget-note)) note = loveTarget;\r\n                }\r\n                if (loveSlot == 2 && tonality > 0.9) {\r\n                    let loveTarget = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                    if (2 > abs(loveTarget-note)) note = loveTarget;\r\n                }\r\n                if (loveBar == 7 || bmmSectionBar == partLength-1 || formPart == 4) note = bmm_oct7(chordRoot,loveBase,55,88);\r\n                let loveSpan = meter-tick;\r\n                if (loveSlot == 0 && loveBar != 7 && bmmSectionBar != partLength-1 && formPart != 4 && theme >= 0.25) loveSpan = floor(meter*0.5);\r\n                if (loveSlot == 1 && bmm_mod(loveBar,2) == 0 && theme >= 0.25) loveSpan = floor(meter*0.25);\r\n                noteHold = max(1,loveSpan)*60/(beatTempo*4)*(0.76+0.22*melody);\r\n                composed = 1; leadTrig = 1;\r\n            }\r\n            if (tick == 0 || (formPart == 2 && tick == floor(meter*0.5))) {\r\n                bassTrig = 1; bassNote = chordRoot-12;\r\n                if (tick != 0) bassNote = bassNote+7;\r\n            }\r\n            if (hasLead == 1 && hasArp == 1 && orchestration > 0.25) {\r\n                if (tick == floor(meter*0.25) || tick == floor(meter*0.75) || (formPart == 2 && tick == floor(meter*0.5))) {\r\n                    arpTrig = 1; arpNote = bmm_oct7(chordRoot+third,60,48,72);\r\n                    if (tick >= floor(meter*0.5)) arpNote = bmm_oct7(chordRoot+fifthSize,64,48,76);\r\n                }\r\n            }\r\n            if (rhythm > 0.65 && formPart == 2) { kickTrig = tick == 0; hatTrig = tick == floor(meter*0.5); }\r\n            if (formPart == 4 && bmmSectionBar >= 2) arpTrig = 0;\r\n            if (hasBed == 1 && tick == 0) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n        }\r\n        if (sceneNow == 2) {\r\n            leadTrig = 0; bassTrig = 0; arpTrig = 0; counterTrig = 0;\r\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0;\r\n            composed = 0;\r\n            let alienBar = bmm_mod(bmmSectionBar,4);\r\n            let signalSlot = -1;\r\n            if (formPart == 0 || formPart == 1) {\r\n                if (alienBar == 0 && tick == 0) signalSlot = 0;\r\n                if (alienBar == 0 && tick == 10) signalSlot = 1;\r\n                if (alienBar == 1 && tick == 4) signalSlot = 2;\r\n                if (formPart == 1 && alienBar == 2 && tick == 0) signalSlot = 0;\r\n                if (formPart == 1 && alienBar == 3 && tick == 4) signalSlot = 2;\r\n            }\r\n            if (formPart == 2) {\r\n                if (tick == 0) signalSlot = 0;\r\n                if (tick == 5) signalSlot = 1;\r\n                if (tick == 11) signalSlot = 2;\r\n            }\r\n            if (formPart == 3) {\r\n                if (alienBar == 0 && tick == 0) signalSlot = 0;\r\n                if (alienBar == 0 && tick == 8) signalSlot = 1;\r\n                if (alienBar == 1 && tick == 0) signalSlot = 2;\r\n                if (alienBar == 2 && tick == 0) signalSlot = 0;\r\n                if (alienBar == 3 && tick == 0) signalSlot = 2;\r\n            }\r\n            if (formPart == 4 && alienBar == 0 && tick == 0) signalSlot = 0;\r\n            if (formPart == 4 && alienBar == 1 && tick == 8) signalSlot = 2;\r\n            if (0.30 > theme && signalSlot == 1) signalSlot = -1;\r\n            if (signalSlot >= 0 && theme > 0.03) {\r\n                let signalRoot = bmm_oct7(root+quietAnchor,70,60,78);\r\n                note = signalRoot+bmm_alienSignal9(quietColor,signalSlot,formPart);\r\n                if (formPart == 2 && tension > 0.75 && signalSlot == 1) note = note+1;\r\n                if (formPart == 3 && signalSlot == 2) note = bmm_chordnote7(note,chordRoot,third,fifthSize,extSize);\r\n                noteHold = (60/beatTempo)*(0.55+0.7*melody);\r\n                if (formPart == 3 || signalSlot == 2) noteHold = noteHold*1.6;\r\n                composed = 1; leadTrig = 1;\r\n                if (formPart == 2 && hasLead == 1 && hasArp == 1 && signalSlot == 2) {\r\n                    arpTrig = 1; arpNote = note-12;\r\n                }\r\n            }\r\n            if (tick == 0 && (alienBar == 0 || formPart == 2 || formPart == 3 && alienBar == 2)) {\r\n                bassTrig = 1; bassNote = chordRoot-12;\r\n            }\r\n            if (hasLead == 1 && hasArp == 1 && formPart == 2 && (tick == 3 || tick == 9 || tick == 14)) {\r\n                arpTrig = 1; arpNote = bmm_oct7(chordRoot+fifthSize,60,48,72);\r\n                if (tick == 9) arpNote = arpNote+1;\r\n            }\r\n            if (formPart == 2 && alienBar == 0 && tick == 0 && danger > 0.45) hitEnv = 0.65;\r\n            if (hasBed == 1 && tick == 0 && (alienBar == 0 || formPart == 2)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n        }\r\n        // The battle has interlocking rhythmic accents, space for dramatic\r\n        // calls, and a rising rally rather than continuously maximal activity.\r\n        if (sceneNow == 4) {\r\n            leadTrig = 0; counterTrig = 0; composed = 0;\r\n            let battleBar13 = bmm_mod(bmmSectionBar,4);\r\n            let batAccent13 = tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 13;\r\n            if (battleKind13 == 1) batAccent13 = tick == 0 || tick == 3 || tick == 7 || tick == 9 || tick == 12;\r\n            if (battleKind13 == 2) batAccent13 = tick == 0 || tick == 2 || tick == 5 || tick == 8 || tick == 11 || tick == 14;\r\n            bassTrig = batAccent13;\r\n            arpTrig = bmm_mod(tick,2) == 0 || batAccent13;\r\n            kickTrig = batAccent13;\r\n            snareTrig = tick == 4 || tick == meter-4;\r\n            hatTrig = bmm_mod(tick,2) == 0;\r\n            tomTrig = 0;\r\n            bassNote = bmm_oct7(chordRoot,36,28,48);\r\n            if (tick == 6 || tick == 10 || tick == 11) bassNote = bassNote+fifthSize;\r\n            if (tick == meter-3 && rhythm > 0.55) bassNote = bassNote+12;\r\n            arpNote = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,bmm_mod(floor(tick/2)+battleBar13,4)),64,52,79);\r\n            if (formPart == 0) {\r\n                arpTrig = bmm_mod(tick,4) == 2; bassTrig = tick == 0 || tick == 8;\r\n                kickTrig = tick == 0 || tick == 10; snareTrig = tick == meter-4 && battleBar13 >= 2;\r\n                hatTrig = bmm_mod(tick,4) == 0 && battleBar13 >= 2;\r\n            }\r\n            if (formPart == 2) {\r\n                if (danger > 0.48) arpTrig = 1;\r\n                if (battleBar13 == 3 && tick >= meter-3) tomTrig = 1;\r\n            }\r\n            if (formPart == 3) {\r\n                if (bmmSectionBar == 0 && 8 > tick) { bassTrig = tick == 0; arpTrig = 0; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; }\r\n                else { arpTrig = 1; hatTrig = 1; }\r\n                if (battleBar13 == 3 && tick >= meter-4) tomTrig = 1;\r\n                if (bmmSectionBar == 7 && tick >= meter-4) { bassTrig = 0; arpTrig = 0; kickTrig = 0; hatTrig = 0; snareTrig = 0; tomTrig = 0; }\r\n            }\r\n            if (formPart == 4) {\r\n                bassTrig = tick == 0 || tick == 8; arpTrig = bmm_mod(tick,2) == 0;\r\n                kickTrig = tick == 0 || tick == 8; snareTrig = tick == 4 || tick == 12;\r\n                hatTrig = bmm_mod(tick,2) == 0;\r\n                if (bmmSectionBar >= 2) { bassTrig = tick == 0; arpTrig = tick == 0 || tick == 4; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; }\r\n            }\r\n            if (0.28 > rhythm && !batAccent13) arpTrig = 0;\r\n            if (0.18 > rhythm && tick != 0) { bassTrig = 0; arpTrig = 0; }\r\n            // Theme fragments return as rhythmically distinctive calls.\r\n            let batSlot13 = -1;\r\n            if (tick == 0) batSlot13 = 0;\r\n            if (tick == 3) batSlot13 = 1;\r\n            if (tick == 8) batSlot13 = 2;\r\n            if (tick == meter-3 && battleBar13 == 3) batSlot13 = 3;\r\n            if (formPart == 0 && battleBar13 != 3) batSlot13 = -1;\r\n            if (formPart == 2 && bmm_mod(battleBar13,2) == 1 && tick != 0) batSlot13 = -1;\r\n            if (formPart == 3 && bmmSectionBar == 7 && tick >= meter-4) batSlot13 = -1;\r\n            if (formPart == 4 && bmmSectionBar >= 2 && tick != 0) batSlot13 = -1;\r\n            if (theme > 0.03 && batSlot13 >= 0) {\r\n                let bt13 = chordRoot;\r\n                if (batSlot13 == 1) bt13 = chordRoot+third;\r\n                if (batSlot13 == 2) bt13 = chordRoot+fifthSize;\r\n                if (batSlot13 == 3) bt13 = chordRoot+12;\r\n                if (battleKind13 == 1 && batSlot13 == 0) bt13 = chordRoot+fifthSize;\r\n                if (battleKind13 == 2 && batSlot13 == 1) bt13 = chordRoot+fifthSize;\r\n                note = bmm_oct7(bt13,70+4*(formPart == 3),57,88);\r\n                if (formPart == 4 && bmmSectionBar >= 1) note = bmm_oct7(root,76,60,88);\r\n                degree = 0; composed = 1; leadTrig = 1;\r\n                noteHold = 60/beatTempo*(0.48+0.3*melody);\r\n                if (batSlot13 == 2) noteHold = 60/beatTempo*(1+0.5*melody);\r\n                if (formPart == 4 && bmmSectionBar >= 2) noteHold = 60/beatTempo*3.8;\r\n            }\r\n            if (hasArp == 0 && hasBass == 1 && arpTrig && !bassTrig && rhythm > 0.4) { bassTrig = 1; bassNote = bassNote+12; }\r\n            if (hasBed == 1 && batAccent13 && (formPart == 2 || formPart == 3) && tick != 0 && !(formPart == 3 && bmmSectionBar == 7 && tick >= meter-4)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n            if (formPart == 3 && bmmSectionBar == 1 && tick == 0 || formPart == 4 && bmmSectionBar == 1 && tick == 0) hitEnv = 0.95;\r\n        }\r\n        // A recognizable shared eight-bar theme: opening's A section and\r\n        // credits use the same motif and harmonization, in major at the end.\r\n        if (titleActive13) {\r\n            leadTrig = 0; composed = 0; counterTrig = 0;\r\n            let tb13 = bmm_mod(bmmSectionBar,8);\r\n            let tc13 = 0;\r\n            if (formPart == 2 || formPart == 3) tc13 = 1;\r\n            let u14 = floor(meter*0.25);\r\n            let v14 = floor(meter*0.5);\r\n            let w14 = floor(meter*0.75);\r\n            if (titleRhythm13 == 1) u14 = floor(meter*0.375);\r\n            if (titleRhythm13 == 2) { u14 = floor(meter*0.1875); v14 = floor(meter*0.375); }\r\n            if (tb13 == 1 || tb13 == 5) { u14 = floor(meter*0.375); v14 = floor(meter*0.5); }\r\n            if (tb13 == 3) { u14 = floor(meter*0.5); v14 = meter; }\r\n            if (tb13 == 7 || formPart == 4) { u14 = meter; v14 = meter; }\r\n            let ts13 = -1;\r\n            let next13 = meter;\r\n            if (tick == 0) { ts13 = 0; next13 = u14; }\r\n            if (tick == u14) { ts13 = 1; next13 = v14; }\r\n            if (tick == v14) ts13 = 2;\r\n            if ((tb13 == 1 || tb13 == 5 || tb13 == 2 && tc13 == 1) && formPart != 4) {\r\n                if (tick == v14) next13 = w14;\r\n                if (tick == w14) ts13 = 3;\r\n            }\r\n            if (formPart == 3 && tick != 0) ts13 = -1;\r\n            if (formPart == 4 && tb13 == 3) ts13 = -1;\r\n            if (theme > 0.03 && ts13 >= 0) {\r\n                let titleScale13 = titleMode13;\r\n                if (sceneNow == 5) titleScale13 = 1;\r\n                degree = bmm_line14(tb13,ts13,tc13);\r\n                if (tc13 == 0 && (tb13 == 0 || tb13 == 4)) degree = bmm_cell14(titleKind13,ts13);\r\n                if (formPart == 4) { degree = 7; if (tb13 == 0) degree = 5; if (tb13 == 1) degree = 6; }\r\n                if (tc13 == 0 && tb13 == 7) degree = 0;\r\n                if (tc13 == 0 && tb13 == 4 && ts13 == 2 && (titleKind13 == 1 || titleKind13 == 2)) degree = 4;\r\n                let home14 = bmm_oct7(root,65,60,71);\r\n                note = home14+bmm_degree(degree,titleScale13);\r\n                if (chordStep == 4 && degree == 6 && titleScale13 == 0) note = note+1;\r\n                let gate14 = 0.78+0.19*melody;\r\n                if (tb13 == 3 || tb13 == 7) gate14 = 0.73;\r\n                if (formPart == 4 && tb13 == 2) gate14 = 1.55;\r\n                noteHold = max(1,next13-tick)*60/(beatTempo*4)*gate14;\r\n                composed = 1; leadTrig = 1;\r\n            }\r\n            if (sceneNow == 0) {\r\n                bassNote = bmm_oct7(chordRoot,36,28,47);\r\n                bassTrig = tick == 0 || (tick == floor(meter*0.5) && rhythm > 0.48);\r\n                arpTrig = tick == floor(meter*0.75) && complexity > 0.4;\r\n                arpNote = bmm_oct7(chordRoot+fifthSize,58,50,66);\r\n                if (4 > cueBar) { hatTrig = 0; snareTrig = 0; tomTrig = 0; kickTrig = 0; }\r\n            }\r\n            if (sceneNow == 5) {\r\n                bassTrig = tick == 0 || tick == 4 || tick == 8 || tick == 12;\r\n                bassNote = bmm_oct7(chordRoot,36,28,47);\r\n                if (tick == 4 || tick == 12) bassNote = bassNote+fifthSize;\r\n                arpTrig = bmm_mod(tick,2) == 0;\r\n                if (formPart == 2) arpTrig = bmm_mod(tick,4) == 2;\r\n                arpNote = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(tick/2)+tb13),65,52,79);\r\n                kickTrig = tick == 0 || tick == 8 || tick == 10;\r\n                snareTrig = tick == 4 || tick == 12; hatTrig = bmm_mod(tick,2) == 0; tomTrig = tb13 == 7 && tick >= meter-3;\r\n                if (styleCode == 3 || styleCode == 5 || styleCode == 7) { kickTrig = tick == 0 || tick == 8; hatTrig = bmm_mod(tick,4) == 0; }\r\n                if (formPart == 4 && bmmSectionBar >= 2) { bassTrig = tick == 0; arpTrig = tick == 0 || tick == 4; kickTrig = tick == 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\r\n                if (0.18 > rhythm && tick != 0) { bassTrig = 0; arpTrig = 0; }\r\n                if (hasBed == 1 && tick == 0) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n            }\r\n        }\r\n        // Suspense: a recognizable pedal/pulse cell, no wandering lead tune.\r\n        if (sceneNow == 6) {\r\n            leadTrig = 0; counterTrig = 0; bassTrig = 0; arpTrig = 0;\r\n            kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; composed = 0;\r\n            let susBar12 = bmm_mod(bmmSectionBar,4);\r\n            let susPulse12 = 0;\r\n            let susStep12 = floor(tick/2);\r\n            if (suspenseKind12 == 0) {\r\n                if (formPart == 1 && (tick == 0 || tick == 8)) susPulse12 = 1;\r\n                if (formPart == 2 && bmm_mod(tick,4) == 0) susPulse12 = 1;\r\n            }\r\n            if (suspenseKind12 == 1) {\r\n                if (formPart != 0 && bmm_mod(tick,2) == 0) susPulse12 = 1;\r\n                if (formPart == 0 && bmm_mod(tick,4) == 0) susPulse12 = 1;\r\n                if (formPart == 2 && danger > 0.65) { susPulse12 = 1; susStep12 = tick; }\r\n            }\r\n            if (suspenseKind12 == 2) {\r\n                if (tick == 0 || tick == 3 || tick == 6 || tick == 10 || tick == 13) susPulse12 = 1;\r\n                if (formPart == 0 && tick != 0 && tick != 10) susPulse12 = 0;\r\n                susStep12 = floor(tick/3);\r\n            }\r\n            if (suspenseKind12 == 3) {\r\n                if (tick == 0 || tick == 3 || tick == 8 || tick == 11) susPulse12 = 1;\r\n                if (formPart == 2 && (tick == 6 || tick == 14)) susPulse12 = 1;\r\n            }\r\n            if (0.18 > rhythm && tick != 0) susPulse12 = 0;\r\n            if (formPart == 3 && tick != 0 && tick != 8) susPulse12 = 0;\r\n            if (formPart == 4 && bmmSectionBar >= 2) susPulse12 = 0;\r\n            let pedal12 = bmm_susPulse12(suspenseKind12,susStep12,formPart,tension);\r\n            bassNote = bmm_oct7(root,37,31,47)+pedal12;\r\n            arpNote = bmm_oct7(root,48,40,55)+pedal12;\r\n            if (hasArp == 1 && susPulse12 == 1) arpTrig = 1;\r\n            if (hasArp == 0 && susPulse12 == 1) bassTrig = 1;\r\n            if (hasBass == 1 && tick == 0) { bassTrig = 1; bassNote = bmm_oct7(root,35,28,44); }\r\n            // Isolated upper semitone/tritone calls, especially in the build.\r\n            if (hasLead == 1 && theme > 0.2 && ((formPart == 1 && susBar12 == 3 && tick == 10) || (formPart == 2 && susBar12 == 1 && tick == 6) || (formPart == 2 && susBar12 == 3 && tick == 12))) {\r\n                note = bmm_oct7(chordRoot+fifthSize,76,64,86);\r\n                if (susBar12 == 3) note = bmm_oct7(chordRoot+third,77,64,86);\r\n                noteHold = 60/beatTempo*(0.5+0.45*melody);\r\n                composed = 1; leadTrig = 1;\r\n            }\r\n            // A rare sharp hit is a structural punctuation, not random noise.\r\n            if (formPart == 2 && susBar12 == 3 && tick == 12 || formPart == 3 && bmmSectionBar == 0 && tick == 0) {\r\n                hitEnv = 0.55+0.4*danger;\r\n                if (hasKit == 1 && rhythm > 0.22) tomTrig = 1;\r\n                if (hasBed == 1) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n            }\r\n            if (suspenseKind12 == 3 && hasKit == 1 && rhythm > 0.32 && (tick == 0 || tick == 3) && formPart != 4) kickTrig = 1;\r\n        }\r\n        // Thin the outgoing attacks and gradually introduce the new pulse.\r\n        // Recall the first three attacks over the local triad.\r\n        let recall14 = bmm_mod(cueBar,4);\r\n        if ((sceneNow == 1 || sceneNow == 7 || sceneNow == 4 && formPart != 0) && recall14 == 0 && theme > 0.03) {\r\n            leadTrig = 0; counterTrig = 0; composed = 0;\r\n            let slot14 = -1;\r\n            let t14 = floor(meter*0.25);\r\n            let q14 = floor(meter*0.5);\r\n            if (titleRhythm13 == 1) t14 = floor(meter*0.375);\r\n            if (titleRhythm13 == 2) { t14 = floor(meter*0.1875); q14 = floor(meter*0.375); }\r\n            if (tick == 0) slot14 = 0;\r\n            if (tick == t14) slot14 = 1;\r\n            if (tick == q14) slot14 = 2;\r\n            if (slot14 >= 0) {\r\n                degree = bmm_cell14(titleKind13,slot14);\r\n                note = bmm_oct7(chordRoot,65,60,71);\r\n                if (degree == 2) note = note+third;\r\n                if (degree == 3) note = note+floor((third+fifthSize)*0.5);\r\n                if (degree == 4) note = note+fifthSize;\r\n                let len14 = t14;\r\n                if (slot14 == 1) len14 = q14-t14;\r\n                if (slot14 == 2) len14 = meter-q14;\r\n                noteHold = len14*0.8*60/(beatTempo*4);\r\n                leadTrig = 1; composed = 1;\r\n            }\r\n        }\r\n        if ((sceneNow == 1 || sceneNow == 7 || sceneNow == 4) && recall14 != 0 && leadTrig && melody > 0.4) {\r\n            note = bmm_oct7(note,lastMelody,59,82);\r\n        }\r\n        if (titleActive13 && hasLead == 1 && (leadTrig || formPart == 3)) arpTrig = 0;\r\n        if (titleActive13 && formPart == 4 && bmmSectionBar >= 2) {\r\n            arpTrig = 0; bassTrig = tick == 0 && bmmSectionBar == 2;\r\n            kickTrig = bassTrig; hatTrig = 0; tomTrig = 0; snareTrig = 0;\r\n        }\r\n        if (bridgeStage == 1 && bridgeAction10 == 0) {\r\n            if (bridgeEase10 > 0.35 && tick != 0) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\r\n            if (bridgeEase10 > 0.65 && tick != 0) { arpTrig = 0; bassTrig = 0; }\r\n        }\r\n        if (bridgeStage == 1 && bridgeEase10 > 0.75 && tick != 0) { leadTrig = 0; counterTrig = 0; }\r\n        if (bridgeStage == 2 && bridgeEase10 > 0 && 0.35 > bridgeEase10 && tick != 0) { hatTrig = 0; tomTrig = 0; }\r\n        if (0.15 > rhythm || hasKit == 0) { kickTrig = 0; snareTrig = 0; hatTrig = 0; tomTrig = 0; }\r\n        if (hasLead == 0) {\r\n            if (leadTrig && hasArp == 1) { arpTrig = 1; arpNote = note; if (composed) melodicArp = 1; }\r\n            leadTrig = 0; counterTrig = 0;\r\n        }\r\n        if (hasBass == 0) bassTrig = 0;\r\n        if (hasArp == 0) arpTrig = 0;\r\n        // A drumless / padless cue is not forced to acquire a missing instrument.\r\n        // Reassign the driving figure to an existing chord or bass instrument.\r\n        if (sceneNow == 1 && hasArp == 0 && hasBass == 1 && rhythm > 0.2) { bassTrig = 1; if (local == 1 || local == 3) bassNote = bassNote+12; }\r\n        if (sceneNow != 2 && sceneNow != 3 && sceneNow != 6 && sceneNow != 4 && sceneNow != 5 && hasBed == 1 && (chordModel == 1 || chordModel == 4 || chordModel == 8 || chordModel == 9 || chordModel == 5)) {\r\n            if (tick == 0 || (sceneNow == 1 && (local == 0 || local == 3)) || (filmKind == 5 && local == 2)) { chordHit = 1; chordAtk = 0; studioChord = 1; }\r\n        }\r\n        if (leadTrig && theme > 0.03 && (composed || (rr > 0.12*(1-theme) && (density > 0.35 || tick == 0)))) {\r\n            lastMelody = note;\r\n            if (lastMelody > 88) lastMelody = lastMelody-12;\r\n            if (55 > lastMelody) lastMelody = lastMelody+12;\r\n            leadHz = bmm_hz(lastMelody); leadEnv = 0.85;\r\n            if (sceneNow == 3) leadEnv = 0.79+0.12*(bmm_mod(bmmSectionBar,8) == 5);\r\n            if (sceneNow == 2) leadEnv = 0.72+0.18*(formPart == 2); leadAttack = 0; studioLead = 1; leadExcite = 1;\r\n            if (composed) {\r\n                melodyOn = 1;\r\n                melodyHold = noteHold;\r\n            }\r\n            motifLast = degree; motifMemory = degree; motifAccent = rr;\r\n            motifCursor = motifCursor+1;\r\n        }\r\n        if (bassTrig && density > 0.2) { bassHz = bmm_hz(bassNote); bassEnv = 0.45+0.45*zz; bassAttack = 0; studioBass = 1; }\r\n        if (arpTrig && (composed || melodicArp == 0 || 0 >= melodyHold || sceneNow == 6) && (density > 0.4 || sceneNow == 1 || sceneNow == 6 || hasLead == 0) && (rr > 0.16*(1-rhythm) || sceneNow == 1 || sceneNow == 6 || composed)) {\r\n            if (composed && hasLead == 0) {\r\n                melodicArp = 1; melodyOn = 1; melodyHold = noteHold;\r\n                if (arpNote > 88) arpNote = arpNote-12;\r\n                if (55 > arpNote) arpNote = arpNote+12;\r\n                motifCursor = motifCursor+1;\r\n            } else { melodicArp = 0; if (0.4 > repetition && sceneNow == 7) arpNote = arpNote+bmm_degree(floor(zz*3)-1,effectiveMode); }\r\n            if (melodicArp == 1) orchThemeNote = arpNote;\r\n            arpHz = bmm_hz(arpNote); arpEnv = 0.53+0.4*rr; if (sceneNow == 1 && local == 0) arpEnv = 1; arpAttack = 0; studioArp = 1; arpExcite = 1;\r\n        }\r\n        if (counterTrig && density > 0.55 && theme > 0.2) {\r\n            lastCounter = bmm_fit(root+19+bmm_degree(4-motifLast,effectiveMode),lastCounter,55,82);\r\n            counterHz = bmm_hz(lastCounter); counterEnv = 0.6; counterAttack = 0; studioCounter = 1;\r\n        }\r\n        if (kickTrig) { kickEnv = 1; kickBody = 0.92+0.08*rr; kickClick = 1; kickPhase = 0; studioKick = kickBody; }\r\n        if (snareTrig) { snareEnv = 0.85+0.15*rr; snareBody = 1; snareBuzz = 1; snarePhase = 0; studioSnare = snareEnv; clapEnv = 1; drumGate = 1; }\r\n        if (hatTrig) {\r\n            hatEnv = 0.24+0.28*zz; studioHat = 1;\r\n            if (local == 0 || local == 2) hatEnv = 0.57+0.28*zz;\r\n            if (local == 2 && (sceneNow == 1 || filmKind == 5)) { hatOpen = 0.6+0.3*rr; studioOpen = 1; }\r\n        }\r\n        if (tomTrig) { tomEnv = 0.9; tomPhase = 0; studioTom = tomEnv; }\r\n        if (tick == 0 && sceneNow == 7 && bmm_mod(bar,4) == 0) hitEnv = 0.9;\r\n    }\r\n    // Free time uses elapsed seconds, not the metric clock.\r\n    // Slow, sparse sound-design accents follow the contact motif's form.\r\n    if (sceneNow == 2 && cueTime >= nextAlien) {\r\n        let color9 = bmm_gene(seedNow+floor(cueTime*3),509);\r\n        nextAlien = cueTime+5+color9*7;\r\n        textureHz = bmm_hz(root+quietAnchor-12)*(1+experimental*0.012*color9);\r\n        textureEnv = 0.14+0.15*color9;\r\n        if (formPart == 2) { textureHz = bmm_hz(root+quietAnchor-6); textureEnv = 0.30+0.25*tension; }\r\n        if (formPart == 3 || formPart == 4) textureEnv = textureEnv*0.4;\r\n    }\r\n    // Quiet, seeded swells between the metric gestures. No random high notes.\r\n    if (sceneNow == 6 && cueTime >= nextSuspense) {\r\n        let sx12 = bmm_gene(seedNow+floor(cueTime*3),1225);\r\n        nextSuspense = cueTime+6+sx12*8;\r\n        textureHz = bmm_hz(root-12);\r\n        textureEnv = 0.16+0.15*tension;\r\n        if (formPart == 2) textureEnv = 0.3+0.2*tension;\r\n    }\r\n}\r\n// Procedural orchestra: independent note clocks and voice leading, never\r\n// modify the original five core roles. Budget grows and recedes with form.\r\nlet orchBudget11 = floor(orchCapacity*min(1,orchestration/0.7)+0.5);\r\nlet orchSection11 = 1;\r\nif (development > 0.15) {\r\n    if (formPart == 0) orchSection11 = 0.40+0.12*bmm_limit(bmmSectionBar,0,3);\r\n    if (formPart == 1) orchSection11 = 0.75;\r\n    if (formPart == 2) orchSection11 = 1;\r\n    if (formPart == 3) orchSection11 = 0.50;\r\n    if (formPart == 4) orchSection11 = 0.80;\r\n}\r\nif (sceneNow == 1 || sceneNow == 4 || sceneNow == 7) orchSection11 = min(1,orchSection11+0.22*scale);\r\nif (sceneNow == 2 || sceneNow == 6) orchSection11 = orchSection11*0.70;\r\nif (sceneNow == 3) orchSection11 = orchSection11*0.84;\r\nif (sceneNow == 4) { if (formPart == 0) orchSection11 = 0.42; if (formPart == 1) orchSection11 = 0.76; if (formPart == 2) orchSection11 = 0.88; if (formPart == 3 || formPart == 4) orchSection11 = 1; }\r\nif (sceneNow == 5) { if (formPart == 2) orchSection11 = 0.68; else orchSection11 = 1; }\r\norchBudget11 = floor(orchBudget11*orchSection11+0.5);\r\nif (sceneNow == 0 || sceneNow == 5) {\r\n    if (4 > cueBar || formPart == 3) orchBudget11 = min(1,orchBudget11);\r\n    if (formPart == 2) orchBudget11 = min(2,orchBudget11);\r\n    if (formPart == 4 && bmmSectionBar >= 2) orchBudget11 = 0;\r\n}\r\nlet orchOnHarmony = 0;\r\nif (orchBudget11 > bmm_rank11(0,orchRotation)) orchOnHarmony = 1;\r\nlet orchOnSub = 0;\r\nif (orchBudget11 > bmm_rank11(1,orchRotation)) orchOnSub = 1;\r\nlet orchOnArpTwo = 0;\r\nif (orchBudget11 > bmm_rank11(2,orchRotation)) orchOnArpTwo = 1;\r\nlet orchOnKeys = 0;\r\nif (orchBudget11 > bmm_rank11(3,orchRotation)) orchOnKeys = 1;\r\nlet orchOnHigh = 0;\r\nif (orchBudget11 > bmm_rank11(4,orchRotation)) orchOnHigh = 1;\r\nlet orchOnLow = 0;\r\nif (orchBudget11 > bmm_rank11(5,orchRotation)) orchOnLow = 1;\r\nlet orchOnStabs = 0;\r\nif (orchBudget11 > bmm_rank11(6,orchRotation)) orchOnStabs = 1;\r\nlet orchOnBrass = 0;\r\nif (orchBudget11 > bmm_rank11(7,orchRotation)) orchOnBrass = 1;\r\nlet orchOnMallet = 0;\r\nif (orchBudget11 > bmm_rank11(8,orchRotation)) orchOnMallet = 1;\r\nlet orchOnAux = 0;\r\nif (orchBudget11 > bmm_rank11(9,orchRotation)) orchOnAux = 1;\r\nif (hasLead == 0 && hasArp == 0) orchOnHarmony = 0;\r\nif (hasBass == 0) orchOnSub = 0;\r\nif (hasKit == 0) orchOnAux = 0;\r\nif (sceneNow == 6) {\r\n    orchOnHarmony = 0; orchOnKeys = 0; orchOnStabs = 0; orchOnBrass = 0; orchOnAux = 0;\r\n    if (formPart != 2) { orchOnArpTwo = 0; orchOnMallet = 0; }\r\n}\r\nif (play && sceneNow != 6 && orchTick == 1 && hasLead == 1 && orchBudget11 > 2 && complexity > 0.32 && theme > 0.2 && studioCounter == 0 && studioLead == 0 && (melodyOn == 0 || 0 >= melodyHold) && (tick == floor(meter*0.5) || tick == floor(meter*0.75)) && (formPart == 1 || formPart == 2)) {\r\n    lastCounter = bmm_chordnote7(lastMelody-5-bmm_mod(cueBar,3),chordRoot,third,fifthSize,extSize);\r\n    lastCounter = bmm_oct7(lastCounter,lastCounter,48,79);\r\n    counterHz = bmm_hz(lastCounter); counterEnv = 0.54; counterAttack = 0; studioCounter = 1;\r\n}\r\nlet beatSec11 = 60/max(35,beatTempo);\r\nlet arpPeriod11 = 2+floor(3*dnaC);\r\nif (organization > 0.85) arpPeriod11 = 2;\r\nif (complexity > 0.65 && 0.7 > organization) arpPeriod11 = 3;\r\nif (play) {\r\n    if (orchOnHarmony == 1 && ((studioLead == 1 && hasLead == 1 || studioArp == 1 && melodicArp == 1) && theme > 0.12)) {\r\n        let target11 = orchThemeNote-3;\r\n        if (hasLead == 1) target11 = lastMelody-3;\r\n        orchNoteHarmony = bmm_chordnote7(target11,chordRoot,third,fifthSize,extSize);\r\n        if (orchNoteHarmony >= target11+3) orchNoteHarmony = orchNoteHarmony-12;\r\n        orchHoldHarmony = max(0.22,melodyHold*0.82); orchLevelHarmony = .72; orchFireHarmony = 1;\r\n    }\r\n    if (orchOnSub == 1 && (orchTick == 1 && (tick == 0 || studioChord == 1))) {\r\n        orchNoteSub = bmm_oct7(chordRoot,31,24,43);\r\n        if (sceneNow == 6) orchNoteSub = bmm_oct7(root,31,24,43);\r\n        orchHoldSub = max(0.35,beatSec11*2.8); orchLevelSub = .72; orchFireSub = 1;\r\n    }\r\n    if (orchOnArpTwo == 1 && (orchTick == 1 && rhythm > 0.13 && ((sceneNow == 1 || sceneNow == 4 || sceneNow == 0 || sceneNow == 5) && bmm_mod(evt+orchRotation,arpPeriod11) == 1 || (sceneNow == 3 || sceneNow == 7) && bmm_mod(tick,4) == 2 || (sceneNow == 2 || sceneNow == 6) && tick == 7 && formPart == 2))) {\r\n        orchNoteArpTwo = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(evt/arpPeriod11)+orchRotation),76,65,88);\r\n        orchHoldArpTwo = beatSec11*(0.15+0.18*melody); orchLevelArpTwo = .68; orchFireArpTwo = 1;\r\n    }\r\n    if (orchOnKeys == 1 && (orchTick == 1 && (tick == 0 || tick == floor(meter*0.5) || (complexity > 0.62 && tick == floor(meter*0.75))))) {\r\n        orchNoteKeys = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(tick/4)+cueBar),60,48,72);\r\n        orchHoldKeys = beatSec11*(0.45+0.7*melody); orchLevelKeys = .74; orchFireKeys = 1;\r\n    }\r\n    if (orchOnHigh == 1 && (orchTick == 1 && (studioChord == 1 || tick == 0 || (formPart == 2 && tick == floor(meter*0.5))))) {\r\n        orchNoteHigh = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,1+bmm_mod(cueBar,3)),orchNoteHigh,69,86);\r\n        orchHoldHigh = beatSec11*(1.8+1.2*melody); orchLevelHigh = .66; orchFireHigh = 1;\r\n    }\r\n    if (orchOnLow == 1 && (orchTick == 1 && (studioChord == 1 || tick == floor(meter*0.25)))) {\r\n        orchNoteLow = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,2+bmm_mod(cueBar,2)),orchNoteLow,43,60);\r\n        orchHoldLow = beatSec11*(1.8+melody); orchLevelLow = .67; orchFireLow = 1;\r\n    }\r\n    if (orchOnStabs == 1 && (orchTick == 1 && rhythm > 0.25 && (sceneNow == 0 || sceneNow == 1 || sceneNow == 4 || sceneNow == 5 || sceneNow == 7) && (bmm_mod(tick+orchRotation,8) == 3 || complexity > 0.55 && bmm_mod(tick,8) == 6))) {\r\n        orchNoteStabs = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,1+bmm_mod(evt,3)),64,55,77);\r\n        orchHoldStabs = beatSec11*0.28; orchLevelStabs = .83; orchFireStabs = 1;\r\n    }\r\n    if (orchOnBrass == 1 && (orchTick == 1 && (sceneNow == 0 || sceneNow == 4 || sceneNow == 7 || sceneNow == 5 || sceneNow == 1) && (formPart == 2 || formPart == 3 || formPart == 4) && (tick == 0 && bmm_mod(cueBar,2) == 0 || tick == floor(meter*0.75) && bmm_mod(cueBar,4) == 3))) {\r\n        orchNoteBrass = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,bmm_mod(cueBar+tick,3)),72,60,84);\r\n        orchHoldBrass = beatSec11*(0.7+0.5*melody); orchLevelBrass = .85; orchFireBrass = 1;\r\n    }\r\n    if (orchOnMallet == 1 && (orchTick == 1 && (sceneNow == 2 || sceneNow == 3 || sceneNow == 6 ? (tick == 3 || tick == 10) : bmm_mod(evt+2*orchRotation,5) == 2) && complexity > 0.16)) {\r\n        orchNoteMallet = bmm_oct7(bmm_tone11(chordRoot,third,fifthSize,extSize,floor(evt/5)+cueBar),81,69,91);\r\n        orchHoldMallet = beatSec11*(0.25+0.3*melody); orchLevelMallet = .68; orchFireMallet = 1;\r\n    }\r\n    if (orchOnAux == 1 && (orchTick == 1 && rhythm > 0.2 && (sceneNow == 1 || sceneNow == 4 || sceneNow == 7 || sceneNow == 0 || sceneNow == 5) && (tick == 0 && bmm_mod(cueBar,2) == 0 || formPart == 2 && tick == meter-2))) {\r\n        orchNoteAux = bmm_oct7(chordRoot,48,36,60);\r\n        orchHoldAux = beatSec11*0.55; orchLevelAux = .86; orchFireAux = 1;\r\n    }\r\n}\r\nif (orchHoldHarmony > 0) orchHoldHarmony = max(0,orchHoldHarmony-d);\r\nif (0 >= orchHoldHarmony || orchOnHarmony == 0 || !play) orchLevelHarmony = orchLevelHarmony*max(0,1-d*3.4);\r\nif (orchHoldSub > 0) orchHoldSub = max(0,orchHoldSub-d);\r\nif (0 >= orchHoldSub || orchOnSub == 0 || !play) orchLevelSub = orchLevelSub*max(0,1-d*3.4);\r\nif (orchHoldArpTwo > 0) orchHoldArpTwo = max(0,orchHoldArpTwo-d);\r\nif (0 >= orchHoldArpTwo || orchOnArpTwo == 0 || !play) orchLevelArpTwo = orchLevelArpTwo*max(0,1-d*11);\r\nif (orchHoldKeys > 0) orchHoldKeys = max(0,orchHoldKeys-d);\r\nif (0 >= orchHoldKeys || orchOnKeys == 0 || !play) orchLevelKeys = orchLevelKeys*max(0,1-d*11);\r\nif (orchHoldHigh > 0) orchHoldHigh = max(0,orchHoldHigh-d);\r\nif (0 >= orchHoldHigh || orchOnHigh == 0 || !play) orchLevelHigh = orchLevelHigh*max(0,1-d*3.4);\r\nif (orchHoldLow > 0) orchHoldLow = max(0,orchHoldLow-d);\r\nif (0 >= orchHoldLow || orchOnLow == 0 || !play) orchLevelLow = orchLevelLow*max(0,1-d*3.4);\r\nif (orchHoldStabs > 0) orchHoldStabs = max(0,orchHoldStabs-d);\r\nif (0 >= orchHoldStabs || orchOnStabs == 0 || !play) orchLevelStabs = orchLevelStabs*max(0,1-d*11);\r\nif (orchHoldBrass > 0) orchHoldBrass = max(0,orchHoldBrass-d);\r\nif (0 >= orchHoldBrass || orchOnBrass == 0 || !play) orchLevelBrass = orchLevelBrass*max(0,1-d*11);\r\nif (orchHoldMallet > 0) orchHoldMallet = max(0,orchHoldMallet-d);\r\nif (0 >= orchHoldMallet || orchOnMallet == 0 || !play) orchLevelMallet = orchLevelMallet*max(0,1-d*11);\r\nif (orchHoldAux > 0) orchHoldAux = max(0,orchHoldAux-d);\r\nif (0 >= orchHoldAux || orchOnAux == 0 || !play) orchLevelAux = orchLevelAux*max(0,1-d*11);\r\n// A fixed, flexible synth architecture with seed-generated spectra and envelopes.\r\nlet wobble = sin(lfo.next(0.12+0.4*dnaF)*6.2831853);\r\nlet drift = sin(driftOsc.next(0.031+0.12*dnaD)*6.2831853);\r\nlet n = hiss.next(); let hn = (n-oldNoise)*0.5; oldNoise = n;\r\nnoiseLow = noiseLow+(n-noiseLow)*min(1,2000*d*6.2831853);\r\nlowTexture = lowTexture+(n-lowTexture)*min(1,90*d*6.2831853);\r\nlet digital = bmm_limit(0.5*era+0.5*production,0,1);\r\nlet bright = bmm_limit(0.1+0.55*synthetic+0.3*dnaE-0.25*darkness,0.05,1);\r\nlet bassType = bassModel;\r\nlet leadType = leadModel;\r\nlet padType = chordModel;\r\nlet arpType = arpModel;\r\nif (0.2 > synthetic && leadType == 2) leadType = 11;\r\nif (0.2 > synthetic && arpType == 2) arpType = 8;\r\nif (digital > 0.85 && leadType == 0) leadType = 1;\r\nsmoothLead = smoothLead+(leadHz-smoothLead)*min(1,d*(12+120*(1-melody)));\r\nsmoothBass = smoothBass+(bassHz-smoothBass)*min(1,d*90);\r\nlet ps = 4+18*movement;\r\npad1Smooth = pad1Smooth+(pad1Hz-pad1Smooth)*min(1,d*ps);\r\npad2Smooth = pad2Smooth+(pad2Hz-pad2Smooth)*min(1,d*ps);\r\npad3Smooth = pad3Smooth+(pad3Hz-pad3Smooth)*min(1,d*ps);\r\npad4Smooth = pad4Smooth+(pad4Hz-pad4Smooth)*min(1,d*ps);\r\nlet attack = 3+22*dnaF+35*(1-melody);\r\nif (sceneNow == 1 || sceneNow == 4) attack = attack*2;\r\nif (leadType == 4 || leadType == 8 || leadType == 1 || leadType == 9) attack = 200;\r\nif (leadType == 6 || leadType == 10) attack = 6;\r\nleadAttack = leadAttack+(1-leadAttack)*min(1,d*attack);\r\nbassAttack = bassAttack+(1-bassAttack)*min(1,d*90);\r\narpAttack = arpAttack+(1-arpAttack)*min(1,d*260);\r\nchordAtk = chordAtk+(1-chordAtk)*min(1,d*180);\r\ncounterAttack = counterAttack+(1-counterAttack)*min(1,d*(8+40*dnaE));\r\nlet bp = pBass.next(smoothBass); let bq = bassOscB.next(smoothBass*(1+floor(dnaC*4)));\r\nlet bass = bmm_voice5(bp,bq,bassType,bright,bassEnv,dnaA)*0.88+0.12*sin(subOsc.next(smoothBass*0.5)*6.2831853);\r\nlet ap = pArp.next(arpHz); let aqp = arpModOsc.next(arpHz*(1.41+dnaD*2.73));\r\nlet arp = bmm_voice5(ap,aqp,arpType,bright,arpEnv,dnaC);\r\nlet arpRead = arpRes.next((arpFeedback*0.945+arpExcite*n*0.45)*fade,max(1,sr/max(30,arpHz)));\r\narpFeedback = arpRead;\r\nif (arpType == 12) arp = arpRead*2.4+0.18*sin(ap*6.2831853);\r\narpExcite = arpExcite*max(0,1-d*170);\r\nlet lp = pLead.next(smoothLead*(1+wobble*(0.001+0.003*cheese)));\r\nlet lq = pLead2.next(smoothLead*(1+floor(dnaB*4)+0.003));\r\nlet metalPhase = leadMetalOsc.next(smoothLead*(2.73+dnaE));\r\nif (leadType == 15) lq = metalPhase;\r\nlet lead = bmm_voice5(lp,lq,leadType,bright,leadEnv,dnaE);\r\nlet leadRead = leadRes.next((leadFeedback*0.962+leadExcite*n*0.45)*fade,max(1,sr/max(30,smoothLead)));\r\nleadFeedback = leadRead;\r\nif (leadType == 12) lead = leadRead*2.4+0.18*sin(lp*6.2831853);\r\nleadExcite = leadExcite*max(0,1-d*160);\r\nlet pp1 = p1.next(pad1Smooth*(1+0.002*drift));\r\nlet pp2 = p2.next(pad2Smooth); let pp3 = p3.next(pad3Smooth);\r\nlet pp4 = extraPadL.next(pad4Smooth);\r\nlet qq1 = p4.next(pad1Smooth*1.004); let qq2 = p5.next(pad2Smooth*0.997);\r\nlet qq3 = p6.next(pad3Smooth*1.006); let qq4 = extraPadR.next(pad4Smooth*0.998);\r\nlet padL = (bmm_voice5(pp1,bmm_frac(pp1*2),padType,bright*0.45,chordHit,dnaD)+bmm_voice5(pp2,bmm_frac(pp2*3),padType,bright*0.45,chordHit,dnaD)+density*bmm_voice5(pp3,bmm_frac(pp3*2),padType,bright*0.4,chordHit,dnaE)+density*bmm_voice5(pp4,bmm_frac(pp4*2),padType,bright*0.3,chordHit,dnaE))/4;\r\nlet padR = (bmm_voice5(qq1,bmm_frac(qq1*2),padType,bright*0.45,chordHit,dnaD)+bmm_voice5(qq2,bmm_frac(qq2*3),padType,bright*0.45,chordHit,dnaD)+density*bmm_voice5(qq3,bmm_frac(qq3*2),padType,bright*0.4,chordHit,dnaE)+density*bmm_voice5(qq4,bmm_frac(qq4*2),padType,bright*0.3,chordHit,dnaE))/4;\r\nlet cp = counterOsc.next(counterHz); let cq = bellOsc.next(counterHz*(1.4+3*dnaE));\r\nlet counter = bmm_voice5(cp,cq,bmm_mod(leadType+3,12),bright,counterEnv,dnaE)*counterEnv*counterAttack;\r\nlet tx = textureOsc.next(textureHz); let ty = textureOscB.next(textureHz*(1.414+experimental*dnaF));\r\nlet texture = (sin(tx*6.2831853+(1+5*tension)*sin(ty*6.2831853))*0.7+lowTexture*0.3)*textureEnv;\r\n// DC blocking keeps pulse-based instruments and nonlinear stages centered.\r\nbassDC = bassDC+(bass-bassDC)*min(1,d*35); bass = bass-bassDC;\r\nleadDC = leadDC+(lead-leadDC)*min(1,d*35); lead = lead-leadDC;\r\narpDC = arpDC+(arp-arpDC)*min(1,d*35); arp = arp-arpDC;\r\nchordDCL = chordDCL+(padL-chordDCL)*min(1,d*35); padL = padL-chordDCL;\r\nchordDCR = chordDCR+(padR-chordDCR)*min(1,d*35); padR = padR-chordDCR;\r\nlet cut = 90+5600*pow(1-darkness,2)+1100*bright;\r\nif (styleCode == 6) cut = cut*1.6;\r\nif (styleCode == 5) cut = cut*0.55;\r\nbassFilter = bassFilter+(bass-bassFilter)*min(1,d*6.2831853*(cut*0.5+600*bassEnv));\r\nleadFilter = leadFilter+(lead-leadFilter)*min(1,d*6.2831853*cut);\r\narpFilter = arpFilter+(arp-arpFilter)*min(1,d*6.2831853*cut);\r\npadLowL = padLowL+(padL-padLowL)*min(1,d*6.2831853*cut*0.4);\r\npadLowR = padLowR+(padR-padLowR)*min(1,d*6.2831853*cut*0.4);\r\n// Four drum-machine-inspired kits. Explicit reset phase, sub body,\r\n// independent transient, noise layers, metallic closed/open hats and clap.\r\ndrumLow = drumLow+(n-drumLow)*min(1,d*6.2831853*550);\r\ndrumHigh = drumHigh+(n-drumHigh)*min(1,d*6.2831853*7200);\r\ndrumNoise = drumNoise+(n-drumNoise)*min(1,d*6.2831853*2700);\r\nlet baseKick = 46; let sweepKick = 78; let kd = 5.3; let snap = 0.19;\r\nif (kit == 1) { baseKick = 54; sweepKick = 130; kd = 9; snap = 0.31; }\r\nif (kit == 2) { baseKick = 59; sweepKick = 92; kd = 12; snap = 0.37; }\r\nif (kit == 3) { baseKick = 43; sweepKick = 60; kd = 4.2; snap = 0.12; }\r\nkickPhase = bmm_frac(kickPhase+d*(baseKick+sweepKick*kickClick*kickClick));\r\nlet kickRaw = sin(kickPhase*6.2831853)*kickBody;\r\nif (kit == 1 || kit == 2) kickRaw = kickRaw/(0.65+abs(kickRaw))*1.15;\r\nlet kick = kickRaw+snap*kickClick*(n*0.45+sin(kickPhase*12.5663706)*0.55);\r\nsnarePhase = bmm_frac(snarePhase+d*(168+42*snareBody));\r\nlet snBody = sin(snarePhase*6.2831853)+0.36*sin(snarePhase*10.89);\r\nlet snBand = (drumNoise-drumLow)*2.5;\r\nlet snare = 0.42*snBody*snareBody+0.9*snBand*snareBuzz;\r\nif (kit == 0) snare = snare*0.8+0.2*(n-drumLow)*snareBuzz;\r\nif (kit == 2) snare = snare+0.33*snBand*clapEnv*(0.6+0.4*sin(clapEnv*47));\r\nif (kit == 3) snare = 0.65*snBody*snareBody+0.55*snBand*snareBuzz;\r\nlet metal = sin(hatP1.next(317)*6.2831853)*sin(hatP2.next(593)*6.2831853)+sin(hatP3.next(823)*6.2831853)*sin(hatP4.next(1049)*6.2831853)+sin(hatP5.next(1439)*6.2831853)*0.5;\r\nlet hh = (n-drumNoise)*0.75+metal*0.28;\r\nif (kit == 2) hh = (n-drumLow)*0.85+metal*0.12;\r\nlet hat = hh*(hatEnv+0.65*hatOpen);\r\ntomPhase = bmm_frac(tomPhase+d*(65+110*tomEnv*tomEnv));\r\nlet tom = sin(tomPhase*6.2831853)*tomEnv+0.2*sin(tomPhase*12.5663706)*tomEnv*tomEnv;\r\nlet impact = (sin(hitOsc.next(36+60*hitEnv)*6.2831853)+0.4*sin(hitOsc2.next(93+60*hitEnv)*6.2831853))*hitEnv*hitEnv;\r\nlet brass = bmm_wave(brassOsc.next(pad1Smooth*0.5),0.85);\r\nmelodyHold = max(0,melodyHold-d);\r\nif (0 >= melodyHold) { melodyOn = 0; melodicArp = 0; }\r\nmelodyGate = melodyGate+(melodyOn-melodyGate)*min(1,d*35);\r\nlet expressive = (0.96-0.30*dynamics)+0.85*arc*dynamics;\r\nlet gpad = bmm_limit((0.2+0.8*density)*pm,0,1)*hasBed;\r\nif (sceneNow == 1) gpad = gpad*0.65;\r\nif (sceneNow == 2) gpad = gpad*0.8;\r\nif (sceneNow == 6) gpad = gpad*(0.72+0.28*sin(cueTime*0.23));\r\nbreath = breath+(gpad-breath)*min(1,d*0.8);\r\nswell = swell+(arc-swell)*min(1,d*0.7);\r\nlet bs = bassFilter*bassAttack*bassEnv*bm*0.39*mixbass*hasBass;\r\nlet ls = leadFilter*leadAttack*leadEnv*lm*(0.24+0.30*melodyGate)*mixlead*theme*hasLead;\r\nif (sceneNow != 2 && sceneNow != 6) ls = ls*(0.12+0.88*melodyGate);\r\nlet asig = arpFilter*arpAttack*arpEnv*am*0.22*mixarp*hasArp;\r\nif (sceneNow == 1) asig = asig*1.6;\r\nif (styleCode == 0 && sceneNow != 1) asig = asig*1.5;\r\nif (styleCode == 6) { bs = bs*1.18; asig = asig*1.1; }\r\nif (hasLead == 0 && sceneNow != 1) asig = asig*1.35;\r\nif (hasLead == 0 && melodicArp == 1) asig = asig*(1+0.6*theme);\r\nif (hasLead == 1 && melodyGate > 0.1) asig = asig*(1-0.38*melodyGate*theme);\r\nlet cs = counter*mixlead*theme*0.16*hasLead*(1-0.8*melodyGate);\r\nlet drums = dm*mixdrums*hasKit*(kick*0.54+snare*0.38+hat*0.19+tom*0.32);\r\nif (sceneNow == 1 || sceneNow == 4) drums = drums*1.2;\r\ndrums = drums*(0.72+0.56*danger);\r\nlet gsn = gateDelay.next(snare*dm*mixdrums*hasKit,sr*0.065)*drumGate*(0.1+digital*0.2);\r\nlet pads = breath*mixpad*hasBed*(0.32+0.12*scale);\r\nif (styleCode == 0 || styleCode == 6) pads = pads*0.45;\r\nif (styleCode == 1 || styleCode == 2 || styleCode == 4 || styleCode == 6 || styleCode == 7) pads = hasBed*mixpad*chordHit*chordAtk*(0.34+0.12*scale);\r\nif (padType == 1 || padType == 4 || padType == 5 || padType == 8 || padType == 9) pads = hasBed*mixpad*chordHit*chordAtk*(0.45+0.15*scale);\r\nif (styleCode == 1 || styleCode == 2 || styleCode == 6) {\r\n    chordGate = 1;\r\n    if (bmm_mod(tick,4) == 0 || bmm_mod(tick,4) == 1) chordGate = 0;\r\n    if (sceneNow == 2 || sceneNow == 3 || sceneNow == 6) chordGate = 1;\r\n    chordGateSmooth = chordGateSmooth+(chordGate-chordGateSmooth)*min(1,d*100);\r\n    pads = pads*chordGateSmooth;\r\n}\r\nif (sceneNow == 1 && padType != 1 && padType != 4 && padType != 8 && padType != 9 && padType != 5) pads = pads*0.5;\r\nif (sceneNow == 6 && hasBed == 0 && hasLead == 0 && hasBass == 1) bs = bs*1.3;\r\nif (tension > 0.7) pads = pads*(0.72+0.28*sin(cueTime*(2+6*tension)));\r\nif (sceneNow != 2 && sceneNow != 6) pads = pads*(1-0.25*melodyGate*theme);\r\nif (sceneNow == 3) pads = breath*mixpad*hasBed*(0.31+0.09*scale)*(1-0.32*melodyGate*theme);\r\nif (sceneNow == 2) pads = breath*mixpad*hasBed*(0.24+0.11*scale)*(0.65+0.35*development)*(1-0.22*melodyGate);\r\nif (sceneNow == 2 && formPart == 2) pads = pads*(1.12+0.15*tension);\r\nif (sceneNow == 2 && formPart == 4) pads = pads*(1-0.55*bmm_limit(bmmSectionBar/3,0,1));\r\nif (sceneNow == 6) {\r\n    pads = breath*mixpad*hasBed*(0.25+0.10*scale);\r\n    if (formPart == 2) pads = pads*(1+0.35*tension);\r\n    if (formPart == 4) pads = pads*0.65;\r\n}\r\nif (sceneNow == 5) pads = breath*mixpad*hasBed*(0.27+0.11*scale)*(1-0.28*melodyGate*theme);\r\nif (sceneNow == 4 && formPart == 4) pads = breath*mixpad*hasBed*(0.36+0.13*scale);\r\nlet ts = texture*mixfx*(0.16+0.2*danger);\r\nif (sceneNow == 2) ts = ts*0.65;\r\nlet fx = impact*mixfx*0.22;\r\n// Independent low pedal is audible even on a film without a pad bank.\r\n// Soft waves and slow beating provide continuity, with a controlled\r\n// tritone overtone at the high-tension point.\r\nlet susTarget12 = 0;\r\nif (sceneNow == 6 && play) {\r\n    susTarget12 = 0.58+0.30*tension;\r\n    if (suspenseKind12 == 0) susTarget12 = susTarget12*1.22;\r\n    if (formPart == 2) susTarget12 = susTarget12*1.1;\r\n    if (formPart == 4) susTarget12 = susTarget12*0.65;\r\n}\r\nsuspenseDrone12 = suspenseDrone12+(susTarget12-suspenseDrone12)*min(1,d*0.75);\r\nlet susHz12 = bmm_hz(root-12);\r\nlet susP12 = suspensePhase12.next(susHz12);\r\nlet susO12 = suspenseOver12.next(susHz12*1.503);\r\nlet susB12 = suspenseBeat12.next(susHz12*1.004);\r\nlet susD12 = (0.62*sin(susP12*6.2831853)+0.24*sin(susB12*6.2831853)+0.14*tension*sin(susO12*6.2831853));\r\nlet susShadeA12 = sin(suspenseShadeA12.next(bmm_hz(chordRoot+24+third))*6.2831853);\r\nlet susShadeB12 = sin(suspenseShadeB12.next(bmm_hz(chordRoot+24+fifthSize))*6.2831853);\r\nif (sceneNow == 6) {\r\n    ts = ts*0.48;\r\n    fx = impact*mixfx*(0.40+0.12*danger);\r\n    let susShadeLevel12 = 0.025+0.04*tension;\r\n    if (hasBed == 1) susShadeLevel12 = susShadeLevel12*0.25;\r\n    if (formPart == 0 || formPart == 4) susShadeLevel12 = susShadeLevel12*0.35;\r\n    fx = fx+(susShadeA12+susShadeB12)*susShadeLevel12*suspenseDrone12*mixfx;\r\n    fx = fx+(susShadeA12+susShadeB12)*hitEnv*hitEnv*mixfx*0.065;\r\n    fx = fx+susD12*suspenseDrone12*mixfx*0.23;\r\n}\r\nif ((sceneNow == 7 || sceneNow == 4) && hasLead == 1) fx = fx+brass*swell*leadEnv*mixfx*0.14*scale;\r\nlet chL = chorusL.next(padLowL*pads,sr*(0.016+wobble*0.003));\r\nlet chR = chorusR.next(padLowR*pads,sr*(0.021-wobble*0.003));\r\nlet bridgeRhythm10 = 1; let bridgeTheme10 = 1; let bridgeBed10 = 1;\r\nif (bridgeStage == 1) {\r\n    bridgeRhythm10 = 1-bridgeEase10*(0.76-0.38*bridgeAction10);\r\n    bridgeTheme10 = 1-0.48*bridgeEase10;\r\n    bridgeBed10 = 1+0.12*bridgeEase10;\r\n}\r\nif (bridgeStage == 2) {\r\n    bridgeRhythm10 = 0.3+0.7*bridgeEase10;\r\n    bridgeTheme10 = 0.48+0.52*bridgeEase10;\r\n    bridgeBed10 = 0.72+0.28*bridgeEase10;\r\n}\r\nbs = bs*bridgeRhythm10; asig = asig*bridgeRhythm10;\r\nls = ls*bridgeTheme10; cs = cs*bridgeTheme10;\r\ndrums = drums*bridgeRhythm10; gsn = gsn*bridgeRhythm10;\r\npads = pads*bridgeBed10;\r\nlet orchAudioHarmony = sin(orchOscHarmony.next(bmm_hz(orchNoteHarmony))*6.2831853)*orchLevelHarmony*0.065*bridgeTheme10*mixlead;\r\nlet orchAudioSub = sin(orchOscSub.next(bmm_hz(orchNoteSub))*6.2831853)*orchLevelSub*0.085*bridgeRhythm10*mixbass;\r\nlet orchAudioArpTwo = sin(orchOscArpTwo.next(bmm_hz(orchNoteArpTwo))*6.2831853)*orchLevelArpTwo*0.05*bridgeRhythm10*mixarp;\r\nlet orchAudioKeys = sin(orchOscKeys.next(bmm_hz(orchNoteKeys))*6.2831853)*orchLevelKeys*0.06*bridgeBed10*mixpad;\r\nlet orchAudioHigh = sin(orchOscHigh.next(bmm_hz(orchNoteHigh))*6.2831853)*orchLevelHigh*0.055*bridgeBed10*mixpad;\r\nlet orchAudioLow = sin(orchOscLow.next(bmm_hz(orchNoteLow))*6.2831853)*orchLevelLow*0.055*bridgeBed10*mixpad;\r\nlet orchAudioStabs = sin(orchOscStabs.next(bmm_hz(orchNoteStabs))*6.2831853)*orchLevelStabs*0.052*bridgeRhythm10*mixarp;\r\nlet orchAudioBrass = sin(orchOscBrass.next(bmm_hz(orchNoteBrass))*6.2831853)*orchLevelBrass*0.075*bridgeTheme10*mixlead;\r\nlet orchAudioMallet = sin(orchOscMallet.next(bmm_hz(orchNoteMallet))*6.2831853)*orchLevelMallet*0.045*bridgeRhythm10*mixarp;\r\nlet orchAudioAux = sin(orchOscAux.next(bmm_hz(orchNoteAux))*6.2831853)*orchLevelAux*0.055*bridgeRhythm10*mixdrums;\r\nlet orchPreviewL = orchAudioHarmony*0.85+orchAudioSub*0.48+orchAudioArpTwo*0.85+orchAudioKeys*0.48+orchAudioHigh*0.85+orchAudioLow*0.48+orchAudioStabs*0.85+orchAudioBrass*0.48+orchAudioMallet*0.85+orchAudioAux*0.48;\r\nlet orchPreviewR = orchAudioHarmony*0.48+orchAudioSub*0.85+orchAudioArpTwo*0.48+orchAudioKeys*0.85+orchAudioHigh*0.48+orchAudioLow*0.85+orchAudioStabs*0.48+orchAudioBrass*0.85+orchAudioMallet*0.48+orchAudioAux*0.85;\r\nlet dryL = (orchPreviewL+bs+ls+asig*0.7+cs*0.5+drums+gsn+padLowL*pads+chR*0.35+ts+fx)*expressive;\r\nlet dryR = (orchPreviewR+bs+ls*0.95+asig+cs+drums+gsn+padLowR*pads+chL*0.35+ts*0.8+fx)*expressive;\r\nechoL = delayL.next((ls+asig*0.6+cs+echoR*0.29)*fade,sr*(0.29+wobble*0.002));\r\nechoR = delayR.next((ls*0.8+cs+echoL*0.31)*fade,sr*(0.43-wobble*0.003));\r\nrvA = hallA.next((dryL*0.34+rvB*0.52+rvD*0.13)*fade,sr*0.071);\r\nrvB = hallB.next((dryR*0.34+rvA*0.48-rvC*0.14)*fade,sr*0.113);\r\nrvC = hallC.next((dryL*0.25+rvD*0.52-rvA*0.12)*fade,sr*0.163);\r\nrvD = hallD.next((dryR*0.25+rvC*0.48+rvB*0.13)*fade,sr*0.197);\r\nreverbToneL = reverbToneL+((rvA+rvC)-reverbToneL)*min(1,d*(1000+5000*digital));\r\nreverbToneR = reverbToneR+((rvB+rvD)-reverbToneR)*min(1,d*(1000+5000*digital));\r\nlet left = dryL+space*(echoL*0.6+reverbToneL*0.65);\r\nlet right = dryR+space*(echoR*0.6+reverbToneR*0.65);\r\nlet ldRate = 0.5+3*(1-melody)+5*danger;\r\nif (sceneNow == 3) ldRate = 0.6+1.5*dnaF;\r\nif (sceneNow == 6) ldRate = 1.6;\r\nif (melodyOn == 1 && hasLead == 1) ldRate = min(ldRate,1.25);\r\nlet leadRate7 = bmm_decay5(leadType,ldRate);\r\nif (melodyOn == 1 && hasLead == 1) leadRate7 = min(leadRate7,3.2);\r\nif ((sceneNow == 2 || sceneNow == 3) && melodyOn == 1) leadRate7 = min(leadRate7,0.65);\r\nif ((sceneNow == 5 || sceneNow == 4 && formPart == 4) && melodyOn == 1) leadRate7 = min(leadRate7,0.9);\r\nif (sceneNow == 0 || sceneNow == 5) {\r\n    if (melodyOn == 1) leadRate7 = min(leadRate7,0.72);\r\n    else leadRate7 = max(leadRate7,14);\r\n}\r\nleadEnv = leadEnv*max(0,1-d*leadRate7);\r\nlet bassRate9 = bmm_decay5(bassType,1.5+6*rhythm);\r\nif (sceneNow == 2 || sceneNow == 3) bassRate9 = min(bassRate9,0.9);\r\nif (sceneNow == 6 && hasArp == 1) bassRate9 = min(bassRate9,0.65);\r\nif (sceneNow == 6 && hasArp == 0) bassRate9 = max(bassRate9,6);\r\nbassEnv = bassEnv*max(0,1-d*bassRate9);\r\nlet arpRate7 = bmm_decay5(arpType,3+13*rhythm);\r\nif (melodicArp == 1) arpRate7 = min(arpRate7,3.2);\r\nif ((sceneNow == 2 || sceneNow == 3) && melodicArp == 1) arpRate7 = min(arpRate7,0.65);\r\nif ((sceneNow == 5 || sceneNow == 4 && formPart == 4) && melodicArp == 1) arpRate7 = min(arpRate7,0.9);\r\narpEnv = arpEnv*max(0,1-d*arpRate7);\r\nchordHit = chordHit*max(0,1-d*bmm_decay5(padType,2.7));\r\nkickBody = kickBody*max(0,1-d*kd); kickClick = kickClick*max(0,1-d*85);\r\nsnareBody = snareBody*max(0,1-d*24); snareBuzz = snareBuzz*max(0,1-d*(9+kit*2));\r\nclapEnv = clapEnv*max(0,1-d*12); hatOpen = hatOpen*max(0,1-d*6);\r\ncounterEnv = counterEnv*max(0,1-d*(0.6+3*dnaE));\r\ntextureEnv = textureEnv*max(0,1-d*(0.25+1.3*dnaD));\r\nkickEnv = kickEnv*max(0,1-d*11);\r\nsnareEnv = snareEnv*max(0,1-d*(8-3*digital));\r\nhatEnv = hatEnv*max(0,1-d*45);\r\ntomEnv = tomEnv*max(0,1-d*6);\r\nhitEnv = hitEnv*max(0,1-d*2.5);\r\ndrumGate = drumGate*max(0,1-d*4);\r\nlet target = 0; if (play) target = 1;\r\nfade = fade+(target-fade)*min(1,d*18);\r\nout1 = (left/(1+abs(left)))*fade*vol;\r\nout2 = (right/(1+abs(right)))*fade*vol;\r\n\r\n// Channels 1-2 remain ordinary stereo in Max. Channels 3-24 carry the\r\n// identical score's note targets, continuous envelopes, and onset flags.\r\n// The browser studio worklet consumes them as discrete channels, never audio.\r\nout3 = bassHz/2048;\r\nout4 = bassAttack*bassEnv*bm*mixbass*hasBass*expressive;\r\nout5 = arpHz/2048;\r\nout6 = arpAttack*arpEnv*am*mixarp*hasArp*expressive;\r\nout7 = leadHz/2048;\r\nout8 = leadAttack*leadEnv*lm*mixlead*theme*hasLead*(0.12+0.88*melodyGate)*expressive;\r\nif (sceneNow == 6) out8 = leadAttack*leadEnv*lm*mixlead*theme*hasLead*expressive*(0.22+0.78*melodyGate);\r\nif (sceneNow == 2 || sceneNow == 3) {\r\n    out6 = out6*(1+0.7*melodicArp*theme);\r\n    if (hasLead == 0) out6 = out6*(0.12+0.88*melodyGate);\r\n}\r\nout9 = counterHz/2048;\r\nout10 = counterEnv*counterAttack*theme*hasLead*(1-0.8*melodyGate)*expressive;\r\nout11 = pad1Hz/2048;\r\nout12 = pad2Hz/2048;\r\nout13 = pad3Hz/2048;\r\nout14 = pad4Hz/2048;\r\nout15 = pads*expressive;\r\nout16 = studioKick*hasKit;\r\nout17 = studioSnare*hasKit;\r\nout18 = studioHat*hatEnv*hasKit;\r\nout19 = studioOpen*hatOpen*hasKit;\r\nout20 = studioTom*hasKit;\r\nout21 = dm*mixdrums*hasKit*(0.72+0.56*danger)*expressive;\r\nout22 = (ts+fx)*expressive;\r\nout23 = fade*vol;\r\nout24 = (studioBass+2*studioArp+4*studioLead+8*studioCounter+16*studioChord+32*studioReset)/64;\r\n\r\n// Cinematic continuity metadata. The first 24 channels retain their layout.\r\nout4 = out4*bridgeRhythm10;\r\nout6 = out6*bridgeRhythm10;\r\nout8 = out8*bridgeTheme10;\r\nout10 = out10*bridgeTheme10;\r\nout21 = out21*bridgeRhythm10;\r\nout25 = (sceneNow+1)/8;\r\nout26 = 0;\r\nif (bridgeStage == 1) out26 = 0.01+0.48*bridgeProgress10;\r\nif (bridgeStage == 2) out26 = 0.5+0.49*bridgeProgress10;\r\n\r\n// Expanded orchestra, channels 27\u201332. Two 12-bit tokens per float32.\r\nlet orchTokenHarmony = bmm_pack11(orchNoteHarmony,orchLevelHarmony*bridgeTheme10*expressive,orchFireHarmony);\r\nlet orchTokenSub = bmm_pack11(orchNoteSub,orchLevelSub*bridgeRhythm10*expressive,orchFireSub);\r\nlet orchTokenArpTwo = bmm_pack11(orchNoteArpTwo,orchLevelArpTwo*bridgeRhythm10*expressive,orchFireArpTwo);\r\nlet orchTokenKeys = bmm_pack11(orchNoteKeys,orchLevelKeys*bridgeBed10*expressive,orchFireKeys);\r\nlet orchTokenHigh = bmm_pack11(orchNoteHigh,orchLevelHigh*bridgeBed10*expressive,orchFireHigh);\r\nlet orchTokenLow = bmm_pack11(orchNoteLow,orchLevelLow*bridgeBed10*expressive,orchFireLow);\r\nlet orchTokenStabs = bmm_pack11(orchNoteStabs,orchLevelStabs*bridgeRhythm10*expressive,orchFireStabs);\r\nlet orchTokenBrass = bmm_pack11(orchNoteBrass,orchLevelBrass*bridgeTheme10*expressive,orchFireBrass);\r\nlet orchTokenMallet = bmm_pack11(orchNoteMallet,orchLevelMallet*bridgeRhythm10*expressive,orchFireMallet);\r\nlet orchTokenAux = bmm_pack11(orchNoteAux,orchLevelAux*bridgeRhythm10*expressive,orchFireAux);\r\nout27 = (orchTokenHarmony+4096*orchTokenSub)/16777216;\r\nout28 = (orchTokenArpTwo+4096*orchTokenKeys)/16777216;\r\nout29 = (orchTokenHigh+4096*orchTokenLow)/16777216;\r\nout30 = (orchTokenStabs+4096*orchTokenBrass)/16777216;\r\nout31 = (orchTokenMallet+4096*orchTokenAux)/16777216;\r\nout32 = (1*orchOnHarmony+2*orchOnSub+4*orchOnArpTwo+8*orchOnKeys+16*orchOnHigh+32*orchOnLow+64*orchOnStabs+128*orchOnBrass+256*orchOnMallet+512*orchOnAux)/1024;\r\n",
                    "hot": 0
                  },
                  "rnbo_classname": "codebox~",
                  "rnbo_serial": 11,
                  "rnbo_uniqueid": "score_engine",
                  "outlettype": [
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
                    "signal",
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
                    900,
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
                    900,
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
              },
              {
                "box": {
                  "id": "obj-40",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param tonality 0.75 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 40,
                  "rnbo_uniqueid": "tonality",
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
                  "id": "obj-41",
                  "maxclass": "newobj",
                  "patching_rect": [
                    260,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param movement 0.5 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 41,
                  "rnbo_uniqueid": "movement",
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
                  "id": "obj-42",
                  "maxclass": "newobj",
                  "patching_rect": [
                    495,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param organization 0.65 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 42,
                  "rnbo_uniqueid": "organization",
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
                  "id": "obj-43",
                  "maxclass": "newobj",
                  "patching_rect": [
                    730,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param melody 0.7 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 43,
                  "rnbo_uniqueid": "melody",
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
                  "id": "obj-44",
                  "maxclass": "newobj",
                  "patching_rect": [
                    965,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param repetition 0.4 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 44,
                  "rnbo_uniqueid": "repetition",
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
                  "id": "obj-45",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1200,
                    265,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param orchestration 0.7 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 45,
                  "rnbo_uniqueid": "orchestration",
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
                  "id": "obj-46",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    300,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param synthetic 0.65 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 46,
                  "rnbo_uniqueid": "synthetic",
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
                  "id": "obj-47",
                  "maxclass": "newobj",
                  "patching_rect": [
                    260,
                    300,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param experimental 0.3 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 47,
                  "rnbo_uniqueid": "experimental",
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
                  "id": "obj-48",
                  "maxclass": "newobj",
                  "patching_rect": [
                    495,
                    300,
                    225,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param production 0.5 @min 0 @max 1",
                  "rnbo_classname": "param",
                  "rnbo_serial": 48,
                  "rnbo_uniqueid": "production",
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
                  "id": "obj-203",
                  "maxclass": "newobj",
                  "patching_rect": [
                    285,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 3",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 203,
                  "rnbo_uniqueid": "out3",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-204",
                  "maxclass": "newobj",
                  "patching_rect": [
                    415,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 4",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 204,
                  "rnbo_uniqueid": "out4",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-205",
                  "maxclass": "newobj",
                  "patching_rect": [
                    545,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 5",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 205,
                  "rnbo_uniqueid": "out5",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-206",
                  "maxclass": "newobj",
                  "patching_rect": [
                    675,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 6",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 206,
                  "rnbo_uniqueid": "out6",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-207",
                  "maxclass": "newobj",
                  "patching_rect": [
                    805,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 7",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 207,
                  "rnbo_uniqueid": "out7",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-208",
                  "maxclass": "newobj",
                  "patching_rect": [
                    935,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 8",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 208,
                  "rnbo_uniqueid": "out8",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-209",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1065,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 9",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 209,
                  "rnbo_uniqueid": "out9",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-210",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1195,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 10",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 210,
                  "rnbo_uniqueid": "out10",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-211",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1325,
                    900,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 11",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 211,
                  "rnbo_uniqueid": "out11",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-212",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 12",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 212,
                  "rnbo_uniqueid": "out12",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-213",
                  "maxclass": "newobj",
                  "patching_rect": [
                    155,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 13",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 213,
                  "rnbo_uniqueid": "out13",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-214",
                  "maxclass": "newobj",
                  "patching_rect": [
                    285,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 14",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 214,
                  "rnbo_uniqueid": "out14",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-215",
                  "maxclass": "newobj",
                  "patching_rect": [
                    415,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 15",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 215,
                  "rnbo_uniqueid": "out15",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-216",
                  "maxclass": "newobj",
                  "patching_rect": [
                    545,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 16",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 216,
                  "rnbo_uniqueid": "out16",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-217",
                  "maxclass": "newobj",
                  "patching_rect": [
                    675,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 17",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 217,
                  "rnbo_uniqueid": "out17",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-218",
                  "maxclass": "newobj",
                  "patching_rect": [
                    805,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 18",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 218,
                  "rnbo_uniqueid": "out18",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-219",
                  "maxclass": "newobj",
                  "patching_rect": [
                    935,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 19",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 219,
                  "rnbo_uniqueid": "out19",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-220",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1065,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 20",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 220,
                  "rnbo_uniqueid": "out20",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-221",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1195,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 21",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 221,
                  "rnbo_uniqueid": "out21",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-222",
                  "maxclass": "newobj",
                  "patching_rect": [
                    1325,
                    935,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 22",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 222,
                  "rnbo_uniqueid": "out22",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-223",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    970,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 23",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 223,
                  "rnbo_uniqueid": "out23",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-224",
                  "maxclass": "newobj",
                  "patching_rect": [
                    155,
                    970,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 24",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 224,
                  "rnbo_uniqueid": "out24",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-249",
                  "maxclass": "newobj",
                  "patching_rect": [
                    730,
                    300,
                    235,
                    23
                  ],
                  "numinlets": 2,
                  "numoutlets": 2,
                  "text": "param transition 12 @min 0 @max 30",
                  "rnbo_classname": "param",
                  "rnbo_serial": 249,
                  "rnbo_uniqueid": "transition",
                  "rnbo_extra_attributes": {
                    "minimum": 0,
                    "maximum": 30,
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
                  "id": "obj-225",
                  "maxclass": "newobj",
                  "patching_rect": [
                    285,
                    970,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 25",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 225,
                  "rnbo_uniqueid": "out25",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-226",
                  "maxclass": "newobj",
                  "patching_rect": [
                    415,
                    970,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 26",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 226,
                  "rnbo_uniqueid": "out26",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-227",
                  "maxclass": "newobj",
                  "patching_rect": [
                    25,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 27",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 227,
                  "rnbo_uniqueid": "out27",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-228",
                  "maxclass": "newobj",
                  "patching_rect": [
                    155,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 28",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 228,
                  "rnbo_uniqueid": "out28",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-229",
                  "maxclass": "newobj",
                  "patching_rect": [
                    285,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 29",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 229,
                  "rnbo_uniqueid": "out29",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-230",
                  "maxclass": "newobj",
                  "patching_rect": [
                    415,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 30",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 230,
                  "rnbo_uniqueid": "out30",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-231",
                  "maxclass": "newobj",
                  "patching_rect": [
                    545,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 31",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 231,
                  "rnbo_uniqueid": "out31",
                  "outlettype": []
                }
              },
              {
                "box": {
                  "id": "obj-232",
                  "maxclass": "newobj",
                  "patching_rect": [
                    675,
                    1005,
                    110,
                    23
                  ],
                  "numinlets": 1,
                  "numoutlets": 0,
                  "text": "out~ 32",
                  "rnbo_classname": "out~",
                  "rnbo_serial": 232,
                  "rnbo_uniqueid": "out32",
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
              },
              {
                "patchline": {
                  "source": [
                    "obj-40",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    23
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
                    "obj-11",
                    24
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
                    "obj-11",
                    25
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
                    "obj-11",
                    26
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
                    "obj-11",
                    27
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
                    "obj-11",
                    28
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
                    "obj-11",
                    29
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
                    "obj-11",
                    30
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-48",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    31
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    2
                  ],
                  "destination": [
                    "obj-203",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    3
                  ],
                  "destination": [
                    "obj-204",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    4
                  ],
                  "destination": [
                    "obj-205",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    5
                  ],
                  "destination": [
                    "obj-206",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    6
                  ],
                  "destination": [
                    "obj-207",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    7
                  ],
                  "destination": [
                    "obj-208",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    8
                  ],
                  "destination": [
                    "obj-209",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    9
                  ],
                  "destination": [
                    "obj-210",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    10
                  ],
                  "destination": [
                    "obj-211",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    11
                  ],
                  "destination": [
                    "obj-212",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    12
                  ],
                  "destination": [
                    "obj-213",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    13
                  ],
                  "destination": [
                    "obj-214",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    14
                  ],
                  "destination": [
                    "obj-215",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    15
                  ],
                  "destination": [
                    "obj-216",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    16
                  ],
                  "destination": [
                    "obj-217",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    17
                  ],
                  "destination": [
                    "obj-218",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    18
                  ],
                  "destination": [
                    "obj-219",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    19
                  ],
                  "destination": [
                    "obj-220",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    20
                  ],
                  "destination": [
                    "obj-221",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    21
                  ],
                  "destination": [
                    "obj-222",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    22
                  ],
                  "destination": [
                    "obj-223",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    23
                  ],
                  "destination": [
                    "obj-224",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-249",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    32
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    24
                  ],
                  "destination": [
                    "obj-225",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    25
                  ],
                  "destination": [
                    "obj-226",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    26
                  ],
                  "destination": [
                    "obj-227",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    27
                  ],
                  "destination": [
                    "obj-228",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    28
                  ],
                  "destination": [
                    "obj-229",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    29
                  ],
                  "destination": [
                    "obj-230",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    30
                  ],
                  "destination": [
                    "obj-231",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    31
                  ],
                  "destination": [
                    "obj-232",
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
              },
              {
                "type": "signal",
                "index": 3,
                "tag": "out3",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 4,
                "tag": "out4",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 5,
                "tag": "out5",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 6,
                "tag": "out6",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 7,
                "tag": "out7",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 8,
                "tag": "out8",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 9,
                "tag": "out9",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 10,
                "tag": "out10",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 11,
                "tag": "out11",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 12,
                "tag": "out12",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 13,
                "tag": "out13",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 14,
                "tag": "out14",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 15,
                "tag": "out15",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 16,
                "tag": "out16",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 17,
                "tag": "out17",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 18,
                "tag": "out18",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 19,
                "tag": "out19",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 20,
                "tag": "out20",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 21,
                "tag": "out21",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 22,
                "tag": "out22",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 23,
                "tag": "out23",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 24,
                "tag": "out24",
                "comment": "Studio control"
              },
              {
                "type": "signal",
                "index": 25,
                "tag": "out25",
                "comment": "Active scene"
              },
              {
                "type": "signal",
                "index": 26,
                "tag": "out26",
                "comment": "Transition phase"
              },
              {
                "type": "signal",
                "index": 27,
                "tag": "out27",
                "comment": "Packed orchestra voices"
              },
              {
                "type": "signal",
                "index": 28,
                "tag": "out28",
                "comment": "Packed orchestra voices"
              },
              {
                "type": "signal",
                "index": 29,
                "tag": "out29",
                "comment": "Packed orchestra voices"
              },
              {
                "type": "signal",
                "index": 30,
                "tag": "out30",
                "comment": "Packed orchestra voices"
              },
              {
                "type": "signal",
                "index": 31,
                "tag": "out31",
                "comment": "Packed orchestra voices"
              },
              {
                "type": "signal",
                "index": 32,
                "tag": "out32",
                "comment": "Orchestral roster"
              }
            ]
          },
          "outlettype": [
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
            "signal",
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
      },
      {
        "box": {
          "id": "obj-100",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            860,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "tonality",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-101",
          "maxclass": "attrui",
          "patching_rect": [
            293,
            860,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "movement",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-102",
          "maxclass": "attrui",
          "patching_rect": [
            558,
            860,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "organization",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-103",
          "maxclass": "attrui",
          "patching_rect": [
            823,
            860,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "melody",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-104",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            892,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "repetition",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-105",
          "maxclass": "attrui",
          "patching_rect": [
            293,
            892,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "orchestration",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-106",
          "maxclass": "attrui",
          "patching_rect": [
            558,
            892,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "synthetic",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-107",
          "maxclass": "attrui",
          "patching_rect": [
            823,
            892,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "experimental",
          "parameter_enable": 0,
          "outlettype": [
            "",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-108",
          "maxclass": "attrui",
          "patching_rect": [
            28,
            924,
            250,
            25
          ],
          "numinlets": 1,
          "numoutlets": 2,
          "attr": "production",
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
      },
      {
        "patchline": {
          "source": [
            "obj-100",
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
            "obj-101",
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
            "obj-102",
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
            "obj-103",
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
            "obj-104",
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
            "obj-105",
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
            "obj-106",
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
            "obj-107",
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
            "obj-108",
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