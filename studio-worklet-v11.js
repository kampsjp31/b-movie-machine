/* 32-channel procedural orchestra: base 26 channels plus ten packed voices. */
class BMMVintageStudio extends AudioWorkletProcessor {
 constructor(){
  super();this.banks=null;this.drums=null;this.year=1984;this.active=false;this.mix=[1,1,1,1];this.drive=1;this.width=1;this.wet=.2;this.blend=0;this.prime=false;this.voices=Array.from({length:18},()=>null);this.orchestra=[];this.orchestraTreatments=[];this.orchestraMix=Array(10).fill(.85);this.counterGain=.8;this.counterBank=null;this.lastRoster=0;this.liveMask=0;this.sectionGain=.9;this.hits=Array.from({length:5},()=>null);this.tails=[];this.dl=new Float32Array(Math.ceil(sampleRate*.51));this.dr=new Float32Array(this.dl.length);this.di=0;this.lowL=0;this.lowR=0;this.gate=0;this.sceneBanks=new Map();this.scene=-1;this.treatments=[];this.report=0;this.lastPhase=0;this.planReady=false;this.room=[.037,.053,.071,.089].map(t=>new Float32Array(Math.max(2,Math.round(sampleRate*t))));this.roomIndex=[0,0,0,0];
  this.port.onmessage=({data:m})=>{
   if(m.type==='orchestraMix'){this.orchestraMix=m.gains.map(x=>Math.max(0,Math.min(1,Number(x)||0)));this.counterGain=Math.max(0,Math.min(1,Number(m.counterGain)||0));return;}
   if(m.type==='sceneBank'){this.sceneBanks.delete(m.scene);this.sceneBanks.set(m.scene,m);while(this.sceneBanks.size>3){const k=[...this.sceneBanks.keys()].find(k=>k!==this.scene&&k!==m.scene);if(k===undefined)break;this.sceneBanks.delete(k);}this.port.postMessage({type:'prepared',id:m.id});return;}
   if(m.type==='removeSceneBank'){this.sceneBanks.delete(m.scene);return;}
if(m.type==='bank'){this.banks=m.voices;this.drums=m.drums;this.year=m.year;this.mix=m.mix||[1,1,1,1];this.drive=m.drive||1;this.width=m.width||1;this.wet=m.wet??.2;this.clear();this.prime=true;}if(m.type==='active'){if(m.value&&!this.active)this.prime=true;this.active=!!m.value;}};
 }
 handoff(scene,reset){
  // Outgoing notes become tails with their existing patch treatment. Preserve
  // the stereo delay memory. Do not re-trigger them with the new scene's pitch.
  for(const q of this.voices){if(q&&q.gain>.0001){q.tailGain=q.gain;q.release=1;q.tailDecay=this.lastPhase>0?Math.max(.35,q.treatment?.release||.65):.045;this.tails.push(q);}}
  for(const q of this.hits){if(q&&q.gain>.0001){q.tailGain=q.gain;q.release=1;q.tailDecay=.24;this.tails.push(q);}}
  if(this.tails.length>48)this.tails.splice(0,this.tails.length-48);
  this.voices.fill(null);this.hits.fill(null);
  const m=this.sceneBanks.get(scene);this.scene=scene;this.planReady=!!m;
  this.banks=m?.voices||null;this.drums=m?.drums||null;this.orchestra=m?.orchestra||[];this.sectionGain=.90/(1+.055*this.orchestra.filter(Boolean).length);this.orchestraTreatments=m?.orchestraTreatments||[];this.counterBank=m?.counter||m?.voices?.[2]||null;
  if(m){this.year=m.year;this.mix=m.mix;this.drive=m.drive;this.width=m.width;this.wet=m.wet;this.treatments=m.treatments||[];}
  this.prime=true;
  this.port.postMessage({type:'cue',scene,progress:this.lastPhase,ready:!!m});
 }
 clear(){this.voices.fill(null);this.hits.fill(null);this.tails=[];this.dl.fill(0);this.dr.fill(0);this.lowL=0;this.lowR=0;for(const b of this.room)b.fill(0);this.roomIndex.fill(0);}
 closest(bank,hz,treatment,pan){if(!bank||!bank.samples.length||!(hz>0))return null;const n=69+12*Math.log2(hz/440);let sample=bank.samples[0];for(const s of bank.samples)if(Math.abs(s.root-n)<Math.abs(sample.root-n))sample=s;return {s:sample,pos:0,step:Math.pow(2,(n-sample.root)/12)*sample.rate/sampleRate,gain:0,vel:1,release:1,treatment,pan,lp:0,filterCoef:1-Math.exp(-6.2831853*Math.min(treatment?.cutoff||18000,sampleRate*.46)/sampleRate)};}
 replace(slots,index,v){const old=slots[index];if(old){old.release=1;old.tailGain=old.gain??0;old.tailDecay=.035;this.tails.push(old);if(this.tails.length>48)this.tails.shift();}slots[index]=v;}
 read(v){
  if(!v)return 0;const s=v.s,l=s.l;let p=v.pos;
  if(p>=l.length-1){if(s.loop&&s.end>s.start+2)p=s.start+(p-s.end)%(s.end-s.start);else return 0;}
  const k=Math.floor(p),f=p-k;let y=l[k]+(l[k+1]-l[k])*f;
  if(s.r)y=(y+s.r[k]+(s.r[k+1]-s.r[k])*f)*.5;
  if(s.loop){const cross=Math.min(2048,Math.floor((s.end-s.start)*.12));if(cross>2&&p>s.end-cross&&p<s.end){const q=s.start+(p-(s.end-cross)),j=Math.floor(q),a=q-j;let z=l[j]+(l[j+1]-l[j])*a;if(s.r)z=(z+s.r[j]+(s.r[j+1]-s.r[j])*a)*.5;const t=(p-(s.end-cross))/cross;y=y*(1-t)+z*t;}p+=v.step;if(p>=s.end)p=s.start+cross+(p-s.end);}
  else p+=v.step;
  v.pos=p;return Number.isFinite(y)?y:0;
 }
 process(inputs,outputs){
  const a=inputs[0]||[],o=outputs[0];if(!o||!o.length)return true;const L=o[0],R=o[1]||L,n=L.length;
  if(a.length<32){for(let i=0;i<n;i++){L[i]=a[0]?.[i]||0;R[i]=a[1]?.[i]||0;}return true;}
  const g=(c,i)=>a[c]?.[i]||0;
  const panning=[0,.24,-.12,.35,-.42,-.15,.15,.42],fch=[2,4,6,8,10,11,12,13],gch=[3,5,7,9,14,14,14,14],weights=[.52,.34,.52,.24,.55,.55,.55,.55];
  const extraWeights=[.24,.30,.19,.24,.20,.22,.20,.26,.18,.27],extraAmp=new Float32Array(10),extraMidi=new Uint8Array(10),extraTrig=new Uint8Array(10);
  for(let i=0;i<n;i++){
   const legacyL=g(0,i),legacyR=g(1,i),master=Math.max(0,g(22,i)),mask=Math.round(g(23,i)*64);
   const scene=Math.max(0,Math.min(7,Math.round(g(24,i)*8)-1)),phase=g(25,i);
   this.lastPhase=phase;this.lastRoster=Math.round(g(31,i)*1024);
   if(scene!==this.scene||(mask&32))this.handoff(scene,!!(mask&32));
   if(++this.report>=sampleRate*.2){this.report=0;this.port.postMessage({type:'cue',scene,progress:phase,ready:this.planReady,roster:this.lastRoster,live:this.liveMask});}
   const banks=this.banks,old=this.year<1983,late=this.year>=1987;
   if(banks&&(this.active||this.blend>.001)){
    for(let v=0;v<8;v++){
     const slot=v<3?v:v===3?2:3,bank=v===3?this.counterBank:banks[slot],bit=v<4?1<<v:16;
     const hz=g(fch[v],i)*2048,amp=Math.max(0,g(gch[v],i));
     if((mask&bit)||((this.prime||!this.voices[v])&&amp>.004&&hz>0)){
      // Do not create absent voices; a muted channel still receives events for later unmute.
      if(bank&&hz>0){const voice=this.closest(bank,hz,this.treatments[slot],panning[v]*this.width+(this.treatments[slot]?.pan||0));if(voice)this.replace(this.voices,v,voice);}
     }
    }
    // Every pair is an exact 24-bit integer in a float32 sample.
    for(let pair=0;pair<5;pair++){
     const packed=Math.round(g(26+pair,i)*16777216);
     for(let j=0;j<2;j++){const role=pair*2+j,token=j===0?packed%4096:Math.floor(packed/4096);
      extraMidi[role]=token%128;extraAmp[role]=Math.floor(token/128)%16/15;extraTrig[role]=token>=2048?1:0;
      const v=8+role,bank=this.orchestra[role],t=this.orchestraTreatments[role];
      if(bank&&(extraTrig[role]||(!this.voices[v]&&extraAmp[role]>.01))){
       const hz=440*Math.pow(2,(extraMidi[role]-69)/12),voice=this.closest(bank,hz,t,t?.pan||0);
       if(voice){voice.role=role;this.replace(this.voices,v,voice);}
      }
     }
    }
    for(let k=0;k<5;k++){const velocity=g(15+k,i);if(velocity>.001&&this.drums){if(k===2&&g(18,i)<=.001)this.replace(this.hits,3,null);const s=this.drums.samples[k];this.replace(this.hits,k,{s,pos:0,step:s.rate/sampleRate,vel:velocity,gain:velocity,release:1});}}
   }
   this.prime=false;
   let l=0,r=0,sendL=0,sendR=0;
   if(banks&&(this.active||this.blend>.001)){
    for(let v=0;v<8;v++){const q=this.voices[v];if(!q)continue;let amp=Math.max(0,g(gch[v],i))*weights[v]*this.mix[v<3?v:v===3?2:3];if(v===1&&g(3,i)<.04)amp*=1.12;if(v===3)amp*=this.counterGain;const t=q.treatment||{attack:.02,cutoff:18000,wet:.15};
     const rate=amp>q.gain?1/Math.max(.004,t.attack):100;
     q.gain+=(amp-q.gain)*Math.min(1,rate/sampleRate);
     const raw=this.read(q),coef=q.filterCoef;
     q.lp+=(raw-q.lp)*coef;
     const y=q.lp*q.gain,pan=Math.max(-.95,Math.min(.95,q.pan||0)),yl=y*(1-pan*.65),yr=y*(1+pan*.65);
     l+=yl;r+=yr;sendL+=yl*t.wet;sendR+=yr*t.wet;}
    this.liveMask=0;
    let extraL=0,extraR=0,extraSendL=0,extraSendR=0;
    for(let role=0;role<10;role++){
     const q=this.voices[8+role];if(!q)continue;
     const t=q.treatment||{attack:.025,wet:.15};
     const amp=extraAmp[role]*extraWeights[role]*this.orchestraMix[role];
     const rate=amp>q.gain?1/Math.max(.004,t.attack):25;
     q.gain+=(amp-q.gain)*Math.min(1,rate/sampleRate);
     if(q.gain>.006&&extraAmp[role]>.01)this.liveMask|=1<<role;
     const raw=this.read(q);q.lp+=(raw-q.lp)*q.filterCoef;
     const y=q.lp*q.gain,pan=Math.max(-.95,Math.min(.95,q.pan||0)),yl=y*(1-pan*.65),yr=y*(1+pan*.65);
     extraL+=yl;extraR+=yr;extraSendL+=yl*t.wet;extraSendR+=yr*t.wet;
    }
    // Keep the original score forward; normalize only the additional section.
    const sectionGain=this.sectionGain;
    l+=extraL*sectionGain;r+=extraR*sectionGain;sendL+=extraSendL*sectionGain;sendR+=extraSendR*sectionGain;
    const da=Math.max(0,g(20,i)),dw=[.61,.48,.24,.24,.40];
    for(let k=0;k<5;k++){const q=this.hits[k];if(!q)continue;q.gain=q.vel*da*dw[k];const y=this.read(q)*q.gain;l+=y*(k===2?.8:1);r+=y*(k===3?.8:1);if(q.pos>=q.s.l.length-1)this.hits[k]=null;}
    for(let t=this.tails.length-1;t>=0;t--){
     const q=this.tails[t];q.release*=Math.exp(-1/(sampleRate*(q.tailDecay||.035)));
     const raw=this.read(q),color=q.treatment;let y=raw;
     if(color){q.lp+=(raw-q.lp)*q.filterCoef;y=q.lp;}
     y*=q.tailGain*q.release*(q.role===undefined?1:this.orchestraMix[q.role]);const pan=q.pan||0,yl=y*(1-pan*.65),yr=y*(1+pan*.65);
     l+=yl;r+=yr;sendL+=yl*(color?.wet||.1);sendR+=yr*(color?.wet||.1);
     if(q.release<.003||q.pos>=q.s.l.length-1&&!q.s.loop)this.tails.splice(t,1);
    }
    const fx=g(21,i);l+=fx*.75;r+=fx*.7;
    // Production character: tape-era bandwidth and saturation, increasingly wide digital space.
    const size=this.dl.length,delay1=Math.floor(sampleRate*(old?.116:late?.173:.141)),delay2=Math.floor(sampleRate*(old?.183:late?.267:.219));
    const eL=this.dl[(this.di-delay1+size)%size],eR=this.dr[(this.di-delay2+size)%size];this.dl[this.di]=sendL+l*this.wet*.3+eR*.38;this.dr[this.di]=sendR+r*this.wet*.3+eL*.38;this.di=(this.di+1)%size;
    l+=eR*(old?.66:late?1.1:.85);r+=eL*(old?.66:late?1.1:.85);
    // Four short feedback combs give each instrument its own diffuse
    // room send, rather than only repeating a long stereo echo.
    let roomL=0,roomR=0;
    for(let j=0;j<4;j++){
      const buf=this.room[j],idx=this.roomIndex[j],z=buf[idx];
      buf[idx]=(j%2===0?sendL:sendR)*.55+z*(.72-j*.025);
      this.roomIndex[j]=(idx+1)%buf.length;
      if(j%2===0){roomL+=z;roomR+=z*.22;}else{roomR+=z;roomL+=z*.22;}
    }
    l+=roomL*.35;r+=roomR*.35;
    const hz=old?6800:late?15000:10000,coef=Math.min(1,6.2831853*hz/sampleRate);this.lowL+=(l-this.lowL)*coef;this.lowR+=(r-this.lowR)*coef;
    const drive=(old?1.32:late?1.04:1.16)*this.drive;
    l=Math.tanh(this.lowL*drive)*master;r=Math.tanh(this.lowR*drive)*master;
   }
   this.blend+=((this.active&&banks?1:0)-this.blend)*Math.min(1,50/sampleRate);
   L[i]=legacyL*(1-this.blend)+l*this.blend;R[i]=legacyR*(1-this.blend)+r*this.blend;
  }
  return true;
 }
}
registerProcessor('bmm-vintage-studio',BMMVintageStudio);
