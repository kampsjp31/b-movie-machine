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
const cueMix={1:[1.14,1.2,1,.72],2:[.86,.84,1.08,1.1],3:[.84,.91,1.12,1.12],4:[1.1,1.16,1.16,1.03],5:[1.02,.88,1.22,1.13],6:[.86,.88,.95,1.1],7:[.96,1,1.12,1.09]};
// A bounded collection per film: signature bank plus at most two alternative
// instruments per active role. Scene changes retain at least one signature.
function filmCollection(base,seed){
 const profile=profiles.find(p=>p[0]===base.profile);
 return base.ids.map((id,role)=>{
  if(!id)return [];
  const primary=profile?.[role+1]||[];
  const pool=[...new Set([...primary,...Object.values(cuePalette).flatMap(c=>c[role])])].filter(x=>eligible(x,base.year)&&x!==id&&!base.ids.includes(x));
  const rank=(xs,salt)=>xs.map((x,i)=>({x,score:gene(seed*31+role*109,771+i*13+salt)+(primary.includes(x)?.24:0)})).sort((a,b)=>b.score-a.score).map(q=>q.x);
  const action=[...new Set([1,4,7].flatMap(c=>cuePalette[c][role]))],quiet=[...new Set([2,3,6].flatMap(c=>cuePalette[c][role]))];
  const a=rank(pool.filter(x=>action.includes(x)),1)[0]||rank(pool,1)[0];
  const b=rank(pool.filter(x=>x!==a&&quiet.includes(x)),37)[0]||rank(pool.filter(x=>x!==a),37)[0];
  return [id,...[a,b].filter(Boolean)];
 });
}
const cueColor=[
 [12500,.14,.022,0,0.40,'Signature'],
 [15500,.07,.009,.04,.19,'Bright / tight'],
 [4200,.38,.075,.09,1.2,'Filtered / spacious'],
 [3300,.32,.085,-.04,1.1,'Warm / soft'],
 [14500,.17,.012,.06,.35,'Bold / wide'],
 [13700,.23,.022,.025,.7,'Triumphant / expansive'],
 [2300,.25,.065,-.08,.85,'Dark / distant'],
 [12500,.24,.035,.04,.7,'Open / expansive']
];
function arrangeScene(base,seed,scene){
 scene=Math.max(0,Math.min(7,scene|0));
 const collection=filmCollection(base,seed),ids=base.ids.slice(),active=ids.map((x,i)=>x?i:-1).filter(i=>i>=0);
 const order=scene===1?[1,2,3,0]:scene===3?[3,2,1,0]:scene===2?[2,3,1,0]:scene===6?[3,1,2,0]:[2,3,1,0];
 if(scene!==0&&scene!==5&&cuePalette[scene]){
  const eligibleRoles=order.filter(i=>ids[i]),anchor=ids[0]?0:eligibleRoles[eligibleRoles.length-1];
  const targets=eligibleRoles.filter(i=>i!==anchor).slice(0,Math.min(2,Math.max(0,active.length-1)));
  for(const role of targets){
   const alternatives=collection[role].filter(x=>x!==ids[role]&&!ids.includes(x)&&cuePalette[scene][role].includes(x));
   const keep=cuePalette[scene][role].includes(ids[role])&&gene(seed+scene*193,733+role)>.35;
   if(alternatives.length&&!keep)ids[role]=alternatives[Math.floor(gene(seed*31+scene*733,740+role*13)*alternatives.length)];
  }
 }
 const color=cueColor[scene],factor=cueMix[scene]||[1,1,1,1];
 const treatments=ids.map((id,i)=>{
  if(!id)return null;
  const variation=.85+.3*gene(seed*7+scene*227,790+i*17);
  const cutoff=Math.min(19000,Math.max(900,color[0]*variation*(i===0?.65:i===3?.88:1)));
  const wet=Math.min(.55,color[1]*variation*(i===0?.3:i===3?1.2:1));
  const attack=color[2]*(i===0?.65:i===3?1.35:1)*variation;
  if(scene===6&&i===1)return {cutoff:Math.min(4800,cutoff*1.7),wet:wet*.65,attack:.012*variation,pan:.08,release:.32,label:'Muted / defined pulse'};
  if(scene===6&&i===0)return {cutoff:Math.min(2600,cutoff*1.4),wet:wet*.65,attack:.018*variation,pan:0,release:.55,label:'Low / focused'};
  return {cutoff,wet,attack,pan:color[3]*(i%2===0?1:-1)*variation,release:color[4],label:color[5]};
 });
 const labels=ids.map((x,i)=>x?bank[x].label+' · '+treatments[i].label:'Absent');
 return {...base,scene,cueName:sceneNames[scene],collection,ids,labels,treatments,mix:base.mix.map((v,i)=>v*factor[i]),wet:base.wet,drive:base.drive*(scene===1||scene===4?1.08:scene===3?.9:1),width:base.width*(scene===3||scene===2?1.1:1)};
}
// Additional parts share a deterministic film-wide roster and year rules.
const orchestraRoles=["Melodic harmony","Sub-bass","Arpeggiator B","Chord accompaniment","High strings / pad","Low strings / pad","Rhythmic synth","Brass accents","Mallet percussion","Auxiliary percussion"];
const orchestraPools=[
 ['fmep','flute','sax','brass','horn','cello','strings','saw','rhodes'],
 ['analogBass','analogBass2','fmbass','contra','upright'],
 ['pulse','saw','clav','fmep','marimba','kalimba','metallic','muted'],
 ['piano','rhodes','fmep','elecgrand','nylon','clav','harp','organ'],
 ['orch','slowstrings','strings','string2','warm','poly','halo','newage'],
 ['cello','contra','slowstrings','string2','warm','poly','tremolo'],
 ['brass','brass2','fmbrass','poly','clav','muted','percorgan'],
 ['horn','trumpet','trombone','brasssect','brass','fmbrass','brass2'],
 ['vibes','marimba','celesta','glock','bell','kalimba','koto','crystal'],
 ['timp','taiko','marimba','bell']
];
function orchestraPlan(base,plan,seed){
 const capacity=Math.floor(gene(seed*17+89,901)*11),rotation=Math.floor(gene(seed*23+117,902)*10);
 const rank=i=>(i*3+rotation)%10;
 const signature=[...new Set(plan.collection.flat())],profile=profiles.find(p=>p[0]===base.profile);
 const all=orchestraPools.map((pool,i)=>{
  if(rank(i)>=capacity||i===1&&!base.ids[0]||i===0&&!base.ids[2]&&!base.ids[1]||i===9&&!base.kit)return null;
  const eligiblePool=pool.filter(x=>eligible(x,base.year)&&bank[x]);
  const shared=eligiblePool.filter(x=>signature.includes(x)),style=eligiblePool.filter(x=>profile?.slice(1,5).flat().includes(x));
  // Favor a shared instrument when possible, but reserve several new colors.
  const picks=shared.length&&gene(seed*13+77,921+i)>.32?shared:style.length&&gene(seed*11,943+i)>.5?style:eligiblePool;
  return picks[Math.floor(gene(seed*31+503,961+i*11)*picks.length)]||null;
 });
 const c=cueColor[plan.scene],treatments=all.map((id,i)=>{
  if(!id)return null;
  const q=.88+.24*gene(seed*7+plan.scene*227,1011+i*17),sustained=[4,5].includes(i);
  return {cutoff:Math.min(19000,Math.max(800,c[0]*q*(i===1?.25:i===5?.58:sustained?.72:1))),wet:Math.min(.55,c[1]*q*(i===1?.16:sustained?1.25:1)),attack:Math.max(.005,c[2]*q*(sustained?2.5:i===1?.7:.8)),pan:[-.2,0,.35,-.35,.5,-.42,.28,-.22,.42,-.12][i],release:c[4]*(sustained?1.4:.75),label:c[5]};
 });
 const counter=base.ids[2]?(plan.collection[2].find(x=>x!==plan.ids[2])||plan.ids[2]):null;
 return {...plan,orchestraIds:all,orchestraTreatments:treatments,orchestraCapacity:capacity,orchestraRoles,orchestraLabels:all.map(x=>x?bank[x].label:'Not in film'),counterId:counter,counterLabel:counter?bank[counter].label:'Absent'};
}
function midi(s){const m=/^([A-G])([#b]?)(-?\d+)$/.exec(s);if(!m)return NaN;return 12*(+m[3]+1)+({C:0,D:2,E:4,F:5,G:7,A:9,B:11}[m[1]])+(m[2]==='#'?1:m[2]==='b'?-1:0);}
async function get(url,kind='arrayBuffer'){const ac=new AbortController(),timer=setTimeout(()=>ac.abort(),18000);try{const r=await fetch(url,{signal:ac.signal,mode:'cors'});if(!r.ok)throw Error('HTTP '+r.status+' '+url);return await r[kind]();}finally{clearTimeout(timer);}}
function pcm(b,root,loop=false){let l=new Float32Array(b.getChannelData(0)),r=b.numberOfChannels>1?new Float32Array(b.getChannelData(1)):null;let peak=0;for(let i=0;i<l.length;i++)peak=Math.max(peak,Math.abs(l[i]),r?Math.abs(r[i]):0);const gain=peak>.0001?.88/peak:1;for(let i=0;i<l.length;i++){l[i]*=gain;if(r)r[i]*=gain;}const canLoop=loop&&l.length>b.sampleRate*.7;return {root,l,r,rate:b.sampleRate,loop:canLoop,start:Math.floor(l.length*.38),end:Math.floor(l.length*.70)};}
class Studio {
 constructor(ctx,node,status,channels=24,telemetry=()=>{}){this.ctx=ctx;this.node=node;this.status=status;this.token=0;this.cache=Studio.cacheFor(ctx);this.current='';this.enabled=true;this.ready=false;this.plan=null;this.channels=channels;this.telemetry=telemetry;this.acks=new Map();this.sequence=0;this.prepared=new Map();this.node.port.onmessage=({data:m})=>{if(m.type==='prepared'){this.acks.get(m.id)?.();this.acks.delete(m.id);}if(m.type==='cue')this.telemetry(m);};}
 static cacheFor(ctx){
  if(!this.contextCaches)this.contextCaches=new WeakMap();
  if(!this.contextCaches.has(ctx))this.contextCaches.set(ctx,new Map());
  return this.contextCaches.get(ctx);
 }
 static async create(ctx,source,dest,status,channels=24,telemetry=()=>{}){
  await ctx.audioWorklet.addModule(channels===32?'./studio-worklet-v11.js?v=11':channels===26?'./studio-worklet-v10.js?v=10':'./studio-worklet.js?v=8.1');
  const node=new AudioWorkletNode(ctx,'bmm-vintage-studio',{numberOfInputs:1,numberOfOutputs:1,outputChannelCount:[2],channelCount:channels,channelCountMode:'explicit',channelInterpretation:'discrete'});
  source.connect(node);node.connect(dest);return new Studio(ctx,node,status,channels,telemetry);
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
 async loadAssets(plan){
  const backups=['analogBass','clav','saw','warm'];
  const voices=await Promise.all(plan.ids.map(async(id,i)=>{
    try{return await this.instrument(id);}catch(e){if(!id||id===backups[i])throw e;const b=await this.instrument(backups[i]);return {...b,substitute:true};}
  }));
  const drums=await this.drums(plan.kit).catch(async e=>{const backup=plan.year>=1983?'tr909':plan.year>=1980?'tr808':'cr78';if(plan.kit===backup)throw e;const b=await this.drums(backup);return {...b,substitute:true};});
  let orchestra=[],counter=null;
  if(this.channels===32&&plan.orchestraIds){
   const fallback=(id,i)=>voices.find((v,j)=>v&&plan.ids[j]===id)||voices[[2,0,1,3,3,3,1,2,1,0][i]]||voices.find(Boolean)||null;
   orchestra=await Promise.all(plan.orchestraIds.map(async(id,i)=>{
    if(!id)return null;
    try{return await this.instrument(id);}catch(e){const v=fallback(id,i);return v?{...v,substitute:true}:null;}
   }));
   if(plan.counterId)try{counter=await this.instrument(plan.counterId);}catch(e){counter=voices[2];}
  }
  return {voices,drums,orchestra,counter};
 }
 async preload(plan){try{await this.loadAssets(plan);return true;}catch(e){return false;}}
 // Load without changing the currently audible bank. Send only on request
 // completion; RNBO's actual scene channel chooses the bank at the handoff.
 async prepare(plan){
  const token=++this.token;
  this.status('Preparing '+plan.cueName+' · current cue continues…');
  try{
   const {voices,drums,orchestra,counter}=await this.loadAssets(plan);
   if(token!==this.token)return false;
   const id=++this.sequence;
   const msg={type:'sceneBank',id,scene:plan.scene,voices,drums,year:plan.year,mix:plan.mix,drive:plan.drive,width:plan.width,wet:plan.wet,treatments:plan.treatments,profile:plan.profile,orchestra,counter,orchestraTreatments:plan.orchestraTreatments};
   await new Promise((resolve,reject)=>{
    const timer=setTimeout(()=>{this.acks.delete(id);reject(Error('Audio renderer did not acknowledge bank'));},4000);
    this.acks.set(id,()=>{clearTimeout(timer);resolve();});this.node.port.postMessage(msg);
   });
   if(token!==this.token)return false;
   this.ready=true;this.plan=plan;this.node.port.postMessage({type:'active',value:this.enabled});
   const backups=[...voices,...orchestra].filter(x=>x?.substitute).map(x=>x.label);if(drums?.substitute)backups.push(drums.label);
   this.status('Prepared · '+plan.cueName+(backups.length?' · Backup sounds: '+backups.join(', '):''));
   return true;
  }catch(e){if(token!==this.token)return false;this.status('Could not load '+plan.cueName+' · original stereo fallback for that cue. '+e.message);this.node.port.postMessage({type:'removeSceneBank',scene:plan.scene});console.warn(e);return false;}
 }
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
 setOrchestraMix(gains,counterGain){if(this.channels===32)this.node.port.postMessage({type:'orchestraMix',gains,counterGain});}
 setEnabled(v){this.enabled=!!v;this.node.port.postMessage({type:'active',value:this.enabled&&this.ready});this.status(this.enabled?(this.ready?'Vintage studio ready.':'Vintage studio loading / unavailable; original sound active.'):'Original RNBO instruments selected.');}
}
window.BMMStudio={select,arrangeScene,orchestraPlan,orchestraRoles,Studio,bank,kitDef};
})();
