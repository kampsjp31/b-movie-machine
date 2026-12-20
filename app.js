'use strict';
const scenes=[['Opening credits','The story begins.'],['Car chase','The city streets are no longer safe.'],['Alien encounter','Something is out there.'],['Love scene','An unexpected connection.'],['Final battle','There is no turning back.'],['End credits','The survivors disappear into the night.'],['Suspense','A low pedal, insistent pulse and distant impacts.'],['Hero arrives','Someone has come to save the day.']];
const base=[['tension','Tension',.65,'Relaxed / unstable'],['danger','Danger',.4,'Calm / urgent'],['cheese','Cheesiness',.2,'Serious / straight to VHS'],['complexity','Complexity',.55,'Simple / intricate'],['darkness','Darkness',.55,'Bright / ominous'],['volume','Master volume',.65,'Output level']];
const director=[['development','Musical development',.78,'Static / evolving'],['harmony','Harmonic adventure',.62,'Tonal / experimental'],['scale','Cinematic scale',.7,'Intimate / epic'],['rhythm','Rhythmic emphasis',.45,'Ambient / driving'],['dynamics','Dynamic range',.8,'Even / dramatic'],['theme','Thematic presence',.65,'Abstract / melodic'],['space','Spatial depth',.72,'Dry / immersive']];
const dna=[["tonality","Tonality",0.75,"Chromatic / tonal"],["movement","Harmonic movement",0.5,"Long drones / frequent changes"],["organization","Rhythmic organization",0.65,"Free time / regular meter"],["melody","Melodic character",0.7,"Angular / lyrical"],["repetition","Repetition",0.4,"Evolving / recurring motifs"],["orchestration","Orchestration",0.7,"Sparse / layered"],["synthetic","Instrument character",0.65,"Rounded / electronic"],["experimental","Experimentalism",0.3,"Familiar / microtonal and inharmonic"],["production","Production aesthetic",0.5,"Analog / digital"]];
const mixer=[['mixbass','Bass',.8],['mixarp','Ostinato',.75],['mixlead','Themes',.8],['mixpad','Pads & drone',.85],['mixdrums','Percussion',.75],['mixfx','Brass & hits',.75]];
const orchestraMixer=[["mixcounter","Countermelody",0.8],["mixorch0","Melodic harmony",0.85],["mixorch1","Sub-bass",0.85],["mixorch2","Arpeggiator B",0.85],["mixorch3","Chord accompaniment",0.85],["mixorch4","High strings / pad",0.85],["mixorch5","Low strings / pad",0.85],["mixorch6","Rhythmic synth",0.85],["mixorch7","Brass accents",0.85],["mixorch8","Mallet percussion",0.85],["mixorch9","Auxiliary percussion",0.85]];
const values={play:0,scene:0,era:1984,seed:84,transition:12};for(const [k,,v] of [...base,...director,...dna,...mixer,...orchestraMixer])values[k]=v;
const $=id=>document.getElementById(id);let studio=null,studioPlan=null,cuePlan=null,requestSerial=0,pendingCue=false,activeScene=0,ctx,device,analyser,recordDest,recorder,loading=false,patcher,available=new Set(),started=0,autoStart=0,autoIndex=-1,playing=false;const muted=new Set(),solo=new Set();
const required=['play','scene','era','seed',...base.map(x=>x[0])],extended=[...director,...dna,...mixer].map(x=>x[0]);
const filmGenres=['Science fiction','Supernatural horror','Action thriller','Romantic drama','Fantasy adventure','Teen comedy'];
const pitchModes=['Natural minor','Major','Phrygian','Lydian','Altered seven-note','Dorian'];
const sounds=['Harmonic analog','FM','Pulse width','Ring modulation','Rounded additive','Metallic hybrid'];
const models=['Analog bass','FM electric piano','Pulse synth','Organ','Plucked strings','Metallic bells','Bowed texture','Brass synth','Mallets','Distorted guitar-style','String machine','Breathy flute-style','Resonant plucked string','Reed-like','Digital stepped synth','Inharmonic metallic'];
const kits=['808-inspired','909-inspired','Digital gated','Deep electronic'];
function hasRole(mask,role){return !(role===0&&mask===6||role===1&&[4,7].includes(mask)||role===2&&[2,5].includes(mask)||role===3&&[1,5].includes(mask)||role===4&&[3,4,6].includes(mask));}
function isV14(){return (patcher?.desc?.meta?.filename||'').includes('v0.14')&&patcher?.desc?.numOutputChannels===32&&available.has('transition');}
function isV13(){return isV14()||(patcher?.desc?.meta?.filename||'').includes('v0.13')&&patcher?.desc?.numOutputChannels===32&&available.has('transition');}
function isV12(){return isV13()||((patcher?.desc?.meta?.filename||'').includes('v0.12')&&patcher?.desc?.numOutputChannels===32&&available.has('transition'));}
function isV11(){return isV12()||((patcher?.desc?.meta?.filename||'').includes('v0.11')&&patcher?.desc?.numOutputChannels===32&&available.has('transition'));}
function isV10(){return isV11()||((patcher?.desc?.meta?.filename||'').includes('v0.10')&&patcher?.desc?.numOutputChannels===26&&available.has('transition'));}
function isV9(){return isV10()||((patcher?.desc?.meta?.filename||'').includes('v0.9')&&patcher?.desc?.numOutputChannels===24);}
function isV8(){return isV9()||((patcher?.desc?.meta?.filename||'').includes('v0.8')&&patcher?.desc?.numOutputChannels===24);}
function isV7(){return isV8()||(patcher?.desc?.meta?.filename||'').includes('v0.7');}
function isV6(){return isV7()||(patcher?.desc?.meta?.filename||'').includes('v0.6');}
function isV5(){return isV6()||(patcher?.desc?.meta?.filename||'').includes('v0.5');}
const styles=["Analog motorik","New wave / synth-pop","Electro-funk","Cinematic fanfare","Minimal horror","Ambient sci-fi","Industrial action","Jazz-influenced drama"],families=["Functional/modal","Chromatic mediants","Pedal / suspended","Descending bass","Cycle of fifths","12-bar blues","Parallel planing","Diminished thriller"],paces=["Slow (4 bars)","Broad (2 bars)","Moderate (1 bar)","Quick (2 beats)","Rapid (1 beat)"];
const keys=['C','C♯','D','E♭','E','F','F♯','G','A♭','A','B♭','B'];
function mod(n,m){return n-Math.floor(n/m)*m;}
function gene(s,i){let z=mod(s*73+i*7919+1543,65521);z=mod(z*127+31*mod(z,251)+17,65521);z=mod(z*113+19*mod(z,127)+23,65521);return z/65521;}
const forms=['Intro · A · B · A · Coda (32 bars)','Intro · A · B · A · C · B · A · Coda (40 bars)','Intro · A · B · A · C · A · B · A · Coda (36 bars)','Intro · A · B · C · Coda (32 bars)'];
function cueFamily(n,sc,hf){const q=Math.floor(gene(n*3+sc*517,350+sc)*4);const groups={1:[2,3,6,0],2:[6,7,1,2],3:[0,3,4,1],4:[7,1,3,6],6:[2,7,6,3],7:[0,4,1,3]};return groups[sc]?groups[sc][q]:hf;}
function cuePace(n,sc,hp){let p=Math.max(0,Math.min(4,hp+Math.floor(gene(n+sc*517,356)*3)-1));if(sc===2||sc===6)p=Math.max(0,p-1);if(sc===1||sc===4)p=Math.min(4,p+1);return p;}
const titleA=['Neon','Midnight','Silent','Electric','Crimson','Phantom','Dark','Broken','Solar','Forbidden','Last','Crystal','Shadow','Terminal','Fever','Chrome'];
const titleB=['Invasion','Horizon','Protocol','Dreams','Signal','Empire','Escape','Contact','Mirage','Vengeance','Frequency','Descent','Ritual','Runaway','Hearts','Transmission'];
function filmProfile(){
 const n=values.seed, year=values.era, kind=Math.floor(gene(n,1)*6),mode=Math.floor(gene(n,2)*6),key=mod(43+Math.floor(gene(n,3)*12),12);
 $('filmTitle').textContent=titleA[Math.floor(gene(n,14)*titleA.length)]+' '+titleB[Math.floor(gene(n,15)*titleB.length)];
 $('filmGenre').textContent=filmGenres[kind]+' · '+year+' · Film '+String(n).padStart(4,'0');
 $('filmPitch').textContent=keys[key]+' '+pitchModes[mode];
 $('filmMeter').textContent=gene(n,4)>.7?'3/4 base':'4/4 base';
 $('filmBass').textContent=sounds[Math.floor(gene(n,5)*6)];
 $('filmLead').textContent=sounds[Math.floor(gene(n,6)*6)];
 $('filmPad').textContent=sounds[Math.floor(gene(n,8)*6)];
 const modern=isV5(), v6=isV6(), st=Math.floor(gene(n*7+113,130)*8), hf=Math.floor(gene(n*11+97,140)*8), hp=Math.floor(gene(n*13+41,141)*5);
 const mask=Math.floor(gene(n,110)*8);
 let bm=Math.floor(gene(n,112)*5),lm=Math.floor(gene(n,113)*(v6?16:12)),am=Math.floor(gene(n,114)*(v6?16:12)),cm=Math.floor(gene(n,115)*(v6?16:12));
 if(kind===4){lm=6+Math.floor(gene(n,113)*2);cm=10;}if(kind===3){lm=1;cm=1;}if(kind===5){bm=4;cm=3;}if(kind===1&&cm===10)cm=8;
 if(v6){
const palette=[[2,0,2,10],[0,1,14,7],[4,13,12,3],[0,7,12,10],[bm,15,5,8],[bm,11,5,10],[2,9,15,9],[4,1,12,1]][st];[bm,lm,am,cm]=palette;
if(gene(n,132)>.72)lm=Math.floor(gene(n,133)*16);if(gene(n,134)>.78)cm=Math.floor(gene(n,135)*16);
}
$('filmStyle').textContent=v6?styles[st]:'Previous score engine';
const sc=values.scene,v7=isV7(),cf=v7?cueFamily(n,sc,hf):hf,cp=v7?cuePace(n,sc,hp):hp;
$('filmHarmony').textContent=v6?(values.harmony<.2?families[0]:values.harmony>.85&&values.tension>.7?families[7]:families[cf]):'Seeded chord cycle';
$('filmPace').textContent=v6?paces[cp]:'Bar-based';
$('filmForm').textContent=v7?forms[Math.floor(gene(n*17+83+((sc===0||sc===5)?0:sc*149),351)*4)]:'Previous arrangement engine';
$('filmTheme').textContent=v7?(sc===2||sc===6?'Free-time gestures':hasRole(mask,2)?'Foreground theme':'Ostinato carries theme'):'Seeded motifs';
if(isV9()&&(sc===2||sc===3)){
 const color=Math.floor(gene(n*23+sc*131,501)*4);
 if(sc===3){
  $('filmHarmony').textContent=['Major / add9 ballad','Minor / bittersweet ballad','Major / lyrical waltz','Minor / dramatic ballad'][color];
  $('filmPace').textContent=values.movement<.06?'Long sustain':values.movement<.24?'2 bars per chord':values.movement>.78?'Half-bar changes':'1 bar per chord';
  $('filmForm').textContent=forms[gene(n,504)>.7?2:0];
  $('filmTheme').textContent=hasRole(mask,2)?'Lyrical eight-bar melody':'Ostinato carries lyrical melody';
 }else{
  $('filmHarmony').textContent='Suspended → chromatic tension → open resolution';
  $('filmPace').textContent=values.movement<.22?'4 bars per chord':values.movement>.94?'Half-bar changes':values.movement>.72?'1 bar per chord':'2 bars; faster in tension section';
  $('filmForm').textContent='Signal (4) · Contact (8) · Tension (8) · Discovery (8) · Departure (4)';
  $('filmTheme').textContent='Recurring three-tone contact motif';
 }
}
if(isV12()){
 const ts=sc===5?0:sc, tonal=[0,1,4,5,7].includes(sc)&&(values.tonality>.86||(values.tonality>.55&&gene(n+ts*193,1232)>.28));
 if(tonal){
  const variant=Math.floor(gene(n*17+39,1230)*4);
  $('filmHarmony').textContent=['Tonal · I–vi–IV–V','Tonal · I–IV–vi–V','Tonal · modal descent','Tonal · predominant–dominant'][variant];
  $('filmPace').textContent=values.movement<=.06?'Long sustain':values.movement>=.96?'Fast harmonic motion':values.movement<.28||sc===1&&values.movement<.65?'2 bars per chord':values.movement>.78?'Half-bar changes':'1 bar per chord';
  $('filmTheme').textContent='Repeated four-bar phrase · chord-tone arrivals';
 }
 if(sc===6){
  const kind=Math.floor(gene(n*29+211,1220)*4);
  $('filmHarmony').textContent=['Pedal drone / suspended minor ninth','Pedal ostinato / minor ninths','Pedal / semitone and tritone clusters','Heartbeat / diminished chords'][kind];
  $('filmPace').textContent=values.movement<.06?'Long sustain':values.movement<.25?'4 bars per chord':'2–4 bars; faster during build';
  $('filmForm').textContent='Watch (4) · Approach (8) · Escalation (8) · Aftershock (8) · Unresolved (4)';
  $('filmTheme').textContent=['Slow-breathing drone','Repeating low sequencer','Uneven chromatic pulse','Heartbeat / sparse impact'][kind];
 }
}
if(isV13()){
 const hook=Math.floor(gene(n*19+73,1301)*4);
 const hookName=['Rising fanfare','Repeated-note anthem','Stepwise answer','Leaping call'][hook];
 if(sc===0){
  $('filmTheme').textContent=hookName+' · shared film theme in A section';
  $('filmPace').textContent='Theme section: one chord per bar; other sections vary';
 }
 if(sc===4){
  const k=Math.floor(gene(n*31+131,1303)*3);
  $('filmHarmony').textContent=['Minor / chromatic tension','Minor / mediant contrast','Minor / tritone pressure'][k]+' → major victory';
  $('filmPace').textContent=values.movement<.22?'2 bars per chord; final cadence in bars':values.movement>.76?'Faster changes in escalation and rally':'Bar-based; sustained dominant before victory';
  $('filmForm').textContent='Challenge (4) · Conflict (8) · Escalation (8) · Rally (8) · Victory (4)';
  $('filmTheme').textContent=['3+3+4+3+3 accent drive','Asymmetric action / dramatic calls','Syncopated heroic drive'][k];
 }
 if(sc===5){
  $('filmHarmony').textContent='Major-key reprise · '+['I–IV–vi–V','I–V–vi–IV','I–vi–IV–V','I–IV–ii–V'][hook];
  $('filmPace').textContent='One chord per bar · IV–V–I final cadence';
  $('filmForm').textContent='Welcome (4) · Main theme (8) · Contrast (8) · Triumphant reprise (8) · Finale (4)';
  $('filmTheme').textContent=hookName+' · opening-title theme returns';
 }
 if(isV14()){
  const cell=['Rising stepwise','Repeated note','Falling stepwise','Rising triad'][hook];
  if(sc===0||sc===5){
   const major=sc===5||mode===1||mode===3;
   $('filmPitch').textContent=keys[key]+(major?' major':' minor');
   $('filmHarmony').textContent=major?'I–IV–vi–V · I–IV–V–I':'i–iv–VI–V · i–iv–V–i';
   $('filmPace').textContent='One chord per bar';
   $('filmMeter').textContent=sc===5||values.organization>.92?'4/4':gene(n,4)>.7?'3/4':'4/4';
   $('filmForm').textContent='Theme (8) · Contrast (8) · Reprise (8) · Break (4) · Coda (4)';
   $('filmTheme').textContent=cell+(sc===5?' · major-key reprise':' · eight-bar theme');
  }
  if([1,4,7].includes(sc))$('filmTheme').textContent=cell+' · three-note title motif';
 }
}
if(modern){$('filmBass').textContent=hasRole(mask,0)?models[bm]:'Absent';$('filmLead').textContent=hasRole(mask,2)?models[lm]:'Absent';$('filmPad').textContent=hasRole(mask,3)?models[cm]:'Absent';}
 $('filmArp').textContent=modern?(hasRole(mask,1)?models[am]:'Absent'):'Seeded synth';
 $('filmKit').textContent=modern?(hasRole(mask,4)?kits[Math.floor(gene(n,111)*4)]:'No drum kit'):'Original electronic kit';
 if(isV8()&&window.BMMStudio){
   studioPlan=BMMStudio.select(n,year,mask,st,[bm,am,lm,cm]);
   cuePlan=isV10()?BMMStudio.arrangeScene(studioPlan,n,sc):studioPlan;
   if(isV11())cuePlan=BMMStudio.orchestraPlan(studioPlan,cuePlan,n);
   if($('studioMode').value==='vintage'){
    $('filmBass').textContent=cuePlan.labels[0];$('filmArp').textContent=cuePlan.labels[1];$('filmLead').textContent=cuePlan.labels[2];$('filmPad').textContent=cuePlan.labels[3];$('filmKit').textContent=cuePlan.kitLabel;
   }
   $('studioPalette').textContent=studioPlan.profile+' · '+studioPlan.era+' · '+studioPlan.kitLabel+(isV10()?' · '+cuePlan.cueName+' arrangement':'');
   if(isV10())$('studioCollection').textContent='Film collection: '+[...new Set([...cuePlan.collection.flat(),...(cuePlan.orchestraIds||[]).filter(Boolean),...(cuePlan.counterId?[cuePlan.counterId]:[])])].map(id=>BMMStudio.bank[id].label).join(' · ');
   if(isV11()){
    const core=studioPlan.ids.filter(Boolean).length+(studioPlan.kit?1:0)+(studioPlan.ids[2]?1:0)+1;
    const additional=cuePlan.orchestraIds.filter(Boolean).length;
    $('orchestraSummary').textContent=(core+additional)+' available layers · '+additional+' added parts · '+studioPlan.profile;
    $('orchestraCounterLabel').textContent=cuePlan.counterLabel;
    for(let i=0;i<10;i++)$('orchestraLabel'+i).textContent=cuePlan.orchestraLabels[i]+(cuePlan.orchestraIds[i]?' · '+cuePlan.orchestraTreatments[i].label:'');
   }
   else $('studioCollection').textContent='';
 }else $('studioPalette').textContent='Install v0.8 RNBO export to unlock';
 $('filmProduction').textContent=year<=1980?'Tape / analog':year<=1983?'Early digital / analog':year<=1986?'FM / digital hybrid':'Late digital hybrid';
}

const controlDescriptions={"tension":["Stable","Cluster chords, dissonant melodic neighbors, tremulous textures"],"danger":["Sparse attacks","Extra bass and arp attacks, drum accents and fills, shorter lead notes; modest tempo change"],"cheese":["Restrained","Obvious triad/arpeggio hooks and exaggerated pitch wobble"],"complexity":["Simple rhythms","Additional counterpoint and cross-rhythms; odd meters in action cues"],"darkness":["Bright tone","Much darker low-pass filtering"],"volume":["Silent","Master output"],"harmony":["Diatonic functional","Seeded chromatic grammar; extreme settings with high tension favor diminished harmony"],"movement":["Up to 8 bars per chord","As fast as an eighth note; changes apply at the next musical tick"],"development":["Static","Contrasting eight-bar arrangement sections and dynamic arcs"],"rhythm":["Minimal percussion","Driving rhythmic attacks"],"organization":["Loose timing","Regular meter and less swing"],"melody":["Angular fragments","Lyrical phrasing"],"repetition":["Mutated progressions and motifs","Recurring material"],"orchestration":["Sparse","More active layers within the film ensemble"],"synthetic":["Rounded sounds","Brighter electronic timbres"],"experimental":["Conventional tuning","Microtonal and inharmonic textures"],"production":["Analog tendency","Digital tendency"],"scale":["Intimate","Larger chord and impact sounds"],"dynamics":["Even","Stronger dramatic swells"],"theme":["Abstract","Prominent lead/counterline"],"space":["Dry","More echoes and reverb"]};
const v7Descriptions={development:['Simpler arrangement','Contrasting B/C harmonies, breakdown and return'],theme:['Abstract / sparse','Foreground melodic phrases or the ostinato carrying the theme'],melody:['Short articulated notes','Longer connected notes and more chord-tone targets'],repetition:['Later form cycles mutate','Recurring motifs and progressions; end credits recall opening harmony'],danger:['Sparse attacks','Extra rhythmic attacks and fills, shorter melodic notes; modest tempo change'],movement:['Up to 8 bars per event','As fast as an eighth note; form boundaries can reset harmony']};
const status=$('status');
function parameter(name){return device?.parameters.find(p=>p.id===name||p.name===name||p.id?.split('/').pop()===name);}
function send(k,v){const p=parameter(k);if(p)p.value=v;}
function mixApply(){
 const gain=k=>muted.has(k)||(solo.size&&!solo.has(k))?0:values[k];
 for(const [k] of mixer)send(k,gain(k));
 for(const [k] of [...mixer,...orchestraMixer]){
  const m=$('mute-'+k),s=$('solo-'+k);
  if(m){m.classList.toggle('active',muted.has(k));s.classList.toggle('active',solo.has(k));m.setAttribute('aria-pressed',String(muted.has(k)));s.setAttribute('aria-pressed',String(solo.has(k)));}
 }
 if(isV11()&&studio)studio.setOrchestraMix(Array.from({length:10},(_,i)=>gain('mixorch'+i)),gain('mixcounter'));
}
function set(k,v){
 values[k]=Number(v);
 if(isV10()&&(k==='seed'||k==='era'||k==='scene')){
  update();
  if(device&&playing)requestCue();
  else if(!loading)send(k,values[k]);
  return;
 }
 if(k.startsWith('mix'))mixApply();else send(k,values[k]);
 update();
 if((k==='seed'||k==='era')&&studio&&studioPlan)studio.configure(studioPlan);
}
async function requestCue(){
 const token=++requestSerial,plan=cuePlan,seed=values.seed,era=values.era,scene=values.scene;
 pendingCue=true;$('transitionStatus').textContent='Preparing '+scenes[scene][0]+' · current scene continues';$('transitionProgress').value=0;
 let ok=true;
 if(studio&&plan)ok=await studio.prepare(plan);
 if(token!==requestSerial||!playing)return;
 pendingCue=false;
 send('transition',values.transition);
 send('seed',seed);send('era',era);send('scene',scene);
 $('transitionStatus').textContent=(ok?'Cue ready':'Original stereo fallback')+' · '+(values.transition===0?'Cut to ':'Transition toward ')+scenes[scene][0];
}
function cueTelemetry(m){
 if(!playing)return;
 activeScene=m.scene;
 if(isV11()){
  const roster=m.roster||0,live=m.live||0;
  for(let i=0;i<10;i++)$('orchestraLive'+i).textContent=(live&(1<<i))?'Playing':(roster&(1<<i))?'In arrangement':'Resting';
 }
 const p=Math.max(0,Math.min(1,m.progress||0));
 $('activeCue').textContent='Playing: '+scenes[activeScene][0];
 if(pendingCue)return;
 $('transitionProgress').value=p;
 if(p>0&&p<.5)$('transitionStatus').textContent='Preparing arrival · '+scenes[activeScene][0]+' → '+scenes[values.scene][0];
 else if(p>=.5)$('transitionStatus').textContent='Arriving · '+scenes[activeScene][0];
 else if(activeScene===values.scene)$('transitionStatus').textContent='Scene established'+(m.ready?'':' · original stereo fallback');
 else $('transitionStatus').textContent='Waiting for musical handoff…';
}
function update(){const i=values.scene;$('sceneTitle').textContent=scenes[i][0];$('sceneDesc').textContent=scenes[i][1];$('display').textContent='SCENE '+String(i+1).padStart(2,'0')+' / '+values.era;document.querySelectorAll('[data-scene]').forEach(b=>{const active=Number(b.dataset.scene)===i;b.classList.toggle('active',active);b.setAttribute('aria-pressed',String(active));});for(const [k] of [...base,...director,...dna,...mixer,...orchestraMixer]){if($('v-'+k))$('v-'+k).textContent=Math.round(values[k]*100)+'%';if($(k))$(k).value=values[k];}filmProfile();for(const [k,v] of Object.entries(controlDescriptions)){const el=$('hint-'+k);if(el&&isV6()){const q=isV7()&&v7Descriptions[k]?v7Descriptions[k]:v;el.textContent=q[0]+' → '+q[1];}}$('seed').value=values.seed;$('era').value=values.era;}
function selectScene(i,manual){if(manual&&$('mode').value==='auto'){$('mode').value='manual';modeChanged();}set('scene',i);}
scenes.forEach(([name],i)=>{const b=document.createElement('button');b.className='cue';const n=document.createElement('span');n.textContent='CUE '+String(i+1).padStart(2,'0');b.append(n,document.createTextNode(name));b.dataset.scene=i;b.onclick=()=>selectScene(i,true);$('scenes').append(b);});
function control([k,label,v,hint],parent,ismix=false){const d=document.createElement('div');d.className=ismix?'mix':'control';d.innerHTML='<label for="'+k+'">'+label+' <span id="v-'+k+'"></span></label><input id="'+k+'" type="range" min="0" max="1" step=".01" value="'+v+'">'+(hint?'<small id="hint-'+k+'">'+hint+'</small>':'');if(ismix)d.innerHTML+='<div class="actions"><button id="mute-'+k+'">M</button><button id="solo-'+k+'">S</button></div>';parent.append(d);$(k).oninput=e=>set(k,e.target.value);if(ismix){for(const [prefix,store,desc] of [['mute-',muted,'Mute'],['solo-',solo,'Solo']]){const b=$(prefix+k);b.setAttribute('aria-label',desc+' '+label);b.setAttribute('aria-pressed','false');b.onclick=()=>{store.has(k)?store.delete(k):store.add(k);mixApply();};}}}
base.forEach(x=>control(x,$('controls')));director.forEach(x=>control(x,$('director')));dna.forEach(x=>control(x,$('dna')));mixer.forEach(x=>control(x,$('mixer'),true));
orchestraMixer.forEach((x,i)=>{control(x,$('orchestraMixer'),true);const label=document.createElement('small');label.id=i===0?'orchestraCounterLabel':'orchestraLabel'+(i-1);$('orchestraMixer').lastElementChild.append(label);if(i>0){const live=document.createElement('small');live.id='orchestraLive'+(i-1);$('orchestraMixer').lastElementChild.append(live);}});
const e=document.createElement('div');e.innerHTML='<label for="era">Production year</label><select id="era"></select>';$('controls').append(e);for(let i=1978;i<=1990;i++)$('era').add(new Option(String(i),String(i)));$('era').onchange=x=>set('era',x.target.value);
const s=document.createElement('div');s.innerHTML='<label for="seed">Film seed</label><input id="seed" type="number" min="1" max="9999" step="1">';$('controls').append(s);$('seed').onchange=x=>set('seed',Math.max(1,Math.min(9999,Math.round(Number(x.target.value)||84))));$('new').onclick=()=>{
 const year=1978+Math.floor(Math.random()*13);
 let seed=1+Math.floor(Math.random()*9999);
 if(isV8()&&studioPlan&&window.BMMStudio){
  const old=studioPlan;let best=-Infinity;
  for(let i=0;i<48;i++){
   const n=1+Math.floor(Math.random()*9999),mask=Math.floor(gene(n,110)*8),st=Math.floor(gene(n*7+113,130)*8);
   const p=BMMStudio.select(n,year,mask,st);
   const different=p.ids.filter((x,j)=>x!==old.ids[j]).length;
   const shared=p.ids.filter(x=>x&&old.ids.includes(x)).length;
   const score=different*2-shared*3+(p.profile!==old.profile?10:0)+(p.kit!==old.kit?2:0)+Math.random();
   if(score>best&&n!==values.seed){best=score;seed=n;}
  }
 }
 // Apply both values as one film request, avoiding duplicate sample loads.
 values.era=year;values.seed=seed;update();
 if(isV10()){
  if(device&&playing)requestCue();
  else if(!loading){send('era',year);send('seed',seed);}
 }else{
  send('era',year);send('seed',seed);
  if(studio&&studioPlan)studio.configure(studioPlan);
 }
};$('randomdna').onclick=()=>{for(const [k] of dna)set(k,Math.round(Math.random()*100)/100);};$('resetdna').onclick=()=>{for(const [k,,v] of dna)set(k,v);};
$('resetmix').onclick=()=>{muted.clear();solo.clear();for(const [k,,v] of [...mixer,...orchestraMixer])values[k]=v;mixApply();update();};
function compat(){const ready=dna.every(([k])=>available.has(k));const cinematic=director.every(([k])=>available.has(k));for(const k of extended){$(k).disabled=!available.has(k);if(k.startsWith('mix')){$('mute-'+k).disabled=!available.has(k);$('solo-'+k).disabled=!available.has(k);}}$('resetmix').disabled=!mixer.some(([k])=>available.has(k));$('randomdna').disabled=!ready;$('resetdna').disabled=!ready;$('engine').textContent=ready?(isV14()?'ENGINE · V0.14':isV13()?'ENGINE · V0.13':isV12()?'ENGINE · V0.12':isV11()?'ENGINE · V0.11':isV10()?'ENGINE · V0.10':isV9()?'ENGINE · V0.9':isV8()?'ENGINE · V0.8':isV7()?'ENGINE · V0.7':isV6()?'ENGINE · V0.6':isV5()?'ENGINE · V0.5':'ENGINE · V0.4'):cinematic?'ENGINE · V0.3.1':'ENGINE · LEGACY';$('studioMode').disabled=!isV8();$('transitionMode').disabled=!isV10();$('transitionPanel').hidden=!isV10();$('orchestraPanel').hidden=!isV11();for(const [k] of orchestraMixer){$(k).disabled=!isV11();$('mute-'+k).disabled=!isV11();$('solo-'+k).disabled=!isV11();}$('compat').hidden=ready;$('compat').textContent=ready?'':'The existing engine remains playable. Film DNA controls unlock after the v0.4 RNBO export is installed; the film profile is a preview of the new engine.';}
function loadScript(url){return new Promise((resolve,reject)=>{const t=document.createElement('script');t.src=url;t.onload=resolve;t.onerror=()=>{t.remove();reject(Error('Could not load RNBO runtime.'));};document.head.append(t);});}
async function getPatch(){if(patcher)return patcher;const res=await fetch('./patch.export.json?v=14',{cache:'no-cache'});if(!res.ok)throw Error('RNBO export not available (HTTP '+res.status+').');const p=await res.json();if(!p.desc?.meta?.rnboversion)throw Error('Invalid RNBO export.');available=new Set(p.desc.parameters.map(x=>x.paramId||x.name));const missing=required.filter(k=>!available.has(k));if(missing.length)throw Error('Missing RNBO parameters: '+missing.join(', '));patcher=p;compat();filmProfile();return p;}
for(const k of extended){$(k).disabled=true;if(k.startsWith('mix')){$('mute-'+k).disabled=true;$('solo-'+k).disabled=true;}}$('resetmix').disabled=true;$('randomdna').disabled=true;$('resetdna').disabled=true;
getPatch().then(()=>{if(!loading&&!playing)status.textContent='Ready. Start soundtrack to enable audio.';}).catch(err=>{status.textContent=err.message;});
async function init(){if(device)return;if(!ctx)ctx=new(window.AudioContext||window.webkitAudioContext)();await ctx.resume();const p=await getPatch();if(!window.RNBO)await loadScript('https://cdn.cycling74.com/rnbo/'+encodeURIComponent(p.desc.meta.rnboversion)+'/rnbo.min.js');const next=await window.RNBO.createDevice({context:ctx,patcher:p});device=next;const missing=required.filter(k=>!parameter(k));if(missing.length){device=null;throw Error('Device missing parameters: '+missing.join(', '));}analyser=ctx.createAnalyser();analyser.fftSize=2048;
if(isV8()){
 try{
  if(!window.BMMStudio)throw Error('Studio module unavailable');
  studio=await BMMStudio.Studio.create(ctx,device.node,analyser,msg=>{$('studioStatus').textContent=msg;},isV11()?32:isV10()?26:24,cueTelemetry);
  studio.setEnabled($('studioMode').value==='vintage');
  filmProfile();
  if(studioPlan&&!isV10())studio.configure(studioPlan);
 }catch(err){
  // Never allow the 22 non-audio control channels to reach the speakers.
  const split=ctx.createChannelSplitter(isV11()?32:isV10()?26:24),merge=ctx.createChannelMerger(2);device.node.connect(split);split.connect(merge,0,0);split.connect(merge,1,1);merge.connect(analyser);
  $('studioStatus').textContent='Studio unavailable: '+err.message+' · original stereo fallback.';
  console.warn(err);
 }
}else device.node.connect(analyser);
analyser.connect(ctx.destination);if(ctx.createMediaStreamDestination&&window.MediaRecorder){recordDest=ctx.createMediaStreamDestination();analyser.connect(recordDest);$('record').disabled=false;}for(const [k,v] of Object.entries(values))if(!k.startsWith('mix'))send(k,v);mixApply();}
$('studioMode').onchange=()=>{if(studio)studio.setEnabled($('studioMode').value==='vintage');update();};
$('transitionMode').onchange=()=>set('transition',Number($('transitionMode').value));
const timeline=[[0,0],[.12,6],[.24,2],[.38,1],[.52,3],[.65,6],[.75,7],[.83,4],[.94,5]];
function modeChanged(){const auto=$('mode').value==='auto';$('duration').disabled=!auto;if(auto&&playing){autoStart=ctx.currentTime;autoIndex=-1;autoTick();}}
$('mode').onchange=modeChanged;$('duration').onchange=()=>{if(playing&&$('mode').value==='auto'){autoStart=ctx.currentTime;autoIndex=-1;autoTick();}};modeChanged();
function autoTick(){if(!playing||$('mode').value!=='auto')return;const frac=(ctx.currentTime-autoStart)/(Number($('duration').value)*60);if(frac>=1){stop();status.textContent='End of film. Roll credits.';return;}let i=0;for(let n=0;n<timeline.length;n++)if(frac>=timeline[n][0])i=n;if(i!==autoIndex){autoIndex=i;selectScene(timeline[i][1],false);}}
$('start').onclick=async()=>{if(loading)return;loading=true;$('start').disabled=true;status.textContent='Loading RNBO score engine…';try{await init();await ctx.resume();if(isV10()){
 if($('mode').value==='auto')values.scene=0;
 update();
 if(studio&&cuePlan){
 status.textContent='Preparing the opening studio…';
 for(let attempt=0;attempt<4;attempt++){
  const plan=cuePlan,key=[values.seed,values.era,values.scene].join('/');
  await studio.prepare(plan);
  if(key===[values.seed,values.era,values.scene].join('/'))break;
  update();
 }
}
 send('seed',values.seed);send('era',values.era);send('scene',values.scene);send('transition',values.transition);
 activeScene=values.scene;$('activeCue').textContent='Playing: '+scenes[activeScene][0];$('transitionProgress').value=0;
}
started=ctx.currentTime;autoStart=started;autoIndex=isV10()&&$('mode').value==='auto'?0:-1;playing=true;autoTick();set('play',1);$('stop').disabled=false;status.textContent=isV10()?'Soundtrack running. Scene changes follow the selected transition.':'Soundtrack running. Scene cues restart their musical form.';}catch(err){status.textContent=err.message;console.error(err);$('start').disabled=false;}finally{loading=false;}};
function stop(){++requestSerial;pendingCue=false;set('play',0);playing=false;$('transitionStatus').textContent='Stopped';$('transitionProgress').value=0;$('start').disabled=false;$('stop').disabled=true;status.textContent='Soundtrack stopped.';if(recorder?.state==='recording')recorder.stop();}$('stop').onclick=stop;
$('record').onclick=()=>{if(recorder?.state==='recording'){recorder.stop();return;}if(!recordDest||!playing){status.textContent='Start the soundtrack before recording.';return;}try{const mime=['audio/webm;codecs=opus','audio/mp4','audio/webm'].find(t=>MediaRecorder.isTypeSupported(t));recorder=new MediaRecorder(recordDest.stream,mime?{mimeType:mime}:{});const chunks=[];recorder.ondataavailable=e=>{if(e.data.size)chunks.push(e.data);};recorder.onstop=()=>{const type=recorder.mimeType||'audio/webm';const blob=new Blob(chunks,{type});const url=URL.createObjectURL(blob),a=document.createElement('a');a.href=url;a.download='B-Movie-'+values.seed+'-'+Date.now()+(type.includes('mp4')?'.m4a':'.webm');a.click();setTimeout(()=>URL.revokeObjectURL(url),5000);$('record').textContent='● Record audio';$('record').classList.remove('activeRecord');};recorder.start();$('record').textContent='■ Save recording';$('record').classList.add('activeRecord');}catch(e){status.textContent='Recording unavailable: '+e.message;}};
setInterval(()=>{if(playing){const t=Math.floor(ctx.currentTime-started);$('clock').textContent=String(Math.floor(t/60)).padStart(2,'0')+':'+String(t%60).padStart(2,'0');autoTick();}},250);
const canvas=$('scope'),g=canvas.getContext('2d'),data=new Uint8Array(2048);function draw(){const w=canvas.width,h=canvas.height;g.fillStyle='#080b20';g.fillRect(0,0,w,h);g.strokeStyle='#25304e';g.lineWidth=1;for(let i=0;i<=16;i++){g.beginPath();g.moveTo(i*w/16,0);g.lineTo(i*w/16,h);g.stroke();}for(let i=0;i<=4;i++){g.beginPath();g.moveTo(0,i*h/4);g.lineTo(w,i*h/4);g.stroke();}g.beginPath();g.strokeStyle='#54f9ff';g.shadowBlur=8;g.shadowColor='#54f9ff';g.lineWidth=2;if(analyser)analyser.getByteTimeDomainData(data);else data.fill(128);for(let i=0;i<data.length;i++){const x=i*w/(data.length-1),y=h/2+(data[i]-128)*h/180;i?g.lineTo(x,y):g.moveTo(x,y);}g.stroke();g.shadowBlur=0;requestAnimationFrame(draw);}update();draw();
