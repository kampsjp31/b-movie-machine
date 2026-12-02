/* Sample-accurate 24-channel RNBO bridge. Channels 1-2 are legacy fallback. */
class BMMVintageStudio extends AudioWorkletProcessor {
 constructor(){
  super();this.banks=null;this.drums=null;this.year=1984;this.active=false;this.mix=[1,1,1,1];this.drive=1;this.width=1;this.wet=.2;this.blend=0;this.prime=false;this.voices=Array.from({length:8},()=>null);this.hits=Array.from({length:5},()=>null);this.tails=[];this.dl=new Float32Array(Math.ceil(sampleRate*.51));this.dr=new Float32Array(this.dl.length);this.di=0;this.lowL=0;this.lowR=0;this.gate=0;
  this.port.onmessage=({data:m})=>{if(m.type==='bank'){this.banks=m.voices;this.drums=m.drums;this.year=m.year;this.mix=m.mix||[1,1,1,1];this.drive=m.drive||1;this.width=m.width||1;this.wet=m.wet??.2;this.clear();this.prime=true;}if(m.type==='active'){if(m.value&&!this.active)this.prime=true;this.active=!!m.value;}};
 }
 clear(){this.voices.fill(null);this.hits.fill(null);this.tails=[];this.dl.fill(0);this.dr.fill(0);this.lowL=0;this.lowR=0;}
 closest(bank,hz){if(!bank||!bank.samples.length||!(hz>0))return null;const n=69+12*Math.log2(hz/440);let sample=bank.samples[0];for(const s of bank.samples)if(Math.abs(s.root-n)<Math.abs(sample.root-n))sample=s;return {s:sample,pos:0,step:Math.pow(2,(n-sample.root)/12)*sample.rate/sampleRate,gain:0,vel:1,release:1};}
 replace(slots,index,v){const old=slots[index];if(old){old.release=1;old.tailGain=old.gain||old.vel||0;this.tails.push(old);if(this.tails.length>24)this.tails.shift();}slots[index]=v;}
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
  if(a.length<24){for(let i=0;i<n;i++){L[i]=a[0]?.[i]||0;R[i]=a[1]?.[i]||0;}return true;}
  const g=(c,i)=>a[c]?.[i]||0, old=this.year<1983,late=this.year>=1987;
  const panning=[0,.24,-.12,.35,-.42,-.15,.15,.42],fch=[2,4,6,8,10,11,12,13],gch=[3,5,7,9,14,14,14,14],weights=[.52,.34,.52,.24,.55,.55,.55,.55];
  const banks=this.banks;
  for(let i=0;i<n;i++){
   const legacyL=g(0,i),legacyR=g(1,i),master=Math.max(0,g(22,i)),mask=Math.round(g(23,i)*64);
   if(mask&32)this.clear();
   if(banks&&(this.active||this.blend>.001)){
    for(let v=0;v<8;v++){
     const slot=v<3?v:v===3?2:3,bank=banks[slot],bit=v<4?1<<v:16;
     const hz=g(fch[v],i)*2048,amp=Math.max(0,g(gch[v],i));
     if((mask&bit)||((this.prime||!this.voices[v])&&amp>.004&&hz>0)){
      // Do not create absent voices; a muted channel still receives events for later unmute.
      if(bank&&hz>0){const voice=this.closest(bank,hz);if(voice)this.replace(this.voices,v,voice);}
     }
    }
    for(let k=0;k<5;k++){const velocity=g(15+k,i);if(velocity>.001&&this.drums){if(k===2&&g(18,i)<=.001)this.replace(this.hits,3,null);const s=this.drums.samples[k];this.replace(this.hits,k,{s,pos:0,step:s.rate/sampleRate,vel:velocity,gain:velocity,release:1});}}
   }
   this.prime=false;
   let l=0,r=0;
   if(banks&&(this.active||this.blend>.001)){
    for(let v=0;v<8;v++){const q=this.voices[v];if(!q)continue;let amp=Math.max(0,g(gch[v],i))*weights[v]*this.mix[v<3?v:v===3?2:3];if(v===1&&g(3,i)<.04)amp*=1.12;q.gain+=(amp-q.gain)*Math.min(1,180/sampleRate);const y=this.read(q)*q.gain;const pan=panning[v]*this.width;l+=y*(1-pan*.65);r+=y*(1+pan*.65);}
    const da=Math.max(0,g(20,i)),dw=[.61,.48,.24,.24,.40];
    for(let k=0;k<5;k++){const q=this.hits[k];if(!q)continue;const y=this.read(q)*q.vel*da*dw[k];l+=y*(k===2?.8:1);r+=y*(k===3?.8:1);if(q.pos>=q.s.l.length-1)this.hits[k]=null;}
    for(let t=this.tails.length-1;t>=0;t--){const q=this.tails[t];q.release*=1-Math.min(.9,700/sampleRate);const y=this.read(q)*q.tailGain*q.release*.3;l+=y;r+=y;if(q.release<.001||q.pos>=q.s.l.length-1&&!q.s.loop)this.tails.splice(t,1);}
    const fx=g(21,i);l+=fx*.75;r+=fx*.7;
    // Production character: tape-era bandwidth and saturation, increasingly wide digital space.
    const size=this.dl.length,delay1=Math.floor(sampleRate*(old?.116:late?.173:.141)),delay2=Math.floor(sampleRate*(old?.183:late?.267:.219));
    const eL=this.dl[(this.di-delay1+size)%size],eR=this.dr[(this.di-delay2+size)%size];this.dl[this.di]=l+eR*.26;this.dr[this.di]=r+eL*.26;this.di=(this.di+1)%size;
    l+=eR*this.wet*(old?.8:late?1.2:1);r+=eL*this.wet*(old?.8:late?1.2:1);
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
