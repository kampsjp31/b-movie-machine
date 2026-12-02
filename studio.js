/* Vintage Studios sound palette and sample loader. No score logic here. */
(() => {
'use strict';
const GM='https://gleitz.github.io/midi-js-soundfonts/FluidR3_GM/';
const FP='https://raw.githubusercontent.com/freepats/';
const RAW='https://raw.githubusercontent.com/';
const OR='https://oramics.github.io/sampled/DM/';
const noteName=n=>['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'][n%12]+(Math.floor(n/12)-1);
const mod=(n,m)=>n-Math.floor(n/m)*m;
function gene(s,i){let z=mod(s*73+i*7919+1543,65521);z=mod(z*127+31*mod(z,251)+17,65521);z=mod(z*113+19*mod(z,127)+23,65521);return z/65521;}
const gm=(id,label,loop=false)=>({id:'gm:'+id,label,loop,gm:id});
const fp=(id,label,repo,roots,suffix='',loop=false)=>({id,label,loop,roots,base:FP+repo+'/main/samples/',suffix});
const bank={
 analogBass2:gm("synth_bass_2","Bright analog bass",false),
 picked:gm("electric_bass_pick","Picked electric bass",false),
 fretless:gm("fretless_bass","Fretless bass",false),
 upright:gm("acoustic_bass","Upright bass",false),
 contra:gm("contrabass","Bowed double bass",true),
 poly:gm("pad_3_polysynth","Analog polysynth",true),
 string2:gm("synth_strings_2","Dark synth strings",true),
 brass2:gm("synth_brass_2","Bright synth brass",true),
 fifths:gm("lead_7_fifths","Fifths lead",true),
 chiff:gm("lead_4_chiff","Breathy digital lead",true),
 calliope:gm("lead_3_calliope","Calliope lead",true),
 rockorgan:gm("rock_organ","Rock organ",true),
 percorgan:gm("percussive_organ","Percussive organ",false),
 church:gm("church_organ","Pipe organ",true),
 ep2:gm("electric_piano_2","Digital electric piano",false),
 elecgrand:gm("electric_grand_piano","Electric grand",false),
 clean:gm("electric_guitar_clean","Clean electric guitar",false),
 muted:gm("electric_guitar_muted","Muted guitar",false),
 nylon:gm("acoustic_guitar_nylon","Nylon guitar",false),
 dist:gm("distortion_guitar","Distortion guitar",true),
 harp:gm("orchestral_harp","Harp",false),
 celesta:gm("celesta","Celesta",false),
 marimba:gm("marimba","Marimba",false),
 glock:gm("glockenspiel","Glockenspiel",false),
 kalimba:gm("kalimba","Kalimba",false),
 koto:gm("koto","Koto",false),
 cello:gm("cello","Cello",true),
 tremolo:gm("tremolo_strings","Tremolo strings",true),
 slowstrings:gm("string_ensemble_2","Slow orchestral strings",true),
 trumpet:gm("trumpet","Trumpet",true),
 trombone:gm("trombone","Trombone",true),
 brasssect:gm("brass_section","Brass section",true),
 sax:gm("tenor_sax","Tenor saxophone",true),
 oboe:gm("oboe","Oboe",true),
 clarinet:gm("clarinet","Clarinet",true),
 bassoon:gm("bassoon","Bassoon",true),
 shakuhachi:gm("shakuhachi","Shakuhachi",true),
 halo:gm("pad_7_halo","Digital halo pad",true),
 metallic:gm("pad_6_metallic","Metallic digital pad",true),
 sweep:gm("pad_8_sweep","Sweeping digital pad",true),
 scifi:gm("fx_8_scifi","Sci-fi texture",true),
 soundtrack:gm("fx_2_soundtrack","Digital soundtrack texture",true),
 goblins:gm("fx_6_goblins","Uncanny digital texture",true),
 synthchoir:gm("synth_choir","Synthetic choir",true),
 reverse:gm("reverse_cymbal","Reverse cymbal texture",false),
 taiko:gm("taiko_drum","Taiko percussion",false),
 timp:gm("timpani","Timpani",false),
 analogBass:gm('synth_bass_1','Analog synth bass'),
 saw:gm('lead_2_sawtooth','Analog saw lead',true),
 pulse:gm('lead_1_square','Analog pulse lead',true),
 warm:gm('pad_2_warm','Warm analog pad',true),
 strings:gm('synth_strings_1','Synth string ensemble',true),
 brass:gm('synth_brass_1','Analog brass',true),
 organ:gm('drawbar_organ','Electric organ',true),
 clav:gm('clavinet','Clavinet'),
 finger:gm('electric_bass_finger','Fingered electric bass'),
 slap:gm('slap_bass_1','Slap bass'),
 piano:gm('acoustic_grand_piano','Grand piano'),
 rhodes:gm('electric_piano_1','Electric piano'),
 guitar:gm('overdriven_guitar','Overdriven guitar',true),
 bell:gm('tubular_bells','Tubular bells'),
 vibes:gm('vibraphone','Vibraphone'),
 flute:gm('flute','Flute',true),
 pizz:gm('pizzicato_strings','Pizzicato strings'),
 orch:gm('string_ensemble_1','Orchestral strings',true),
 horn:gm('french_horn','French horn',true),
 choir:gm('choir_aahs','Sampled choir',true),
 crystal:gm('fx_3_crystal','Digital crystal texture'),
 atmosphere:gm('fx_4_atmosphere','Digital atmosphere',true),
 newage:gm('pad_1_new_age','Digital new-age pad',true),
 hit:gm('orchestra_hit','Sampled orchestral hit'),
 fmbass:fp('fp:dx-bass','DX7 BASS 1 (FreePats)','synth-bass-2',[36,42,48,54,60,66,72,78,84]),
 fmep:fp('fp:dx-ep','DX7 E. PIANO 1 (Hexter)','fm-piano1',[36,42,48,54,60,66,72,78,84,90],'v80'),
 fmbrass:fp('fp:dx-brass','DX7 BRASS 7 (Dexed)','synth-brass-2',[42,48,54,60,66,72,78,84,90,96],'',true)
};
const kitDef={
 cr78:{label:'CR-78 recordings',urls:['kick.wav','snare.wav','hihat.wav','cymbal.wav','bongo-l.wav'].map(n=>OR+'CR-78/samples/'+n)},
 tr808:{label:'TR-808 recordings',urls:['bd8/BD5050.WAV','sd8/SD5050.WAV','ch8/CH.WAV','oh8/OH50.WAV','mt8/MT50.WAV'].map(n=>RAW+'tidalcycles/sounds-tr808-fischer/main/'+n)},
 linn:{label:'LinnDrum LM-2 recordings',urls:['kick.wav','snare-m.wav','hihat-closed.wav','hihat-open.wav','tom-m.wav'].map(n=>OR+'LM-2/samples/'+n)},
 tr909:{label:'909-style rendered kit',urls:['kicks/punch-01.wav','snares/snap-01.wav','hats/closed-02.wav','hats/open-02.wav','percs/tom-02.wav'].map(n=>RAW+'octalmusic/octal-samples/main/samples/'+n)},
 tr505:{label:'TR-505 recordings',urls:['tr505-kick.wav','tr505-snare.wav','tr505-hihat-closed.wav','tr505-hihat-open.wav','tr505-tom-m.wav'].map(n=>OR+'TR-505/samples/'+n)}
};
// Studio identity is intentionally independent of the score's style code.
const profiles=[["Analog sequencer",["analogBass","analogBass2"],["pulse","saw","poly"],["saw","pulse","fifths"],["strings","poly","warm"],["tr808","cr78","tr909"],[1.1,1.1,0.9,0.85],0.95,0.85,0.15],["Synth-pop studio",["analogBass2","fmbass","picked"],["clav","fmep","ep2","percorgan"],["brass","fmbrass","calliope","chiff"],["poly","string2","warm"],["linn","tr505","tr808"],[1.05,1,0.95,0.8],1.15,1.15,0.13],["Electric funk",["slap","finger","picked"],["clav","muted","clean","percorgan"],["sax","rhodes","fmep","trumpet"],["rhodes","elecgrand","ep2","organ"],["linn","tr909","tr505"],[1.15,1.1,1,0.75],1.05,0.95,0.08],["Symphonic adventure",["contra","upright","cello"],["pizz","harp","marimba"],["horn","trumpet","trombone"],["orch","slowstrings","brasssect"],["cr78","linn"],[0.9,0.8,1.15,1.05],1.05,1.15,0.2],["Progressive rock",["picked","finger","analogBass"],["rockorgan","muted","percorgan"],["dist","guitar","rockorgan"],["organ","church","strings"],["linn","tr909","tr505"],[1.05,0.95,1.15,0.8],1.25,0.85,0.11],["Intimate chamber score",["upright","cello","contra"],["harp","nylon","celesta"],["oboe","clarinet","flute","cello"],["slowstrings","piano","orch"],["cr78","linn"],[0.75,0.9,1.15,0.8],0.8,0.9,0.18],["Noir jazz studio",["upright","fretless","finger"],["vibes","rhodes","nylon"],["sax","clarinet","rhodes"],["piano","rhodes","elecgrand"],["cr78","linn"],[1,0.95,1.1,0.8],0.85,0.7,0.08],["Electronic horror",["analogBass2","contra","analogBass"],["glock","celesta","bell"],["bassoon","shakuhachi","bell"],["tremolo","church","string2"],["cr78","tr808"],[1,0.8,0.95,1.1],0.85,1.15,0.26],["Percussive fantasy",["upright","contra","fretless"],["marimba","kalimba","koto","pizz"],["flute","oboe","vibes","shakuhachi"],["harp","piano","pizz"],["cr78","tr505","linn"],[0.8,1.2,1.05,0.7],1.05,1.05,0.12],["FM recording studio",["fmbass","analogBass2"],["fmep","ep2","fmbrass"],["fmbrass","fmep","ep2"],["fmep","fmbrass","ep2","strings"],["tr909","linn","tr505"],[1.05,1,1.1,0.8],1.15,1,0.16],["Digital dreamscape",["fretless","fmbass"],["crystal","celesta","glock"],["halo","newage","shakuhachi"],["atmosphere","sweep","synthchoir"],["tr505","tr909"],[0.8,0.9,1.05,1.05],1.1,1.4,0.28],["Industrial electronics",["analogBass2","fmbass"],["metallic","pulse","hit"],["fifths","dist","scifi"],["metallic","goblins","soundtrack"],["tr909","tr505","tr808"],[1.2,1.05,1.1,0.8],1.35,1.1,0.12],["Minimal keyboard score",["analogBass","upright","finger"],["piano","clav","rhodes"],["piano","elecgrand","organ","fmep"],["piano","rhodes","poly","fmep"],["cr78","linn"],[0.85,0.8,1.2,0.75],0.9,0.65,0.11],["Cosmic orchestral hybrid",["contra","fmbass","analogBass"],["hit","crystal","harp"],["horn","shakuhachi","chiff","scifi"],["choir","synthchoir","halo","slowstrings"],["linn","tr909","tr505"],[1,0.9,1.1,1],1.05,1.35,0.24]];
const digital=new Set(['crystal','atmosphere','newage','hit','halo','metallic','sweep','scifi','soundtrack','goblins','synthchoir','chiff','calliope']);
const fm=new Set(['fmbass','fmep','fmbrass','ep2']);
function eligible(id,year){return !(year<1983&&fm.has(id)||year<1987&&digital.has(id));}
function select(seed,year,mask,style,models){
 const allowed=year<1980?['cr78']:year<1982?['cr78','tr808']:year<1983?['tr808','linn','cr78']:year<1986?['tr808','linn','tr909']:['linn','tr909','tr505','tr808'];
 const pick=(names,i)=>names[Math.floor(gene(seed*19+year*11,i)*names.length)];
 const pool=profiles.filter((p,i)=>i!==9||year>=1983).filter(p=>!['Digital dreamscape','Industrial electronics','Cosmic orchestral hybrid'].includes(p[0])||year>=1987);
 const profile=pick(pool,601);
 const roles=[mask!==6,![4,7].includes(mask),![2,5].includes(mask),![1,5].includes(mask)];
 const ids=[];const used=new Set();
 const fallbacks=[['analogBass','finger','upright'],['clav','pizz','vibes','pulse'],['saw','flute','horn','rhodes'],['warm','orch','strings','organ']];
 for(let i=0;i<4;i++){
  if(!roles[i]){ids.push(null);continue;}
  let choices=profile[i+1].filter(x=>eligible(x,year)&&!used.has(x));
  if(!choices.length)choices=fallbacks[i].filter(x=>!used.has(x));
  const id=pick(choices,610+i*17);
  ids.push(id);used.add(id);
 }
 const preferred=profile[5].filter(x=>allowed.includes(x));
 const kit=![3,4,6].includes(mask)?pick(preferred.length?preferred:allowed,690):null;
 const era=year<1980?'Tape / early analog':year<1983?'Analog / early drum machines':year<1987?'FM + digital drum machines':'Late digital / sampled hybrid';
 return {ids,kit,year,era,profile:profile[0],mix:profile[6],drive:profile[7],width:profile[8],wet:profile[9],labels:ids.map(x=>x?bank[x].label:'Absent'),kitLabel:kit?kitDef[kit].label:'No drum kit'};
}
// Re-orchestrate within the same film's studio. Preserve the original role
// mask, drum kit and at least one melodic instrument. Credits recall titles.
const sceneNames=['Opening','Chase','Contact','Love','Battle','Credits','Suspense','Hero'];
const cuePalette={
 1:[['analogBass','analogBass2','fmbass','picked'],['pulse','saw','poly','clav','muted','fmbrass'],['saw','fifths','brass2','dist','fmbrass'],['poly','brass','string2','brass2']],
 2:[['contra','analogBass','fretless'],['bell','celesta','glock','kalimba','crystal','metallic'],['bell','shakuhachi','flute','vibes','scifi','chiff'],['tremolo','warm','string2','halo','atmosphere','metallic','slowstrings']],
 3:[['upright','fretless','finger'],['harp','nylon','rhodes','fmep','celesta','piano'],['cello','flute','oboe','rhodes','fmep','vibes','sax'],['slowstrings','orch','warm','strings','rhodes','fmep','newage']],
 4:[['analogBass2','picked','fmbass','contra'],['pulse','marimba','pizz','saw','fmbrass'],['brasssect','horn','brass2','dist','fmbrass','trumpet'],['brasssect','orch','poly','string2','tremolo']],
 6:[['contra','upright','analogBass'],['pizz','bell','kalimba','celesta','muted'],['bassoon','cello','shakuhachi','clarinet','scifi'],['tremolo','string2','church','warm','goblins']],
 7:[['contra','finger','analogBass2'],['harp','pizz','poly','marimba'],['horn','trumpet','brasssect','brass','fmbrass'],['orch','strings','brasssect','poly','slowstrings']]
};
const cueMix={1:[1.14,1.2,1,.72],2:[.86,.84,1.08,1.1],3:[.84,.91,1.12,1.12],4:[1.1,1.08,1.12,1],6:[.86,.88,.95,1.1],7:[.96,1,1.12,1.09]};
function arrangeScene(base,seed,scene){
 if(scene===0||scene===5||!cuePalette[scene])return {...base,scene,cueName:sceneNames[scene]||'Opening'};
 const ids=base.ids.slice(), active=ids.map((x,i)=>x?i:-1).filter(i=>i>=0);
 // Keep a recognizable anchor (usually bass); when absent, retain one of
 // the less scene-defining roles. Never manufacture an absent instrument.
 const order=scene===1?[1,2,3,0]:scene===3?[3,2,1,0]:scene===2?[2,3,1,0]:scene===6?[3,1,2,0]:[2,3,1,0];
 const eligibleRoles=order.filter(i=>ids[i]);
 const anchor=ids[0]?0:eligibleRoles[eligibleRoles.length-1];
 const targets=eligibleRoles.filter(i=>i!==anchor).slice(0,Math.min(2,active.length-1));
 const profile=profiles.find(p=>p[0]===base.profile);
 for(const role of targets){
  const pool=cuePalette[scene][role].filter(x=>eligible(x,base.year)&&x!==ids[role]&&!ids.includes(x));
  const familiar=pool.filter(x=>profile?.[role+1]?.includes(x));
  const choices=familiar.length&&gene(seed+scene*193,733+role)>.58?familiar:pool;
  if(choices.length)ids[role]=choices[Math.floor(gene(seed*31+scene*733,740+role*13)*choices.length)];
 }
 const factor=cueMix[scene]||[1,1,1,1], wetScale=scene===1?.72:scene===4?.9:scene===2?1.4:scene===3?1.22:scene===6?1.25:1.08;
 return {...base,scene,cueName:sceneNames[scene],ids,labels:ids.map(x=>x?bank[x].label:'Absent'),mix:base.mix.map((v,i)=>v*factor[i]),wet:Math.min(.4,base.wet*wetScale),drive:base.drive*(scene===1||scene===4?1.08:scene===3?.9:1),width:base.width*(scene===3||scene===2?1.1:1)};
}
function midi(s){const m=/^([A-G])([#b]?)(-?\d+)$/.exec(s);if(!m)return NaN;return 12*(+m[3]+1)+({C:0,D:2,E:4,F:5,G:7,A:9,B:11}[m[1]])+(m[2]==='#'?1:m[2]==='b'?-1:0);}
async function get(url,kind='arrayBuffer'){const ac=new AbortController(),timer=setTimeout(()=>ac.abort(),18000);try{const r=await fetch(url,{signal:ac.signal,mode:'cors'});if(!r.ok)throw Error('HTTP '+r.status+' '+url);return await r[kind]();}finally{clearTimeout(timer);}}
function pcm(b,root,loop=false){let l=new Float32Array(b.getChannelData(0)),r=b.numberOfChannels>1?new Float32Array(b.getChannelData(1)):null;let peak=0;for(let i=0;i<l.length;i++)peak=Math.max(peak,Math.abs(l[i]),r?Math.abs(r[i]):0);const gain=peak>.0001?.88/peak:1;for(let i=0;i<l.length;i++){l[i]*=gain;if(r)r[i]*=gain;}const canLoop=loop&&l.length>b.sampleRate*.7;return {root,l,r,rate:b.sampleRate,loop:canLoop,start:Math.floor(l.length*.38),end:Math.floor(l.length*.70)};}
class Studio {
 constructor(ctx,node,status){this.ctx=ctx;this.node=node;this.status=status;this.token=0;this.cache=Studio.cacheFor(ctx);this.current='';this.enabled=true;this.ready=false;this.plan=null;}
 static cacheFor(ctx){
  if(!this.contextCaches)this.contextCaches=new WeakMap();
  if(!this.contextCaches.has(ctx))this.contextCaches.set(ctx,new Map());
  return this.contextCaches.get(ctx);
 }
 static async create(ctx,source,dest,status){
  await ctx.audioWorklet.addModule('./studio-worklet.js?v=8.1');
  const node=new AudioWorkletNode(ctx,'bmm-vintage-studio',{numberOfInputs:1,numberOfOutputs:1,outputChannelCount:[2],channelCount:24,channelCountMode:'explicit',channelInterpretation:'discrete'});
  source.connect(node);node.connect(dest);return new Studio(ctx,node,status);
 }
 cached(key,fn){if(this.cache.has(key))return this.cache.get(key);const p=fn().catch(e=>{this.cache.delete(key);throw e;});this.cache.set(key,p);if(this.cache.size>20)this.cache.delete(this.cache.keys().next().value);return p;}
 async decode(url,root,loop){return pcm(await this.ctx.decodeAudioData(await get(url)),root,loop);}
 async instrument(id){
  if(!id)return null;const b=bank[id];return this.cached(b.id,async()=>{
   let jobs=[];
   if(b.gm){
    const body=await get(GM+b.gm+'-mp3.js','text');
    const entries=[...body.matchAll(/"([A-G][#b]?-?\d+)"\s*:\s*"data:audio\/[^;]+;base64,([^"]+)"/g)].map(x=>({root:midi(x[1]),data:x[2]})).filter(x=>Number.isFinite(x.root));
    if(!entries.length)throw Error('SoundFont file missing note data: '+b.gm);
    const picked=new Map();for(let n=30;n<=90;n+=6){const e=entries.reduce((a,x)=>Math.abs(x.root-n)<Math.abs(a.root-n)?x:a);picked.set(e.root,e);}
    jobs=[...picked.values()].map(async e=>{const bytes=Uint8Array.from(atob(e.data),c=>c.charCodeAt(0));return pcm(await this.ctx.decodeAudioData(bytes.buffer),e.root,b.loop);});
   }else jobs=b.roots.filter(n=>n<=90).map(n=>this.decode(b.base+encodeURIComponent(noteName(n)+b.suffix+'.flac'),n,b.loop));
   const done=await Promise.allSettled(jobs),samples=done.filter(x=>x.status==='fulfilled').map(x=>x.value);
   if(samples.length<3)throw Error('Could not load '+b.label);return {label:b.label,samples};
  });
 }
 async drums(id){if(!id)return null;const k=kitDef[id];return this.cached('kit:'+id,async()=>({label:k.label,samples:await Promise.all(k.urls.map(u=>this.decode(u,60,false)))}));}
 configure(plan){
  const key=JSON.stringify([plan.ids,plan.kit,plan.year,plan.profile,plan.scene,plan.mix,plan.wet]);
  if(key===this.current&&this.pending)return this.pending;
  if(key===this.current&&this.ready)return Promise.resolve(true);
  this.current=key;
  this.pending=this.loadPlan(plan).finally(()=>{if(this.current===key)this.pending=null;});
  return this.pending;
 }
 async loadPlan(plan){this.plan=plan;const token=++this.token;this.ready=false;
  this.node.port.postMessage({type:'active',value:false});
  this.status('Loading '+plan.era+' instruments… (original synths remain available)');
  try{
   const backups=['analogBass','clav','saw','warm'];
   const [bass,arp,lead,chord,drums]=await Promise.all([...plan.ids.map(async(id,i)=>{
     try{return await this.instrument(id);}catch(e){if(!id||id===backups[i])throw e;const b=await this.instrument(backups[i]);return {...b,substitute:true};}
   }),this.drums(plan.kit).catch(async e=>{const backup=plan.year>=1983?'tr909':plan.year>=1980?'tr808':'cr78';if(plan.kit===backup)throw e;const b=await this.drums(backup);return {...b,substitute:true};})]);
   if(token!==this.token)return false;
   this.node.port.postMessage({type:'bank',voices:[bass,arp,lead,chord],drums,year:plan.year,mix:plan.mix,drive:plan.drive,width:plan.width,wet:plan.wet});
   this.ready=true;this.node.port.postMessage({type:'active',value:this.enabled});
   const voices=[bass,arp,lead,chord];const substitutions=voices.filter(x=>x?.substitute).map(x=>x.label);if(drums?.substitute)substitutions.push(drums.label);this.status(this.enabled?'Vintage studio ready · '+plan.profile+' · '+plan.cueName+' · '+(drums?.label||'No drums')+(substitutions.length?' · Backup sounds: '+substitutions.join(', '):''):'Original RNBO instruments selected.');return true;
  }catch(e){if(token!==this.token)return;this.current='';this.ready=false;this.status('Vintage samples unavailable; playing original RNBO audio. '+e.message);console.warn(e);return false;}
 }
 setEnabled(v){this.enabled=!!v;this.node.port.postMessage({type:'active',value:this.enabled&&this.ready});this.status(this.enabled?(this.ready?'Vintage studio ready.':'Vintage studio loading / unavailable; original sound active.'):'Original RNBO instruments selected.');}
}
window.BMMStudio={select,arrangeScene,Studio,bank,kitDef};
})();
