'use strict';
const scenes=[['Opening credits','The story begins.'],['Car chase','The city streets are no longer safe.'],['Alien encounter','Something is out there.'],['Love scene','An unexpected connection.'],['Final battle','There is no turning back.'],['End credits','The survivors disappear into the night.'],['Suspense','Every shadow hides a secret.'],['Hero arrives','Someone has come to save the day.']];
const values={play:0,scene:0,tension:.65,danger:.4,cheese:.8,complexity:.35,darkness:.55,era:1984,seed:84,volume:.65};
const $=id=>document.getElementById(id);
let ctx,device,analyser,loading=false;
const status=$('status');
function parameter(name){return device?.parameters.find(p=>p.id===name||p.name===name||p.id?.split('/').pop()===name);}
function set(name,value){values[name]=Number(value);const p=parameter(name);if(p)p.value=values[name];update();}
function update(){
 const i=values.scene;
 $('sceneTitle').textContent=scenes[i][0];$('sceneDesc').textContent=scenes[i][1];
 $('display').textContent='SCENE '+String(i+1).padStart(2,'0')+' / '+values.era;
 document.querySelectorAll('[data-scene]').forEach(b=>{const active=Number(b.dataset.scene)===i;b.classList.toggle('active',active);b.setAttribute('aria-pressed',String(active));});
 for(const k of ['tension','danger','cheese','complexity','darkness','volume']){const e=$('v-'+k);if(e)e.textContent=Math.round(values[k]*100)+'%';}
 if($('seed'))$('seed').value=values.seed;if($('era'))$('era').value=values.era;
}
scenes.forEach(([name],i)=>{const b=document.createElement('button');b.textContent=name;b.dataset.scene=i;b.onclick=()=>set('scene',i);$('scenes').append(b);});
for(const [name,label] of [['tension','Tension'],['danger','Danger'],['cheese','Cheesiness'],['complexity','Complexity'],['darkness','Darkness'],['volume','Master volume']]){
 const d=document.createElement('div');d.innerHTML='<label for="'+name+'">'+label+'<span id="v-'+name+'"></span></label><input id="'+name+'" type="range" min="0" max="1" step=".01" value="'+values[name]+'">';$('controls').append(d);$(name).oninput=e=>set(name,e.target.value);
}
const e=document.createElement('div');e.innerHTML='<label for="era">Production year</label><select id="era"></select>';$('controls').append(e);
for(let i=1978;i<=1990;i++)$('era').add(new Option(String(i),String(i)));$('era').onchange=x=>set('era',x.target.value);
const s=document.createElement('div');s.innerHTML='<label for="seed">Film theme seed</label><input id="seed" type="number" min="1" max="9999" step="1">';$('controls').append(s);
$('seed').onchange=x=>set('seed',Math.max(1,Math.min(9999,Math.round(Number(x.target.value)||84))));
$('new').onclick=()=>set('seed',1+Math.floor(Math.random()*9999));update();
function loadScript(url){return new Promise((resolve,reject)=>{const s=document.createElement('script');s.src=url;s.onload=resolve;s.onerror=()=>{s.remove();reject(new Error('Could not load the RNBO runtime. Check your internet connection.'));};document.head.append(s);});}
async function init(){
 if(device)return;
 if(!ctx)ctx=new (window.AudioContext||window.webkitAudioContext)();
 await ctx.resume();
 const response=await fetch('./patch.export.json',{cache:'no-cache'});
 if(!response.ok)throw new Error('Could not load patch.export.json (HTTP '+response.status+').');
 const patcher=await response.json(),version=patcher.desc?.meta?.rnboversion;
 if(!version)throw new Error('Invalid RNBO web export.');
 if(!window.RNBO)await loadScript('https://cdn.cycling74.com/rnbo/'+encodeURIComponent(version)+'/rnbo.min.js');
 device=await window.RNBO.createDevice({context:ctx,patcher});
 const missing=Object.keys(values).filter(k=>!parameter(k));
 if(missing.length){device=null;throw new Error('RNBO parameters missing: '+missing.join(', '));}
 analyser=ctx.createAnalyser();analyser.fftSize=1024;device.node.connect(analyser);analyser.connect(ctx.destination);
 for(const [k,v] of Object.entries(values))set(k,v);
}
$('start').onclick=async()=>{if(loading)return;loading=true;$('start').disabled=true;status.textContent='Loading RNBO score engine…';try{await init();await ctx.resume();set('play',1);$('stop').disabled=false;status.textContent='Soundtrack running. Scene and theme changes apply on the next bar.';}catch(err){status.textContent=err.message;console.error(err);$('start').disabled=false;}finally{loading=false;}};
$('stop').onclick=()=>{set('play',0);$('start').disabled=false;$('stop').disabled=true;status.textContent='Soundtrack stopped.';};
const canvas=$('scope'),g=canvas.getContext('2d'),data=new Uint8Array(1024);
function draw(){const w=canvas.width,h=canvas.height;g.fillStyle='#100d12';g.fillRect(0,0,w,h);g.strokeStyle='#362a2a';for(let i=0;i<=12;i++){g.beginPath();g.moveTo(i*w/12,0);g.lineTo(i*w/12,h);g.stroke();}g.beginPath();g.strokeStyle='#f4a45a';g.lineWidth=2;if(analyser)analyser.getByteTimeDomainData(data);else data.fill(128);for(let i=0;i<data.length;i++){const x=i*w/(data.length-1),y=h/2+(data[i]-128)*h/256;i?g.lineTo(x,y):g.moveTo(x,y);}g.stroke();requestAnimationFrame(draw);}draw();
