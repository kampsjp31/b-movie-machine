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
function select(seed,year,mask,style,models){
 const allowed=year<1980?['cr78']:year<1982?['cr78','tr808']:year<1983?['tr808','linn','cr78']:year<1986?['tr808','linn','tr909']:['linn','tr909','tr505','tr808'];
 const pick=(names,i)=>names[Math.floor(gene(seed*19+year*11,i)*names.length)];
 const early=year<1983, late=year>=1987;
 let bassChoices=['analogBass','finger','analogBass','slap'];
 let arpChoices=['pulse','saw','clav','rhodes','pizz','organ'];
 let leadChoices=['saw','pulse','brass','organ','guitar','flute','vibes'];
 let chordChoices=['warm','strings','brass','orch','organ','rhodes'];
 if(!early){bassChoices=['fmbass','analogBass','fmbass','slap','finger'];arpChoices=['fmep','pulse','vibes','clav','fmbrass','bell'];leadChoices=['fmbrass','fmep','saw','guitar','vibes','bell','flute'];chordChoices=['fmbrass','strings','warm','fmep','orch','choir'];}
 if(late){arpChoices.push('crystal','hit');leadChoices.push('crystal','atmosphere','horn');chordChoices.push('newage','atmosphere','choir','crystal');}
 // Respect the established film's stylistic DNA. Only the sound palette changes.
 if(style===2){bassChoices=early?['slap','finger','analogBass']:['slap','fmbass','finger'];arpChoices=early?['clav','rhodes','pulse']:['clav','fmep','vibes'];}
 if(style===3){leadChoices=early?['horn','brass','saw']:['horn','fmbrass','brass'];chordChoices=early?['orch','strings','warm']:['orch','fmbrass','strings'];}
 if(style===4||style===5){arpChoices=early?['bell','vibes','pizz']:['bell','vibes','crystal','fmep'];if(!late)arpChoices=arpChoices.filter(x=>x!=='crystal');leadChoices=early?['flute','bell','saw']:['bell','fmep','flute'];chordChoices=late?['atmosphere','choir','newage']:['warm','strings','orch'];}
 if(style===6){bassChoices=early?['analogBass','finger']:['fmbass','analogBass'];leadChoices=['guitar','saw','pulse'];}
 if(style===7){leadChoices=early?['rhodes','flute','vibes']:['fmep','vibes','rhodes'];chordChoices=early?['rhodes','piano','organ']:['fmep','piano','rhodes'];}
 const roles=[mask!==6,![4,7].includes(mask),![2,5].includes(mask),![1,5].includes(mask)];
 const choices=[bassChoices,arpChoices,leadChoices,chordChoices];
 const ids=choices.map((c,i)=>roles[i]?pick(c,410+i+((models&&models[i])||0)):null);
 // Keep late digital instruments distinct without making every ensemble a pad.
 const kit=![3,4,6].includes(mask)?pick(allowed,430):null;
 const era=year<1980?'Tape / early analog':year<1983?'Analog / early drum machines':year<1987?'FM + digital drum machines':'Late digital / sampled hybrid';
 return {ids,kit,year,era,labels:ids.map(x=>x?bank[x].label:'Absent'),kitLabel:kit?kitDef[kit].label:'No drum kit'};
}
function midi(s){const m=/^([A-G])([#b]?)(-?\d+)$/.exec(s);if(!m)return NaN;return 12*(+m[3]+1)+({C:0,D:2,E:4,F:5,G:7,A:9,B:11}[m[1]])+(m[2]==='#'?1:m[2]==='b'?-1:0);}
async function get(url,kind='arrayBuffer'){const ac=new AbortController(),timer=setTimeout(()=>ac.abort(),18000);try{const r=await fetch(url,{signal:ac.signal,mode:'cors'});if(!r.ok)throw Error('HTTP '+r.status+' '+url);return await r[kind]();}finally{clearTimeout(timer);}}
function pcm(b,root,loop=false){let l=new Float32Array(b.getChannelData(0)),r=b.numberOfChannels>1?new Float32Array(b.getChannelData(1)):null;let peak=0;for(let i=0;i<l.length;i++)peak=Math.max(peak,Math.abs(l[i]),r?Math.abs(r[i]):0);const gain=peak>.0001?.88/peak:1;for(let i=0;i<l.length;i++){l[i]*=gain;if(r)r[i]*=gain;}const canLoop=loop&&l.length>b.sampleRate*.7;return {root,l,r,rate:b.sampleRate,loop:canLoop,start:Math.floor(l.length*.38),end:Math.floor(l.length*.70)};}
class Studio {
 constructor(ctx,node,status){this.ctx=ctx;this.node=node;this.status=status;this.token=0;this.cache=new Map();this.current='';this.enabled=true;this.ready=false;this.plan=null;}
 static async create(ctx,source,dest,status){
  await ctx.audioWorklet.addModule('./studio-worklet.js?v=8');
  const node=new AudioWorkletNode(ctx,'bmm-vintage-studio',{numberOfInputs:1,numberOfOutputs:1,outputChannelCount:[2],channelCount:24,channelCountMode:'explicit',channelInterpretation:'discrete'});
  source.connect(node);node.connect(dest);return new Studio(ctx,node,status);
 }
 cached(key,fn){if(this.cache.has(key))return this.cache.get(key);const p=fn().catch(e=>{this.cache.delete(key);throw e;});this.cache.set(key,p);if(this.cache.size>15)this.cache.delete(this.cache.keys().next().value);return p;}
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
 async configure(plan){
  const key=JSON.stringify([plan.ids,plan.kit,plan.year]);if(key===this.current)return;
  this.current=key;this.plan=plan;const token=++this.token;this.ready=false;
  this.node.port.postMessage({type:'active',value:false});
  this.status('Loading '+plan.era+' instruments… (original synths remain available)');
  try{
   const [bass,arp,lead,chord,drums]=await Promise.all([...plan.ids.map(id=>this.instrument(id)),this.drums(plan.kit)]);
   if(token!==this.token)return;
   this.node.port.postMessage({type:'bank',voices:[bass,arp,lead,chord],drums,year:plan.year});
   this.ready=true;this.node.port.postMessage({type:'active',value:this.enabled});
   this.status(this.enabled?'Vintage studio ready · '+plan.kitLabel:'Original RNBO instruments selected.');
  }catch(e){if(token!==this.token)return;this.current='';this.ready=false;this.status('Vintage samples unavailable; playing original RNBO audio. '+e.message);console.warn(e);}
 }
 setEnabled(v){this.enabled=!!v;this.node.port.postMessage({type:'active',value:this.enabled&&this.ready});this.status(this.enabled?(this.ready?'Vintage studio ready.':'Vintage studio loading / unavailable; original sound active.'):'Original RNBO instruments selected.');}
}
window.BMMStudio={select,Studio,bank,kitDef};
})();
