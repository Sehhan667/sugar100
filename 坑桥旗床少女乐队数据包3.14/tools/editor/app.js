'use strict';
const $ = s => document.querySelector(s);
const $$ = s => [...document.querySelectorAll(s)];
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const clone = o => JSON.parse(JSON.stringify(o));
const icons = {
  save:'M5 3h12l4 4v14H3V3h2M7 3v7h9V3M7 21v-7h10v7',
  undo:'M9 5 3 11l6 6M3 11h11c5 0 7 3 7 8',
  reload:'M20 11a8 8 0 1 0-2 7M20 4v7h-7',
  search:'M18 10.5a7.5 7.5 0 1 1-15 0 7.5 7.5 0 1 1 15 0M16 16l5 5',
  copy:'M8 8h13v13H8zM4 16H3V3h13v1',plus:'M5 12h14M12 5v14',
  tune:'M3 7h4m5 0h9M3 17h10m5 0h3M7 5h5v4H7zM13 15h5v4h-5z',
  help:'M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0M9 9a3 3 0 1 1 4 3c-1 .5-1 1-1 2M12 17h.01',
  target:'M20 12a8 8 0 1 1-16 0 8 8 0 1 1 16 0M12 1v6m0 10v6M1 12h6m10 0h6M12 12h.1',
  box:'M3 7l9-5 9 5v10l-9 5-9-5zM3 7l9 5 9-5m-9 5v10M7 5l9 5',
  eye:'M2 12q10-15 20 0-10 15-20 0M15 12a3 3 0 1 1-6 0 3 3 0 1 1 6 0',
  minus:'M5 12h14',trash:'M3 6h18M9 6V3h6v3M6 6l1 15h10l1-15M10 10v7m4-7v7'
};
function icon(name){return '<svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="'+icons[name]+'"/></svg>'}
$$('[data-icon]').forEach(el=>el.insertAdjacentHTML('afterbegin',icon(el.dataset.icon)));
$('.search kbd').textContent='/';
const slots={primary:'主武器',pistol:'手枪'}, modes={single:'单发',burst:'连发',auto:'自动'};
const categories={sniper:'狙击步枪',smg:'冲锋枪',rifle:'步枪',shotgun:'霰弹枪',lmg:'轻机枪'};
const colorsCN='黑色 深蓝 深绿 深青 深红 深紫 金色 灰色 深灰 蓝色 绿色 青色 红色 粉紫 黄色 白色'.split(' ');
let state=[],selected,version,colors={},filter='all',tab='base',saving=false,online=true,timer;
const dirty = r => !r.file || JSON.stringify(r.data)!==JSON.stringify(r.original);
const edits = () => state.filter(dirty);
const label = w => w.menu_name?.trim() || w.name || '未命名武器';
const serial = n => '#'+String(n).padStart(2,'0');
const filename = r => r.file || (r.data.key||'新武器')+'.json';
const optional=['menu_name','head_multiplier','hip_spread_deg'];


// Original low-resolution schematics. They illustrate the weapon family, not a resource-pack model.
function gunArt(w,small=false,active=false){
 const hand=w.slot==='pistol',scope=w.sneak==='scope',short=w.category==='smg'||[0,5].includes(w.id),pump=w.pellets>1,lmg=w.category==='lmg';
 const dark=small?'#535d6a':'#535961', mid=small?'#8b95a2':'#888e92', light=small?'#bbc4ce':'#d2d4d2', edge=small?'#303741':'#22272e';
 const gold=!small||active?'#ffbe4b':light,bronze=!small||active?'#b67a2e':mid;
 let s='';
 const rect=(x,y,b,h,c)=>{s+='<rect x="'+x+'" y="'+y+'" width="'+b+'" height="'+h+'" fill="'+c+'"/>'};
 const path=(d,c)=>{s+='<path d="'+d+'" fill="'+c+'"/>'};
 if(hand){
   const end=[9,10].includes(w.id)?57:51;
   path('M17 14H42V21H35V24H30V32H26V35H14V30H16V25H18V20H14V16H17Z',edge);
   path('M18 19H30V23H28V29H26V33H16V30H18V25H20V22H18Z',dark);
   rect(15,32,13,3,mid);rect(16,32,8,1,gold);
   rect(29,20,11,2,mid);rect(38,16,2,5,mid);rect(32,17,2,3,bronze);
   rect(16,9,end-16,9,edge);rect(18,7,end-18,8,mid);rect(18,7,end-18,2,light);
   rect(16,12,end-16,4,dark);rect(17,14,end-20,2,bronze);rect(17,13,end-20,2,gold);
   rect(19,5,5,2,dark);rect(end-4,5,3,2,mid);rect(30,8,9,3,edge);
   for(let i=0;i<4;i++)rect(19+i*2,9,1,4,dark);
   for(let i=0;i<3;i++)rect(21-i,23+i*3,5,1,mid);
   if(w.fire_mode==='auto'){rect(16,34,10,4,dark);rect(15,37,12,2,gold);rect(end,10,6,5,dark)}
   if(w.fire_mode==='burst'){rect(29,4,7,3,dark);rect(31,3,4,1,gold)}
   if(w.id===9){rect(39,16,14,3,dark);rect(43,18,9,1,light)}
 } else {
   const b=short?56:pump?64:scope?68:66,tip=short?62:scope?76:73;
   rect(3,14,19,6,dark);rect(3,13,13,2,mid);rect(2,14,4,11,edge);rect(2,14,2,10,light);
   path('M6 19H17V21H13V23H10V25H6Z',mid);rect(6,15,10,2,light);rect(5,18,8,1,edge);
   rect(17,14,6,6,edge);rect(18,13,2,8,bronze);rect(18,13,2,5,gold);
   rect(21,11,23,12,edge);rect(21,12,22,7,mid);rect(21,11,22,2,light);rect(21,18,21,3,dark);
   rect(23,14,11,2,edge);rect(24,14,5,1,light);rect(37,14,3,3,bronze);rect(37,14,3,2,gold);
   rect(22,10,5,1,dark);rect(22,8,2,2,light);
   path('M26 21H34V24H32V28H30V33H22V30H24V25H26Z',edge);
   path('M27 22H32V24H30V28H28V31H24V29H26V25H27Z',dark);
   rect(32,25,7,1,mid);rect(35,22,1,3,gold);rect(39,21,2,5,mid);
   if(lmg){rect(40,21,15,12,edge);rect(41,22,13,9,bronze);rect(42,23,10,2,gold);rect(43,26,3,4,dark)}
   else if(!pump){
     const bottom=scope?27:short?34:33;
     path('M40 21H48V25H49V28H51V31H44V29H42V25H40Z',edge);
     rect(42,22,5,5,mid);rect(44,26,5,bottom-26,dark);rect(44,bottom-2,7,2,gold);
     
   }
   rect(43,12,b-43,9,edge);rect(43,12,b-43,2,light);
   rect(44,14,b-45,5,pump?bronze:dark);
   for(let i=45;i<b-1;i+=3)rect(i,15,1,3,edge);
   rect(43,19,b-44,2,bronze);rect(44,19,b-45,1,gold);
   rect(b,14,tip-b,4,dark);rect(b,14,tip-b,1,light);rect(tip-2,13,4,6,edge);rect(tip-2,13,4,2,mid);
   rect(b-3,9,2,4,light);rect(b-3,9,2,1,gold);
   if(short){rect(b+4,12,6,7,dark);rect(b+5,12,4,2,light);rect(49,21,4,6,mid)}
   if(pump){rect(44,21,16,3,mid);rect(45,23,14,2,gold);rect(62,19,9,2,mid)}
   if(scope){rect(27,6,24,4,dark);rect(29,6,23,1,light);rect(29,5,5,6,mid);rect(46,4,7,8,mid);rect(51,5,2,6,gold);rect(38,4,4,3,gold);rect(36,9,6,3,edge)}
   else{rect(29,8,9,3,dark);rect(30,6,6,3,mid);rect(34,6,2,3,gold);for(let i=39;i<b-4;i+=3)rect(i,10,2,2,mid)}
 }
 return '<svg viewBox="'+(hand?'9 1 53 39':short?'0 1 70 38':'0 0 80 38')+'" shape-rendering="crispEdges" aria-hidden="true">'+s+'</svg>'
}
function status(){
 const n=edits().length,el=$('#status');
 el.textContent=!online?'本地服务已断开':saving?'处理中…':!version?'武器库未载入':n?n+' 把未保存':'已同步到本地';
 el.className=!online?'offline':n?'pending':'';
 $('#revert').disabled=saving||!selected||!dirty(selected);
 $('#save').disabled=saving||!online||!version;
 $('#duplicate').disabled=saving||!selected;
 $('#add').disabled=saving||!version;
}
function renderList(){
 $('#total').textContent=state.length;
 const term=$('#search').value.toLowerCase().trim();
 $('#list').innerHTML=state.map((r,i)=>{
  const w=r.data,active=selected===r;
  if(filter!=='all'&&(w.slot||'primary')!==filter)return '';
  if(![w.name,w.key,w.category,categories[w.category],w.id,serial(w.id),w.menu_name,r.file].join(' ').toLowerCase().includes(term))return '';
  return '<button data-i="'+i+'" class="'+(active?'on':'')+'" title="'+esc(w.name)+'">'+gunArt(w,true,active)+'<span>'+esc(label(w))+'</span>'+(dirty(r)?'<b>•</b>':'')+'<small>'+esc(serial(w.id))+'</small></button>'
 }).join('')||'<p class="empty">没有匹配的武器</p>';
 $$('#filter button').forEach(b=>b.classList.toggle('on',filter===b.dataset.filter))
}
function openEntry(r,keepTab=false){
 selected=r;if(!keepTab)tab='base';
 $('#notice').hidden=true;
 renderList();renderForm();preview();status();
 $('#list .on')?.scrollIntoView({block:'nearest',inline:'nearest'});
 $('main').scrollTop=0;
}
function field(k,text,kind='number',width=3,unit='',placeholder=''){
 const w=selected.data;
 const value=k.startsWith('burst.')?(w.burst?.[k.split('.')[1]]??(k.endsWith('shots')?3:2)):w[k]??({slot:'primary',price:2500,kill_reward:300}[k]??'');
 let input;
 if(typeof kind==='object'){
   input='<select data-field="'+k+'">'+Object.entries(kind).map(([key,title])=>'<option value="'+esc(key)+'" '+(String(value)===key?'selected':'')+'>'+esc(title)+'</option>').join('')+'</select>'
 }else{
   input='<input type="'+kind+'" data-field="'+k+'" value="'+esc(value)+'" placeholder="'+esc(placeholder)+'" '+(kind==='number'?'step="any"':'')+(k==='category'?' list="cats"':'')+'>'
 }
 return '<label class="field w'+width+'">'+text+'<span class="control '+(unit?'unit':'')+'">'+input+(unit?'<em>'+unit+'</em>':'')+'</span></label>'
}
function section(name,body,after='',button=''){
 return '<section class="group"><div class="row"><h3>'+name+'</h3>'+button+'</div>'+body+(after?'<p class="hint">'+after+'</p>':'')+'</section>'
}
const fields=(...f)=>'<div class="fields">'+f.join('')+'</div>';
const num=(k,t,u='',width=3,ph='')=>field(k,t,'number',width,u,ph);
function renderForm(){
 $$('#tabs button').forEach(b=>b.classList.toggle('on',b.dataset.tab===tab));
 const w=selected.data;
 let content='';
 if(tab==='base'){
  const catOptions=[...new Set(state.map(r=>r.data.category).filter(Boolean))];
  content=section('武器信息',fields(
    field('name','显示名称','text',4),num('id','武器编号','',2),
    field('key','内部名','text',3),field('menu_name','菜单短名','text',3,'','默认使用显示名称'),
    field('slot','装备槽位',slots),field('category','武器类别','text')
  )+'<datalist id="cats">'+catOptions.map(c=>'<option value="'+esc(c)+'"></option>').join('')+'</datalist>')+
  section('射击与装填',fields(
    '<div class="field">开火方式<div class="segments" id="modes">'+Object.entries(modes).map(([k,v])=>'<button data-mode="'+k+'" class="'+(w.fire_mode===k?'on':'')+'">'+v+'</button>').join('')+'</div></div>',
    num('interval_ticks',w.fire_mode==='burst'?'组间间隔':'射击间隔','tick'),
    ...(w.fire_mode==='burst'?[num('burst.shots','每组子弹','发'),num('burst.interval_ticks','组内间隔','tick')]:[]),
    num('magazine','弹匣容量','发',2),num('reserve','备弹数量','发',2),
    field('quick_charge','快速装填',{0:'无 · 1.25 秒',1:'I · 1 秒',2:'II · 0.75 秒',3:'III · 0.5 秒'},2)
  ),w.fire_mode==='burst'?'组间间隔从上一组的最后一发开始计算。':'20 tick 约为 1 秒，射击间隔越短，射速越快。')
 }else if(tab==='damage'){
  const rows=w.damage.map((d,i)=>'<div class="band">'+['until','body','head'].map((key,j)=>'<input aria-label="第'+(i+1)+'段'+['距离','身体伤害','头部伤害'][j]+'" type="number" step="any" data-field="damage.'+i+'.'+key+'" value="'+esc(d[key])+'" placeholder="'+(j===2?'按倍率':'')+'">').join('')+'<button title="移除第'+(i+1)+'段" data-remove="'+i+'" '+(w.damage.length===1?'disabled':'')+'>'+icon('trash')+'</button></div>').join('');
  content=section('伤害分段','<div class="band head"><span>距离上限（格）</span><span>身体伤害</span><span>头部伤害</span></div>'+rows+
    fields(num('head_multiplier','统一爆头倍率','倍',3,'可选'),'<div class="field apply"><button id="applyMultiplier">全部按倍率</button></div>'),
    '每颗弹丸单独计算伤害。头部伤害留空时使用倍率。距离上限须递增，最后一段决定射程，最大 256 格。','<button id="addBand">'+icon('plus')+'添加分段</button>')+
    section('弹道与潜行',fields(
      num('pellets','每发弹丸数','颗'),field('pattern','散布方式',{random:'随机散布',ring:'固定圆环'}),
      num('spread_deg','基础散布','°'),field('sneak','潜行动作',{none:'无',scope:'开镜',slide:'滑铲'}),
      ...(w.sneak==='scope'?[num('hip_spread_deg','腰射额外散布','°',3,'0')]:[]),
      field('hit_effect','弹药效果',{none:'普通弹 · 暴击粒子',flame:'龙息弹 · 4 秒灼烧'})
    ),w.hit_effect==='flame'?'伤害图显示直击伤害。每颗命中后每秒额外造成 0.5 点灼烧，持续 4 秒，可叠加。':'')
 }else{
  content=section('外观与手感',fields(
   field('model','物品模型','text'),field('color','名称颜色',colors),
   num('pitch','发射音调','倍'),num('move_speed','移动速度加值')
  ),'填写原版模型路径，例如 crossbow。原版基础移速为 0.1，加值为 0 时保持原速。')+
  section('经济爆破',fields(num('price','购买价格','＄'),num('kill_reward','击杀奖励','＄')),'价格和奖励可设为 0 至 16000 的整数。编号 8 的开局手枪须保持免费。')
 }
 $('#form').innerHTML=content;
}

function headDamage(d,m){
 if(d.head!==undefined)return d.head;
 if(m===undefined)return NaN;
 const v=Math.round(d.body*100)*m;
 return (v%1===.5 && Math.floor(v)%2===0?Math.floor(v):Math.round(v))/100;
}
function chart(w){
 const rows=w.damage.map(d=>({...d,head:headDamage(d,w.head_multiplier)}));
 const plot=$('#plot'),info=$('#readout');
 plot.onpointermove=null;
 if(rows.some((d,i)=>!Number.isInteger(d.until)||d.until<=(rows[i-1]?.until||0)||d.until>256||
    ![d.body,d.head].every(v=>Number.isFinite(v)&&v>=0))){
   plot.innerHTML='<p class="hint">请检查分段距离、身体伤害和头部伤害或倍率。</p>'; info.textContent='';return;
 }
 const max=rows.at(-1).until, step=Math.max(1,Math.ceil(Math.max(...rows.map(d=>Math.max(d.head,d.body)))/4));
 const x=n=>32+253*n/max, y=n=>126-112*n/(step*4);
 let svg='<svg viewBox="0 0 300 150" role="img" aria-label="每颗弹丸在不同距离的伤害">';
 for(let i=0;i<=4;i++){
   const h=y(i*step);
   svg+='<path d="M32 '+h+'H285" stroke="#383e46" stroke-dasharray="3 4"/><text x="25" y="'+(h+4)+'" text-anchor="end">'+i*step+'</text>';
 }
 const ticks=Math.min(4,max);
 for(let i=0;i<=ticks;i++){
   const n=Math.round(max*i/ticks);
   svg+='<text x="'+x(n)+'" y="144" text-anchor="middle">'+n+(i===ticks?'格':'')+'</text>';
 }
 for(const k of ['head','body']){
   const c=k==='head'?'#ffc154':'#74dabe';
   let path='M32 '+y(rows[0][k]);
   for(const d of rows){
     path+='V'+y(d[k])+'H'+x(d.until);
     svg+='<circle cx="'+x(d.until)+'" cy="'+y(d[k])+'" r="3" fill="'+c+'"/>';
   }
   svg+='<path d="'+path+'" stroke="'+c+'" stroke-width="2.3" fill="none"/>';
 }
 plot.innerHTML=svg+'</svg>';
 function show(i){
   const d=rows[i];
   info.innerHTML='<span>'+(rows[i-1]?.until||0)+' – '+d.until+' 格</span><span>身体 <b>'+d.body+'</b></span><span>头部 <b>'+d.head+'</b></span>';
 }
 show(0);
 plot.onpointermove=e=>{
   const rect=plot.firstChild.getBoundingClientRect();
   const pos=(e.clientX-rect.left)*300/rect.width;
   show(rows.findIndex(r=>x(r.until)>=Math.min(pos,285)));
 };
}
function preview(){
 const w=selected.data,shots=w.burst?.shots??1,interval=w.interval_ticks+(shots-1)*(w.burst?.interval_ticks??0);
 const rpm=w.interval_ticks>0&&shots>0&&interval>0?Math.round(1200*shots/interval):'—';
 $('#name').textContent=w.name||'未命名武器';
 $('#filename').textContent='weapons/'+filename(selected);
 $('#serial').textContent=serial(w.id);
 $('#badge').textContent=slots[w.slot||'primary'];
 $('#drawing').innerHTML=gunArt(w);
 $('#type').textContent=Object.hasOwn(categories,w.category)?categories[w.category]:w.category;
 $('#mode').textContent=modes[w.fire_mode];
 const metric=(label,value,unit)=>'<div class="metric"><small>'+label+'</small><b>'+esc(value)+'<span>'+unit+'</span></b></div>';
 $('#metrics').innerHTML=metric('理论射速',rpm,'发/分')+metric('装填时间',1.25-w.quick_charge*.25,'秒')+
   metric('弹匣 / 备弹',w.magazine+' / '+w.reserve,'')+metric('最大射程',w.damage.at(-1).until,'格');
 chart(w);
}
function changed(structure=false){
 $('#notice').hidden=true;
 if(structure)renderForm();
 renderList();preview();status();
}
$('#form').oninput=e=>{
 const input=e.target,key=input.dataset.field;
 if(!key)return;
 const w=selected.data,parts=key.split('.'),last=parts.pop();
 const obj=parts.reduce((o,k)=>o[k],w);
 if(input.value===''&&!input.validity.badInput&&(optional.includes(key)||last==='head')) delete obj[last];
 else obj[last]=input.type==='number'?(Number.isFinite(input.valueAsNumber)?input.valueAsNumber:''):key==='quick_charge'?Number(input.value):input.value;
 if(key==='sneak'&&w.sneak!=='scope')delete w.hip_spread_deg;
 changed(key==='sneak'||key==='hit_effect');
};
$('#form').onclick=e=>{
 const b=e.target.closest('button');
 if(!b)return;
 const w=selected.data;
 if(b.dataset.mode){
   if(w.fire_mode===b.dataset.mode)return;
   w.fire_mode=b.dataset.mode;
   if(w.fire_mode==='burst')w.burst={shots:3,interval_ticks:2};
   else delete w.burst;
  }else if(b.id==='applyMultiplier'){
   if(!Number.isFinite(w.head_multiplier)||w.head_multiplier<0||w.head_multiplier>100){
     notice('请先填写 0 至 100 之间的统一爆头倍率。');
     $('[data-field="head_multiplier"]').focus();return;
   }
   if(w.damage.every(d=>d.head===undefined))return toast('所有分段已使用统一倍率。');
   modal('按倍率计算头部伤害','<p>将清空这把武器各段的固定头部伤害，改为身体伤害的 '+w.head_multiplier+' 倍。之后修改倍率会自动更新全部分段。</p>','应用倍率',()=>{
     for(const d of w.damage)delete d.head;
     changed(true);
   });
   return;
 }else if(b.id==='addBand'){
   const d=w.damage.at(-1);
   if(d.until<256)w.damage.push({...d,until:Math.min(256,Number(d.until)+10)});
   else{
     const i=w.damage.findLastIndex((v,i)=>v.until-(w.damage[i-1]?.until||0)>1);
     if(i<0)return notice('分段已满，无法在 256 格以内再添加距离。');
     const end=Math.floor((w.damage[i].until+(w.damage[i-1]?.until||0))/2);
     w.damage.splice(i,0,{...w.damage[i],until:end});
   }
 }else if(b.dataset.remove!==undefined&&w.damage.length>1)w.damage.splice(Number(b.dataset.remove),1);
 else return;
 changed(true);
};
$('#tabs').onclick=e=>{
 const b=e.target.closest('button');
 if(b&&selected){tab=b.dataset.tab;renderForm()}
};
$('#list').onclick=e=>{
 const b=e.target.closest('button');
 if(b)openEntry(state[b.dataset.i],true)
};
$('#filter').onclick=e=>{
 const b=e.target.closest('button');
 if(b){filter=b.dataset.filter;renderList()}
};
$('#search').oninput=renderList;
function notice(message){
 const n=$('#notice');n.textContent=message;n.hidden=false;n.scrollIntoView({block:'nearest'});
}
function toast(message){
 const el=$('#toast');el.textContent=message;el.hidden=false;
 clearTimeout(timer);timer=setTimeout(()=>el.hidden=true,5400);
}
const dialog=$('#dialog');
function modal(title,body,action,onAccept){
 $('#modal').innerHTML='<h2>'+esc(title)+'</h2>'+body+'<div class="error" hidden></div><div class="buttons">'+
   (onAccept?'<button id="cancel">取消</button>':'')+'<button id="accept" class="primary">'+action+'</button></div>';
 if(onAccept)$('#cancel').onclick=()=>dialog.close();
 $('#accept').onclick=()=>{
   const message=onAccept?.();
   if(message){const el=$('#modal .error');el.hidden=false;el.textContent=message}
   else dialog.close();
 };
 dialog.showModal();
}
function identity(w,other){
 if(!w.name.trim())return '请填写显示名称。';
 if(!/^[a-z0-9_]+$/.test(w.key))return '内部名只支持小写字母、数字和下划线。';
 if(!Number.isInteger(w.id)||w.id<0||w.id>2147483547||w.id===4)return '请使用有效的非负整数编号，编号 4 已预留给重锤。';
 if(w.slot==='pistol'&&w.id<7)return '手枪编号应从 7 开始。';
 if(other.some(r=>r.data.id===w.id))return '武器编号 '+w.id+' 已被占用。';
 if(other.some(r=>r.data.key===w.key))return '内部名 '+w.key+' 已被占用。';
}
function create(copy){
 const source=copy?selected.data:null;
 let id=Math.max(6,...state.map(r=>Number(r.data.id)||0))+1;
 if(id>2147483547){id=7;while(state.some(r=>r.data.id===id))id++}
 const base=source?.key||'gun';
 let key=base+'_'+id;
 while(state.some(r=>r.data.key===key||filename(r).toLowerCase()===key+'.json'))key+='_2';
 const slot=source?.slot||(filter==='pistol'?'pistol':'primary');
 modal(copy?'复制武器':'新建武器',fields(
   '<label class="field w4">显示名称<input id="newName" placeholder="输入武器名称" value="'+esc(source?source.name+' 副本':'')+'"></label>',
   '<label class="field w2">武器编号<input id="newId" type="number" value="'+id+'"></label>',
   '<label class="field w3">内部名<input id="newKey" value="'+esc(key)+'"></label>',
   '<label class="field w3">装备槽位<select id="newSlot"><option value="primary">主武器</option><option value="pistol" '+(slot==='pistol'?'selected':'')+'>手枪</option></select></label>'
 )+'<p>内部名用于新文件名，只能使用小写字母、数字和下划线。点击「保存并生成」后才会写入数据包。</p>','创建草稿',()=>{
   const s=$('#newSlot').value,hand=s==='pistol';
   const w=source?clone(source):{
     category:hand?'手枪':'rifle',fire_mode:hand?'single':'auto',interval_ticks:hand?5:3,
     magazine:hand?12:30,reserve:hand?48:90,quick_charge:1,damage:[{until:20,body:5,head:10},{until:hand?45:70,body:4,head:8}],
     pellets:1,spread_deg:0.4,pattern:'random',sneak:'none',hit_effect:'none',move_speed:0,model:'crossbow',
     color:'white',pitch:1,price:hand?500:2500,kill_reward:300
   };
   Object.assign(w,{id:$('#newId').valueAsNumber,key:$('#newKey').value.trim(),name:$('#newName').value.trim(),slot:s});
   delete w.menu_name;
   const error=identity(w,state);
   if(error)return error;
   if(state.some(r=>filename(r).toLowerCase()===w.key+'.json'))return '同名文件已存在，请改用其他内部名。';
   const record={file:null,data:w};
   state.push(record);$('#search').value='';filter='all';openEntry(record);
 });
 $('#newName').focus();$('#newName').select();
}
$('#add').onclick=()=>create(false);
$('#duplicate').onclick=()=>create(true);
$('#revert').onclick=()=>modal('还原当前武器','<p>将'+(selected.file?'还原「':'移除新建草稿「')+esc(label(selected.data))+'」。其他武器的修改会保留。</p>','确认还原',()=>{
 if(selected.file)selected.data=clone(selected.original);
 else{state.splice(state.indexOf(selected),1);selected=state[0]}
 if(selected)openEntry(selected,true);
 else location.reload();
});
$('#help').onclick=()=>modal('使用说明',
 '<p>选中左侧武器即可编辑。按 / 搜索，切换武器会保留当前草稿。新建或复制后请使用独立编号，保留默认主武器 0 和免费手枪 8。</p>'+
 '<p>武器图为分类示意，伤害图按单颗弹丸显示。移动鼠标可查看各段数值。头部伤害优先使用分段设置，留空时使用统一倍率。</p>'+
 '<p>按 Ctrl + S 校验并保存全部草稿，同步武器注册表、经济商店和快捷菜单。被替换的文件保存在 tools/backups/ 下。已有文件修改内部名后仍沿用原文件名。</p>'+
 '<p>本工具只写入本机文件。请在对局结束后再执行 /reload，它会重置对局并清理背包。</p>','知道了');

async function request(path,data){
 let res;
 try{
   res=await fetch('api/'+path,data?{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(data)}:{});
 }catch{
   online=false;
   throw new Error('本地服务已断开，请先记录未保存的修改，再双击「武器编辑器.cmd」重新打开。');
 }
 online=true;
 const result=await res.json();
 if(!res.ok){
   const message=result.error||'读取失败，请重新载入。';
   if(data&&Number.isInteger(result.draft)){
     const r=edits()[result.draft];
     const key=message.split(' — ').at(-1).split(' ')[0];
     const labels={id:'武器编号',name:'显示名称',menu_name:'菜单短名',key:'内部名',category:'武器类别',magazine:'弹匣容量',reserve:'备弹数量',
       interval_ticks:'射击间隔','burst.shots':'每组子弹','burst.interval_ticks':'组内间隔',price:'购买价格',kill_reward:'击杀奖励',
       body:'身体伤害',head:'头部伤害',until:'距离上限',head_multiplier:'爆头倍率',pitch:'发射音调',move_speed:'移动速度加值',model:'物品模型',
       spread_deg:'基础散布',pellets:'弹丸数量',hip_spread_deg:'腰射额外散布'};
     if(r){
       tab=['price','kill_reward','pitch','model','move_speed'].includes(key)?'extra':
         ['body','head','until','head_multiplier','spread_deg','pellets','hip_spread_deg','单弹丸散布请用'].includes(key)?'damage':'base';
       openEntry(r,true);
       const reason=message.slice(message.indexOf(' — ')+3);
       throw new Error(filename(r)+' — '+(Object.hasOwn(labels,key)?labels[key]+reason.slice(key.length):reason));
     }
   }
   throw new Error(message);
 }
 return result;
}
function checkDrafts(){
 for(const r of edits()){
   const w=r.data;
   let section='base',error=identity(w,state.filter(o=>o!==r));
   if(!error&&[w.interval_ticks,w.magazine,w.reserve,...Object.values(w.burst||{})].includes(''))error='请填写完整的射击与装填数值。';
   if(!error){
     section='damage';
     if(w.damage.some((d,i)=>!Number.isInteger(d.until)||d.until<=(w.damage[i-1]?.until||0)||d.until>256))
       error='分段距离应在 1 至 256 格之间，且逐段递增。';
     else if(w.damage.some(d=>d.body===''||d.head===''||(d.head===undefined&&w.head_multiplier===undefined)))
       error='请填写身体和头部伤害，或为留空的头部伤害指定统一倍率。';
   }
   if(error){tab=section;openEntry(r,true);throw new Error(filename(r)+' — '+error)}
 }
}
async function sync(write=false){
 if(saving)return;
 saving=true;status();
 $('.shell').inert=true;
 $('#toast').hidden=true;
 try{
   if(write)checkDrafts();
   const current=selected&&filename(selected);
   const result=write?await request('save',{version,drafts:edits().map(({file,data})=>({file,data}))}):await request('list');
   version=result.version;
   colors=Object.fromEntries(result.colors.map((c,i)=>[c,colorsCN[i]||c]));
   state=result.entries.map(r=>({...r,original:clone(r.data)}));
   selected=state.find(r=>r.file===current)||state[0];
   if(selected){
     openEntry(selected,true);
     if(!$('#list .on')){filter='all';$('#search').value='';renderList();$('#list .on')?.scrollIntoView({block:'nearest'})}
   }else{
     $('#name').textContent='武器库为空';
     for(const id of ['form','filename','drawing','badge','metrics','type','mode','plot','readout','serial'])$('#'+id).textContent='';
     renderList();
   }
   if(write){
     toast('已生成 '+result.count+' 把武器，更新 '+result.updated+' 个文件。'+(result.backup?'\n备份位于 tools/backups/'+result.backup:'')+'\n请在对局结束后再执行 /reload，会清理背包。');
     if(result.missing.length)notice('未同步以下快捷菜单，请检查同级 menu 数据包。'+result.missing.join('、'));
   }
 }catch(e){notice(e.message)}
 finally{saving=false;$('.shell').inert=false;status()}
}
$('#reload').onclick=()=>{
 if(edits().length)modal('重新载入','<p>将放弃全部未保存的草稿，重新读取磁盘上的武器配置。</p>','放弃并载入',()=>{sync()});
 else sync();
};
$('#save').onclick=()=>sync(true);
document.addEventListener('keydown',e=>{
 if(dialog.open)return;
 if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='s'){e.preventDefault();$('#save').click()}
 if((e.key==='/'&&!e.target.matches('input,select'))||((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='f')){
   e.preventDefault();$('#search').focus();$('#search').select()
 }
});
window.addEventListener('beforeunload',e=>{if(edits().length){e.preventDefault();e.returnValue=''}});
setInterval(async()=>{
 try{await request('ping')}catch(e){notice(e.message)}
 status();
},30000);
sync();
