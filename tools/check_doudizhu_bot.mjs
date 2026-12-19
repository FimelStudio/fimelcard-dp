import fs from 'node:fs';
import assert from 'node:assert/strict';
const cache=new Map();
const read=n=>{if(!cache.has(n))cache.set(n,fs.readFileSync('data/doudizhu/function/'+n+'.mcfunction','utf8').split(/\r?\n/).filter(l=>l&&!l.startsWith('#')));return cache.get(n);};
const range=(v,r)=>v!==undefined&&(r.includes('..')?v>=Number(r.split('..')[0]||-Infinity)&&v<=Number(r.split('..')[1]||Infinity):v===Number(r));
function simulate(hand,{type=0,len=0,high=0,lord=1,last=1,enemy=8,probe=false,selected=[],mate=8,seats=[1,2,3],discards=[],history={},bid=0,bidmode=0,auction=false,hiddenRank=3,observe=null,observeType=null,play=false,trace=false}={}){
 const make=(tags,s)=>({tags:new Set(tags),s});
 const bot=make(['dd.actor','dd.bot'],{dd_id:1,dd_seat:seats[0]});
 const table=make(['dd.current'],{dd_type:type,dd_len:len,dd_high:high,dd_lord:lord,dd_last:last,dd_bid:bid,dd_bidmode:bidmode});
 const actors=[bot,make(['dd.actor'],{dd_id:1,dd_seat:seats[1]}),make(['dd.actor'],{dd_id:1,dd_seat:seats[2]})];
 const cards=hand.map(r=>make(['dd.hand','dd.card'],{dd_id:1,dd_owner:seats[0],dd_rank:r,dd_selected:0}));
 const all=[table,...actors,...cards,...Array.from({length:enemy},()=>make(['dd.card'],{dd_id:1,dd_owner:seats[1],dd_rank:hiddenRank})),...Array.from({length:mate},()=>make(['dd.card'],{dd_id:1,dd_owner:seats[2],dd_rank:hiddenRank})),make(['dd.actor'],{dd_id:99,dd_seat:seats[1]}),make(['dd.card'],{dd_id:99,dd_owner:seats[1],dd_rank:hiddenRank})];
 for(const a of actors)Object.assign(a.s,history[a.s.dd_seat]||{});
 all.push(make(['dd.card'],{dd_id:99,dd_owner:-1,dd_rank:17}));
 all.push(...discards.map(r=>make(['dd.card'],{dd_id:1,dd_owner:-1,dd_rank:r})));
 const fake={};let commands=0;
 function select(q,self){if(q==='@s')return [self];let a=all;for(const m of q.matchAll(/tag=([^,\]]+)/g)){const v=m[1];a=a.filter(e=>v[0]==='!'?!e.tags.has(v.slice(1)):e.tags.has(v));}const ss=q.match(/scores=\{([^}]+)\}/)?.[1];if(ss)for(const c of ss.split(',')){const [k,r]=c.split('=');a=a.filter(e=>range(e.s[k],r));}const limit=q.match(/limit=(\d+)/);return limit?a.slice(0,+limit[1]):a;}
 const get=(who,obj,self)=>who.startsWith('@')?select(who,self)[0]?.s[obj]:fake[who+':'+obj];
 const put=(who,obj,v,self)=>who.startsWith('@')?select(who,self).forEach(e=>e.s[obj]=v):fake[who+':'+obj]=v;
 let constructed=0,verifiedConstructions=0;const plans=[];
 function call(n,self,args={}){
  if(play&&['action/play','action/pass'].includes(n)){fake.turnAction=n;return;}
  if(["bid/submit","bid/rob_submit","bid/speed_submit"].includes(n)){fake.submission=n;return;}
  if(n==='bot/consider'&&constructed){
   const expected=['#type','#n','#high',...Array.from({length:15},(_,i)=>'#r'+(i+3))].map(k=>[k,fake[k+':dd_ctx']]);
   const savedCommands=commands;
   call('rules/classify',self);
   for(const [k,value] of expected)assert.equal(fake[k+':dd_ctx'],value,'Constructed shape disagrees with official classifier: '+k);
   commands=savedCommands;verifiedConstructions++;
  }
  if(n==='bot/candidate_ready')constructed++;
  try{
   for(let l of read(n)){
    if(l[0]==='$')l=l.slice(1).replace(/\$\((\w+)\)/g,(_,k)=>{assert.notEqual(args[k],undefined,k);return args[k];});
    if(command(l,self))break;
   }
  }finally{if(n==='bot/candidate_ready')constructed--;if(trace&&n==='bot/plan_candidate')plans.push({cards:cards.filter(c=>c.s.dd_selected===1).map(c=>c.s.dd_rank),score:fake['#plan_score:dd_ctx'],replies:fake['#plan_replies:dd_ctx'],turns:fake['#decomp_turns:dd_ctx'],decomp:fake['#decomp_best:dd_ctx']});}
 }

 function command(l,self){commands++;let m;
  if(l.startsWith('return run ')){command(l.slice(11),self);return true;}
  if(l.startsWith('return '))return true;
  if(l.startsWith('execute ')){const at=l.indexOf(' run ');let p=l.slice(8,at),contexts=[self];while(p){
   if((m=p.match(/^as (\S+)(?: |$)/)))contexts=contexts.flatMap(c=>select(m[1],c));
   else if((m=p.match(/^(if|unless) entity (\S+)(?: |$)/)))contexts=contexts.filter(c=>(select(m[2],c).length>0)===(m[1]==='if'));
   else if((m=p.match(/^(if|unless) score (\S+) (\S+) matches (\S+)(?: |$)/)))contexts=contexts.filter(c=>range(get(m[2],m[3],c),m[4])===(m[1]==='if'));
   else if((m=p.match(/^(if|unless) score (\S+) (\S+) (=|<|>) (\S+) (\S+)(?: |$)/)))contexts=contexts.filter(c=>{const a=get(m[2],m[3],c),b=get(m[5],m[6],c);return (a!==undefined&&b!==undefined&&(m[4]==='='?a===b:m[4]==='<'?a<b:a>b))===(m[1]==='if');});
   else throw Error(p);
   p=p.slice(m[0].length);if(!contexts.length)return false;
  }for(const c of contexts)if(command(l.slice(at+5),c))return true;return false;}
  if((m=l.match(/^function doudizhu:(\S+)(?: \{(.*)\})?$/))){const args={};if(m[2])for(const part of m[2].split(',')){const [k,v]=part.split(':');args[k]=+v;}call(m[1],self,args);return;}
  if((m=l.match(/^tag (\S+) (add|remove) (\S+)$/))){for(const e of select(m[1],self))e.tags[m[2]==='add'?'add':'delete'](m[3]);return;}
  if((m=l.match(/^scoreboard players (set|add|remove) (\S+) (\S+) (-?\d+)$/))){const [,op,k,o,n]=m;put(k,o,op==='set'?+n:(get(k,o,self)||0)+(op==='remove'?-1:1)*n,self);return;}
  if((m=l.match(/^scoreboard players operation (\S+) (\S+) (=|\+=|-=|\*=|\/=|<|>) (\S+) (\S+)$/))){const [,a,ao,op,b,bo]=m,x=get(a,ao,self)||0,y=get(b,bo,self);put(a,ao,op==='='?y:op==='+='?x+y:op==='-='?x-y:op==='*='?x*y:op==='/='?Math.floor(x/y):op==='<'?Math.min(x,y):Math.max(x,y),self);return;}
  throw Error(l);
 }
 for(const i of selected)cards[i].s.dd_selected=1;
 if(observe){fake['#type:dd_ctx']=observeType??type;call('bot/observe_'+observe,bot);}
 call(play?'bot/play':auction?'bot/bid':probe?'dialog/can_play':'bot/search',bot);
 const chosen=cards.filter(c=>c.s.dd_selected===1).map(c=>c.s.dd_rank);
 if(!auction&&!probe&&fake['#bot_found:dd_ctx']===1){call('rules/classify',bot);const t=fake['#type:dd_ctx'],n=fake['#n:dd_ctx'],h=fake['#high:dd_ctx'];assert.ok(t>0);assert.ok(type===0||(t===type&&n===len&&h>high)||(t===13&&type<13)||(t===14&&type<14));}else if(!auction&&!probe)assert.equal(chosen.length,0);
 return {plans:trace?plans:undefined,verifiedConstructions,turnAction:fake.turnAction,chosen,commands,canPlay:fake['#can_play:dd_ctx'],probe:fake['#bot_probe:dd_ctx'],cost:fake['#bot_best_cost:dd_ctx'],action:fake['#action:dd_ctx'],strength:fake['#bid_strength:dd_ctx'],unseen:fake['#unseen_single:dd_ctx'],pair:fake['#unseen_pair:dd_ctx'],observedPass:bot.s.dd_ai_pass,observedShape:bot.s.dd_ai_shape,observedChain:bot.s.dd_ai_chain};
}
assert.deepEqual(simulate([3,4,5,6,7]).chosen,[3,4,5,6,7]);
assert.deepEqual(simulate([3,3,4,4,5,5]).chosen,[3,3,4,4,5,5]);
assert.deepEqual(simulate([3,3,3,4,4,4,8,9]).chosen,[3,3,3,4,4,4,8,9]);
assert.deepEqual(simulate([3,3,3,3,6,9],{type:1,len:1,high:5}).chosen,[6]);
assert.deepEqual(simulate([6,9,14],{type:1,len:1,high:5,enemy:1}).chosen,[14]);
assert.deepEqual(simulate([6,9,14],{type:1,len:1,high:5,lord:2,last:3}).chosen,[9]);
assert.deepEqual(simulate([14],{type:1,len:1,high:5,lord:2,last:3}).chosen,[14]);
assert.deepEqual(simulate([3,3,3,3,5],{type:2,len:2,high:14}).chosen,[3,3,3,3]);
assert.deepEqual(simulate([16,17],{type:13,len:4,high:15}).chosen,[16,17]);
let seed=12345,maxCommands=0,verifiedRandomCandidates=0,ordinaryReplies=0,ordinaryPasses=0;
const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
for(let i=0;i<500;i++){
 const deck=Array.from({length:52},(_,j)=>3+Math.floor(j/4)).concat([16,17]);
 const h=[];for(let j=0;j<8+rnd(13);j++)h.push(deck.splice(rnd(deck.length),1)[0]);
 const follow=i%3,high=5+rnd(10);
 const r=simulate(h,{type:follow,len:follow?follow:0,high,enemy:1+rnd(8)});
 maxCommands=Math.max(maxCommands,r.commands);verifiedRandomCandidates+=r.verifiedConstructions;
 if(follow) {ordinaryReplies++;if(!r.chosen.length)ordinaryPasses++;}
 if(follow===0)assert.ok(r.chosen.length>0);
 // A natural single/pair costs no destructive split and must remain playable,
 // regardless of the number of groups still in hand.
 if(follow&&r.chosen.length===0&&h.some(rank=>rank>high&&h.filter(v=>v===rank).length===follow&&rank<16))
  assert.equal(simulate(h,{type:follow,len:follow,high,probe:true}).canPlay,1,'Strategic pass must not become a false cannot-play result');
}
const worst=simulate([3,3,3,4,4,4,5,5,5,6,6,6,7,7,7,8,8,8,16,17]);maxCommands=Math.max(maxCommands,worst.commands);
assert.ok(maxCommands<60000,'Bounded command count: '+maxCommands);
console.log('PASS: real bot and classification commands; combinations, bomb preservation, teammate passing, emergency blocking, legal random replies; max '+maxCommands+' interpreted commands.');

// 玩家窗口不能把农民队友让牌策略当成“要不起”，并须恢复选牌。
for(const options of [{lord:2,last:3},{lord:2,last:2},{lord:1,last:2}]){const r=simulate([3,3,5,6,6,7,9,9,9,11,11,12,13,13,14,15,15],{...options,type:1,len:1,high:4,probe:true,selected:[2,3]});assert.equal(r.canPlay,1);assert.deepEqual(r.chosen,[5,6]);assert.equal(r.probe,0);}
assert.equal(simulate([3,3,4],{type:1,len:1,high:14,lord:2,last:3,probe:true}).canPlay,0);
assert.equal(simulate([3,3,3,3,5],{type:2,len:2,high:14,lord:2,last:3,probe:true}).canPlay,1);
assert.equal(simulate([16,17,5],{type:13,len:4,high:15,lord:2,last:3,probe:true}).canPlay,1);
console.log('PASS: 玩家能压单4、队友/对手身份、真实无牌可压、炸弹/王炸应牌和已有选牌恢复。');

// 普通局面仅炸弹/王炸能压时可主动不出，玩家仍可合法出牌。
const bombHand=[3,3,3,3,5,7,9,11,13];
const rocketHand=[3,5,7,9,11,16,17];
for(const hand of [bombHand,rocketHand]){
 assert.deepEqual(simulate(hand,{type:2,len:2,high:15,enemy:8}).chosen,[]);
 assert.equal(simulate(hand,{type:2,len:2,high:15,enemy:8,probe:true}).canPlay,1);
 assert.ok(simulate(hand,{type:2,len:2,high:15,enemy:1}).chosen.length>=2);
 assert.ok(simulate(hand,{type:2,len:2,high:15,enemy:2}).chosen.length>=2);
 assert.ok(simulate(hand).chosen.length>0,'领出不能为了保炸而不出');
}
assert.deepEqual(simulate(bombHand,{type:1,len:1,high:6,enemy:8}).chosen,[7]);
// 唯一可压单张来自完整炸弹或王炸时，平时不拆，紧急时仍拦截。
const splitBomb=[15,15,15,15,3,5,7];
assert.deepEqual(simulate(splitBomb,{type:1,len:1,high:14,enemy:8}).chosen,[]);
assert.deepEqual(simulate(splitBomb,{type:1,len:1,high:14,enemy:1}).chosen,[15]);
assert.deepEqual(simulate([3,5,7,9,11,16,17],{type:1,len:1,high:15,enemy:8}).chosen,[]);
assert.deepEqual(simulate([3,3,3,3],{type:2,len:2,high:15,enemy:8}).chosen,[3,3,3,3]);
console.log('PASS: 非紧急保炸/保王、保留普通应牌、报单报双拦截、残局出炸、领出与玩家合法性不受影响。');

// 主动领出应先处理小散牌，不能把报双拦截权重误用为领出对2。
for(const enemy of [2,8]){
 assert.deepEqual(simulate([3,15,15],{enemy}).chosen,[3]);
 assert.deepEqual(simulate([3,4,15,15],{enemy}).chosen,[3]);
 assert.deepEqual(simulate([3,14,14],{enemy}).chosen,[3]);
 assert.deepEqual(simulate([3,5,7,15,15],{enemy}).chosen,[3]);
}
assert.deepEqual(simulate([3,15,15],{enemy:1}).chosen,[15,15],'报单时避免小单直接放走对手');
assert.deepEqual(simulate([15,15]).chosen,[15,15],'可直接出完的大对子不保留');
assert.deepEqual(simulate([3,15,15],{type:2,len:2,high:14,enemy:2}).chosen,[15,15],'跟牌仍应使用对2拦截');
assert.deepEqual(simulate([10,11,12,13,14]).chosen,[10,11,12,13,14],'整手顺子不受控制牌惩罚');
console.log('PASS: 领出先处理小单、保留A/2控制牌、报单非单张领出、报双跟牌拦截和直接出完。');

// Strength bidding runs actual auction decision functions; rule submission is a spy.
const weak=[3,4,6,7,9,10,11,12,12,13,13,4,6,8,8,10,11];
const medium=[3,3,4,4,5,6,7,8,9,10,11,12,13,14,14,15,17];
const strong=[3,3,3,3,5,6,7,8,9,10,11,12,14,15,15,16,17];
assert.equal(simulate(medium,{auction:true}).action,202);
assert.equal(simulate([3,3,4,4,5,6,7,8,9,10,11,12,13,14,14,15,12],{auction:true}).action,201);
for(const [h,a] of [[weak,200],[strong,203]])assert.equal(simulate(h,{auction:true}).action,a);
assert.equal(simulate(strong,{auction:true,bid:2}).action,203);
assert.equal(simulate(weak,{auction:true,bid:1}).action,200);
assert.equal(simulate(weak,{auction:true,bidmode:1}).action,206);
assert.equal(simulate(strong,{auction:true,bidmode:1}).action,204);
assert.equal(simulate(strong,{auction:true,bidmode:1,bid:1}).action,205);
// Sparse/nonconsecutive seats, wraparound, next-seat teammate feeding.
assert.deepEqual(simulate([3,8,14],{lord:3,enemy:1}).chosen,[3]);
assert.deepEqual(simulate([6,9,14],{enemy:1}).chosen,[14]);
assert.deepEqual(simulate([3,8,14],{seats:[8,2,5],lord:5,enemy:1}).chosen,[3]);
// The upstream farmer tops, downstream farmer uses the cheapest adequate reply.
const topHand=[9,12,14,3,5,7];

assert.deepEqual(simulate(topHand,{lord:2,last:2,type:1,len:1,high:8}).chosen,[9]);
assert.deepEqual(simulate(topHand,{lord:3,last:3,type:1,len:1,high:8}).chosen,[9]);
// Public discard accounting: A is now the highest outstanding single and pair.
const gone=[15,15,15,15,16,17];
const known=simulate([3,14,14],{discards:gone});
assert.equal(known.unseen,14);assert.equal(known.pair,14);
// Hidden ranks have no influence: only public counts and observations are read.
assert.deepEqual(simulate(topHand,{lord:2,hiddenRank:3}),simulate(topHand,{lord:2,hiddenRank:17}));
console.log('PASS: hand-strength auctions, seating/wraparound, teammate feeding, upstream blocking and public-only memory.');

const flexiblePairPlans=simulate([8,9,10,11,12,13,13,14,14],{type:2,len:2,high:10,trace:true});
assert.ok(flexiblePairPlans.plans.some(p=>JSON.stringify(p.cards)==='[13,13]'));
assert.ok(flexiblePairPlans.plans.some(p=>JSON.stringify(p.cards)==='[14,14]'));
// A threatened landlord can justify covering a low teammate card; otherwise yield.
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:3}).chosen,[12]);
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:3,mate:1}).chosen,[]);
// Higher cards exhausted: retain initiative and leave a legal one-move finish.
const noBombs=[...gone,...Array.from({length:11},(_,i)=>i+3)];
assert.deepEqual(simulate([3,4,5,6,7,14,14],{discards:noBombs}).chosen,[14,14]);
assert.deepEqual(simulate([3,4,5,6,7,14,14]).chosen,[3,4,5,6,7]);
console.log('PASS: pair initiative follows public control evidence; selective teammate covering.');

assert.deepEqual(simulate([3,8,14],{lord:3,enemy:1,mate:1}).chosen,[3]);

assert.equal(simulate([3],{type:1,len:1,high:14,observe:'pass'}).observedPass,14);
assert.equal(simulate([3],{type:1,len:1,high:14,lord:2,last:3,observe:'pass'}).observedPass,undefined,'农民让队友不作为缺大牌的证据');
const invalidated=simulate([3],{type:2,len:2,high:10,observe:'play',history:{1:{dd_ai_pass:14}}});
assert.equal(invalidated.observedPass,0);assert.equal(invalidated.observedShape,2);
assert.equal(simulate([3]).unseen,17,'其他桌的公开弃牌也不能进入本桌记忆');
for(const objective of ['dd_ai_shape','dd_ai_pass','dd_ai_chain']){
 assert.ok(read('load').some(l=>l===`scoreboard objectives add ${objective} dummy`));
 assert.ok(read('deal/start').some(l=>l.includes(`set @s ${objective} 0`)));
 assert.ok(fs.readFileSync('data/cardtable/function/uninstall/finish.mcfunction','utf8').includes(`scoreboard objectives remove ${objective}`));
}
for(const name of fs.readdirSync('data/doudizhu/function/bot').filter(n=>n.endsWith('.mcfunction'))){
 const source=fs.readFileSync('data/doudizhu/function/bot/'+name,'utf8');
 for(const m of source.matchAll(/\bfunction doudizhu:([a-z0-9_/]+)/g))assert.ok(fs.existsSync('data/doudizhu/function/'+m[1]+'.mcfunction'));
}
console.log('PASS: pass evidence stays soft, later plays invalidate it, table isolation, reload/deal/uninstall lifecycle and function references.');

// Opening follow-up must not pass merely because many groups remain in hand.
const opening=[3,3,5,6,6,7,9,9,9,11,11,12,13,13,14,15,15];
assert.deepEqual(simulate(opening,{type:1,len:1,high:4}).chosen,[5]);
assert.ok(simulate(opening,{type:2,len:2,high:10}).chosen.length>0);

assert.equal(simulate(opening,{type:1,len:1,high:4,play:true}).turnAction,'action/play');
assert.equal(simulate(opening,{type:2,len:2,high:10,play:true}).turnAction,'action/play');
assert.equal(simulate([3,3,4],{type:1,len:1,high:14,play:true}).turnAction,'action/pass');
console.log('PASS: opening single/pair replies, 500 random legal-and-available replies and bot/play submission; no shape-score-induced passing.');

// Cover only when the control gain and continuation justify the resource cost.
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:17,discards:gone}).chosen,[12]);
assert.deepEqual(simulate([9,9,12,12,14,14,3,5],{lord:2,last:3,type:2,len:2,high:8,enemy:17,discards:gone}).chosen,[]);

assert.deepEqual(simulate([3,5,9],{lord:2,last:3,type:1,len:1,high:4,enemy:17}).chosen,[9],'中等单牌也能提高地主接牌门槛，不要求完全封死');
assert.deepEqual(simulate([3,3,3,3,6,9],{lord:2,last:3,type:1,len:1,high:4,enemy:17}).chosen,[9],'可用独立9施压并保留完整炸弹');
assert.deepEqual(simulate([3,3,3,3,4,4],{lord:2,last:3,type:1,len:1,high:5,enemy:1}).chosen,[3,3,3,3],'地主报单时可以炸弹拦截');
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:12,enemy:17}).chosen,[],'让队友已出的大牌');
assert.deepEqual(simulate(topHand,{lord:3,last:2,type:1,len:1,high:8,enemy:17}).chosen,[],'地主下家让队友控制');
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:17,mate:2}).chosen,[],'保护队友报双');
assert.deepEqual(simulate(topHand,{seats:[8,2,5],lord:2,last:5,type:1,len:1,high:8,enemy:17,discards:gone}).chosen,[12],'座号回绕时仍能辨认地主上家');
assert.equal(simulate([3,5,9],{lord:2,last:3,type:1,len:1,high:4,enemy:17,probe:true}).canPlay,1,'玩家合法性不继承顶牌门槛');
assert.equal(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:17,play:true,discards:gone}).turnAction,'action/play');
console.log('PASS: upstream covers teammate low singles/pairs in opening; protects teammate finish/high cards, avoids weak overcalls and nonurgent bombs, permits emergency bombs, respects seating and player legality.');

// Middle-card pressure and expensive structural/control consumption differ.
const coverOpts={lord:2,last:3,type:1,len:1,high:8,enemy:17};
assert.deepEqual(simulate(topHand,{...coverOpts,discards:gone}).chosen,[12],'选择Q施压，保留真正的控制牌A');
assert.deepEqual(simulate(topHand,coverOpts).chosen,[12],'未知高牌多不等于不能用Q适度顶牌');
assert.deepEqual(simulate([3,5,7,9,14,14],coverOpts).chosen,[],'平时不拆对A去顶');
assert.deepEqual(simulate([3,5,7,14,14,14],coverOpts).chosen,[],'平时不拆三A去顶');
assert.deepEqual(simulate([3,10,11,12,13,14],coverOpts).chosen,[],'平时保留10到A的完整顺子');
assert.deepEqual(simulate(topHand,{...coverOpts,history:{2:{dd_ai_pass:8}}}).chosen,[],'地主曾放过同样大小的单牌，降低顶牌收益');
const exhausted=Array.from({length:6},(_,i)=>i+10).flatMap(r=>[r,r,r,r]).concat([16,17]);
assert.deepEqual(simulate([3,5,9],{...coverOpts,high:4,discards:exhausted}).chosen,[9],'已知高牌耗尽时9也能有效顶牌');
const allAbove=Array.from({length:9},(_,i)=>i+9).flatMap(r=>Array.from({length:(r<16?4:1)-topHand.filter(v=>v===r).length},()=>r));
assert.deepEqual(simulate(topHand,{...coverOpts,discards:allAbove}).chosen,[],'队友牌已无同类应牌威胁时无需盖牌');
assert.deepEqual(simulate([3,3,4,4,5,5,14,14],{lord:2,last:3,type:2,len:2,high:8,enemy:1}).chosen,[14,14],'公开确定两手获胜时可以超过通常让队友的偏好');
console.log('PASS: cover decision varies with public threats, pass evidence, pair/triple/straight integrity and actual landlord reply capacity.');

assert.deepEqual(simulate([3,12,12,13,13,14,14],{...coverOpts,type:2,len:2}).chosen,[],'保留三连对，不轻易抽走末尾对A');
assert.deepEqual(simulate([3,5,7,12,12,12,13,13,13],coverOpts).chosen,[],'保留飞机，不轻易拆三张顶单');
assert.deepEqual(simulate([3,5,7,9,14,14],{...coverOpts,enemy:1}).chosen,[14],'地主报单时允许为拦截付出拆对代价');
let maxCoverCommands=0;
for(let i=0;i<64;i++){
 const deck=Array.from({length:52},(_,j)=>3+Math.floor(j/4)).concat([16,17]);
 const h=[];for(let j=0;j<17;j++)h.push(deck.splice(rnd(deck.length),1)[0]);
 const t=1+i%2;
 const r=simulate(h,{lord:2,last:3,type:t,len:t,high:8,enemy:19,mate:16});
 maxCoverCommands=Math.max(maxCoverCommands,r.commands);
}
assert.ok(maxCoverCommands<60000,'Bounded inference/shape cover evaluation: '+maxCoverCommands);
console.log('PASS: consecutive pairs/airplanes kept intact unless urgency justifies splits; 64 varied covering hands, max '+maxCoverCommands+' commands.');

// Avoid cashing a triple+pair and stranding the unrelated low singleton.
assert.deepEqual(simulate([3,6,6,6,9,9],{enemy:17}).chosen,[3,6,6,6]);
// Upstream position alone does not justify A over a perfectly adequate 9.
assert.deepEqual(simulate(topHand,{lord:2,last:2,type:1,len:1,high:4,enemy:17}).chosen,[5]);

const scatterLead=simulate([3,6,6,6,9,9],{enemy:17}).chosen;
const afterLead=[3,6,6,6,9,9];for(const rank of scatterLead)afterLead.splice(afterLead.indexOf(rank),1);
assert.deepEqual(simulate(afterLead,{enemy:17}).chosen,[9,9],'三带小单后保留对子收尾');
assert.deepEqual(simulate([3,6,6,6,9,9],{type:5,len:5,high:5,enemy:17}).chosen,[6,6,6,9,9],'必须跟三带二时仍合法应牌');
for(const options of [{lord:1,last:2},{lord:2,last:2},{lord:3,last:3}])
 assert.deepEqual(simulate([5,9,12,14,15,17],{...options,type:1,len:1,high:4,enemy:17,mate:17}).chosen,[5],'对手牌多且有低耗应牌时不无谓消耗控制牌');
assert.deepEqual(simulate(topHand,{lord:2,last:2,type:1,len:1,high:8,enemy:1}).chosen,[14],'报单仍应拿大牌拦截');
assert.deepEqual(simulate([3,3,4,4,6,6,14],{type:1,len:1,high:8,enemy:17}).chosen,[14],'只有A可跟时不被节约权重误判成无牌可出');
const residualStraight=simulate([3,4,5,6,7,9,9,9,12,12],{enemy:17}).chosen;
assert.ok(JSON.stringify(residualStraight)===JSON.stringify([3,4,5,6,7])||JSON.stringify(residualStraight)===JSON.stringify([9,9,9,12,12]),'完整顺子里的单牌不应误判为孤立小单');
console.log('PASS: triple-wing sequencing avoids stranding small singles; ordinary replies conserve A/2/jokers while emergency blocks, forced replies and surviving straights remain valid.');

// Alternative wings preserve the whole remaining sequence, instead of always taking the lowest wing.
assert.deepEqual(simulate([3,4,5,6,7,9,9,9,12],{type:4,len:4,high:8,enemy:17}).chosen,[9,9,9,12]);
assert.deepEqual(simulate([3,3,4,4,5,5,9,9,9,12,12],{type:5,len:5,high:8,enemy:17}).chosen,[9,9,9,12,12]);
console.log('PASS: finalists compare three whole-hand decompositions, initiative and alternative single/pair wings preserving residual straights and consecutive pairs.');

// Test a family of complete multi-turn sequences rather than one K-pair example.
for(const options of [{lord:1,last:2},{lord:2,last:2},{lord:3,last:3}]){
 for(const hand of [[3,8,8,13,13],[3,5,8,8,10,10,13,13],[3,7,7,10,10,13,13,14,14],[3,5,13,13]]){
  const remaining=[...hand],played=[];let sawPair=false;
  while(remaining.length){
   const move=simulate(remaining,{...options,enemy:17,mate:17,discards:played}).chosen;
   assert.ok(move.length>0);
   if(move.length===1&&move[0]<=5)assert.equal(sawPair,false,'Unforced lead should not cash pairs then strand low singles: '+hand);
   if(move.length===2&&move[0]===move[1])sawPair=true;
   for(const rank of move){remaining.splice(remaining.indexOf(rank),1);played.push(rank);}
  }
 }
}
const diverse=simulate([3,5,7,9,9,13,13],{enemy:17,mate:17,trace:true});
assert.ok(diverse.plans.some(p=>p.cards.length===1)&&diverse.plans.some(p=>p.cards.length===2),'Finalists include another card type even when top three initial scores are singles');
assert.deepEqual(simulate([3,4,5,6,7,9,9,9,17],{type:4,len:4,high:8,enemy:17}).chosen,[9,9,9,17],'A lone joker may be a useful wing when the whole remaining straight is preserved');
console.log('PASS: full multi-turn mixed-hand sequences across landlord/farmer roles, finalist card-type diversity and lone-joker wing planning.');

const heldBomb=[3,3,3,3,5,7,9,11,13];
const passPlan=simulate(heldBomb,{type:2,len:2,high:15,enemy:17,trace:true});
assert.deepEqual(passPlan.chosen,[]);
assert.ok(passPlan.plans.some(p=>p.cards.length===4),'Bomb reaches full planning before pass is chosen');
assert.equal(simulate(heldBomb,{type:2,len:2,high:15,enemy:17,probe:true}).canPlay,1);
assert.ok(simulate([3,8,8,13,13],{enemy:1,mate:17}).chosen.length===2,'Report-single threats still justify leading a pair');
assert.equal(simulate([13,13],{enemy:17}).chosen.length,2,'Complete hand wins before resource reservation');
assert.deepEqual(simulate([3,3,4,4,5,5],{enemy:17}).chosen,[3,3,4,4,5,5],'Whole consecutive pairs remain valid');
console.log('PASS: '+verifiedRandomCandidates+' constructed random candidates match official rules; legal response detection stays separate from strategic passing.');

assert.deepEqual(simulate([3,5,8,8,14,14],{lord:2,last:3,type:2,len:2,high:8,enemy:1}).chosen,[],'地主无法跟对子且没有确定收尾计划时仍让队友');

// Old hard gates used to hide these publicly provable two-move wins.
const noOtherBombs=[...Array.from({length:12},(_,i)=>i+4),16,17];
assert.deepEqual(simulate([3,3,3,3,4,5,6,7,8],{type:2,len:2,high:14,enemy:17,discards:noOtherBombs}).chosen,[3,3,3,3],'非紧急炸弹也可为确定两手收尾夺权');
const noHigherTriples=Array.from({length:6},(_,i)=>i+10).flatMap(r=>[r,r]).concat([16,17]);
const expensivePlan=simulate([3,4,5,6,7,8,9,9,9,9],{type:3,len:3,high:8,enemy:17,discards:noHigherTriples,trace:true});
assert.ok(expensivePlan.plans.some(p=>JSON.stringify(p.cards)==='[9,9,9]'&&p.turns===1&&p.replies===0),'高拆牌代价的三张应牌仍参与确定两手收尾规划');
assert.ok(expensivePlan.chosen.length===3||expensivePlan.chosen.length===4,'三张和炸弹都可确定两手收尾，均为有效选择');
assert.deepEqual(simulate(topHand,{lord:2,last:3,type:1,len:1,high:8,enemy:1,mate:1}).chosen,[14],'地主下一手可能直接出完时，不能只因队友报单便机械让牌');

const openingCover={lord:2,last:3,type:1,len:1,high:4,enemy:17};
const continuationHand=[3,3,3,5,5,13,15];
assert.deepEqual(simulate(continuationHand,openingCover).chosen,[13],'接管后能连贯处理整手牌，使用K顶住并保留2');
assert.equal(simulate(continuationHand,{...openingCover,play:true}).turnAction,'action/play');
assert.deepEqual(simulate(continuationHand,{...openingCover,seats:[8,2,5],last:5}).chosen,[13],'稀疏座次仍会合理顶牌');
assert.deepEqual(simulate([3,3,3,5,5,15],{lord:2,enemy:17}).chosen,[3,3,3,5,5],'对方放过后用完整三带对推进计划');
assert.deepEqual(simulate([3,4,5,6,7,12,13,15],openingCover).chosen,[12],'保留顺子、K和2，用独立Q适度顶牌');
assert.deepEqual(simulate([3,4,5,6,7,12,15],{lord:2,enemy:17}).chosen,[3,4,5,6,7],'拿回牌权后走完整顺子');
assert.deepEqual(simulate([3,5,7,15],{...openingCover,high:8}).chosen,[],'只有2可顶且后续都是弱单时，不为接管空耗控制牌');
console.log('PASS: purposeful upstream K cover preserves 2 and leads a complete triple/straight; fragile continuation can pass while urgent blocks remain available.');

const openingTen=[3,3,3,4,4,4,5,5,5,6,6,6,8,8,10,15,17];
const openingQueen=[3,3,4,4,5,5,6,6,7,8,9,10,12,13,14,15,16];
assert.deepEqual(simulate(openingTen,{...openingCover,enemy:20}).chosen,[10],'17张开局用独立10顶队友小单，保留飞机、对子、2和王');
assert.deepEqual(simulate(openingQueen,{...openingCover,enemy:20}).chosen,[12],'17张开局用Q施压，不需要直接顶2');
assert.deepEqual(simulate([3,3,3,5,5,10],openingCover).chosen,[10],'顶10后仍有三带对计划，不因存在更高暗牌就拒绝');
assert.deepEqual(simulate([3,3,3,5,5,12],openingCover).chosen,[12],'顶Q后仍有三带对计划');
assert.deepEqual(simulate([3,3,3,5,5,10,12,15],openingCover).chosen,[10],'10已经有效施压时不自动升级Q或2');
assert.deepEqual(simulate(openingTen,{...openingCover,mate:1}).chosen,[],'队友报单时仍优先保留其牌权');
assert.deepEqual(simulate(openingTen,{...openingCover,lord:3,last:2}).chosen,[],'地主下家保持让队友的区别');
assert.deepEqual(simulate(openingTen,{...openingCover,history:{2:{dd_ai_pass:4}}}).chosen,[],'地主已放过当前小单时降低无谓顶牌');
console.log('PASS: 17-card early pressure uses independent 10/Q, preserves control and combinations, respects partner finish and landlord pass evidence.');

// Cooperation includes taking a partner's lead to execute a safe multi-turn win.
for(const lord of [2,3]){
 const teamPair={lord,last:lord===2?3:2,type:2,len:2,high:4,enemy:lord===2?1:8,mate:lord===3?1:8};
 assert.deepEqual(simulate([5,5],teamPair).chosen,[5,5],'可直接出完时接队友对子');
 for(const initial of [[5,5,8,8,11,11],[3,5,5,8,8,11,11],[5,5,6,6,6,3,7,7,4,8,8],[5,5,3,17,8,8]]){
  let hand=[...initial],options=teamPair,steps=0;
  while(hand.length){
   const result=simulate(hand,{...options,play:true});
   assert.equal(result.turnAction,'action/play','安全收尾每一步必须实际提交');
   assert.ok(result.chosen.length>0,'地主报单时接管多手计划');
   if(result.chosen.length<hand.length&&result.chosen.length===1){
    const unseen=Array.from({length:15},(_,i)=>i+3).filter(r=>r>result.chosen[0]&&!hand.includes(r));
    assert.equal(unseen.length,0,'中途不能暴露可被地主压过的单张');
   }
   for(const rank of result.chosen)hand.splice(hand.indexOf(rank),1);
   options={...teamPair,type:0,len:0,high:0,last:1};
   assert.ok(++steps<=initial.length,'收尾计划必须终止');
  }
 }
 const vulnerable=simulate([3,4,5,5,8,8,11,11],{...teamPair,trace:true});
 assert.ok(vulnerable.plans.every(p=>p.score>-49000),'两张无法附带的弱单不能被误判为安全连出');
 const largerEnemy=simulate([5,5,8,8,11,11],{...teamPair,enemy:lord===2?2:8,mate:lord===3?2:8,trace:true});
 assert.ok(largerEnemy.plans.every(p=>p.score>-49000),'地主剩两张时不能假定所有对子安全');
}
console.log('PASS: partner pair takeover executes safe multi-turn wins in both farmer seats, including triple wings and final singles; unsafe singles and larger opponents are not certified.');

const tempoHand=[3,4,5,6,7,8,9,10,11,12,13,14,14,15,15,16,17];
const tempoReply={lord:1,last:2,type:1,len:1,high:6,enemy:6};
assert.deepEqual(simulate(tempoHand,tempoReply).chosen,[],'开局可以暂时保留组合');
assert.deepEqual(simulate(tempoHand,{...tempoReply,history:{2:{dd_ai_chain:3}}}).chosen,[14],'对方连续领出小单时拆对A接管，不继续静态保牌');
assert.deepEqual(simulate(tempoHand,{...tempoReply,enemy:3}).chosen,[14],'对方还剩3张就开始考虑拆牌拦截');
const edgeHand=[3,3,5,5,6,6,7,8,9,10,11];
const edgeReply=simulate(edgeHand,{...tempoReply,history:{2:{dd_ai_chain:3}},trace:true});
assert.deepEqual(edgeReply.chosen,[11],'选择顺子末端，避免拆掉更关键的中间牌');
assert.ok(edgeReply.plans.some(p=>p.cards.length===1&&p.cards[0]===11&&p.turns===4),'最佳余牌方案不能在初筛被挤掉');
const connectedBomb=[10,10,10,10,7,7,8,8,9,9,11,11,12,12,13,13];
assert.deepEqual(simulate(connectedBomb,{lord:1,last:2,type:2,len:2,high:8,enemy:3}).chosen,[10,10],'拆炸弹出对子，留下完整长连对，比直接整炸更连贯');
assert.deepEqual(simulate(splitBomb,{type:1,len:1,high:14,enemy:1,play:true}).chosen,[15],'拆炸弹的一张2足够拦截，保留三张带牌');
assert.equal(simulate(splitBomb,{type:1,len:1,high:14,enemy:1,play:true}).turnAction,'action/play');
const streakOpts={type:0,last:1,observe:'play',observeType:1,history:{1:{dd_ai_shape:1,dd_ai_chain:2}}};
assert.equal(simulate([3],streakOpts).observedChain,3,'双方放过后再次领出同牌型，公开连出计数增加');
assert.equal(simulate([3],{...streakOpts,observeType:2}).observedChain,1,'切换牌型重置连出证据');
assert.equal(simulate([3],{...streakOpts,last:2}).observedChain,1,'其他玩家接管后重置连出证据');
assert.equal(simulate([3],{...streakOpts,type:1}).observedChain,1,'普通跟牌不算无人拦截的连续领出');
assert.equal(simulate([3],{...streakOpts,history:{1:{dd_ai_shape:1,dd_ai_chain:40}}}).observedChain,4,'连出影响有上限');
const fullReply=simulate([...Array.from({length:15},(_,i)=>i+3),3,4,5,6,7],{...tempoReply,enemy:2,history:{2:{dd_ai_chain:3}}});
assert.ok(fullReply.chosen.length>0);assert.ok(fullReply.commands<60000,'20张跟单拆分评估必须有界');
console.log('PASS: rising enemy tempo triggers pair/straight splits; bomb singles/pairs compete with whole bombs, public streaks reset correctly and full-hand reply work is bounded.');
console.log('PASS: former bomb/split/friend early-return gates cannot hide provable finishes or immediate defensive replies.');

const brokenBombs=[15,16,17,3,5,6,7,8,9,10,11,12,13];
const controlFinish=[4,9,10,11,12,13,14,14,14,14];
assert.deepEqual(simulate(controlFinish,{type:2,len:2,high:5,enemy:6,discards:brokenBombs}).chosen,[14,14,14,14],'最大炸弹接对子，顺子控住再走小4');
assert.deepEqual(simulate([4,6,14,14,14,14],{enemy:8,discards:[15,16,17]}).chosen,[4],'安全保留最大炸弹回手，不直接四带二');
assert.deepEqual(simulate([4,6,14,14,14,14],{enemy:1,discards:[15,16,17]}).chosen,[4,6,14,14,14,14],'敌人可能直接走完时立即四带二获胜');
assert.deepEqual(simulate([3,3,5,5,7,7,9,9,11,11],{type:1,len:1,high:4,enemy:12}).chosen,[5],'全对子也会拆小对子争牌权');
const pairRoad=[3,3,5,5,7,7,9,9];
assert.deepEqual(simulate(pairRoad,{lord:2,history:{2:{dd_ai_shape:2,dd_ai_chain:3,dd_ai_pass:8}}}).chosen,[3],'地主连续打对又让单时，用拆单改变牌路');
assert.deepEqual(simulate(pairRoad,{lord:2}).chosen,[3,3],'缺乏证据时不假定地主全是对子');
const noControls=[3,4,5,6,7,8,9,10,11,12,13,15,15,15,15,16,17];
for(const lord of [2,3])assert.deepEqual(simulate([3,3,5,5,7,14],{lord,last:lord===2?3:2,type:1,len:1,high:4,enemy:8,discards:noControls,history:{[lord]:{dd_ai_pass:4}}}).chosen,[14],'地主让过队友的牌，自己可安全领路时仍会接管');
assert.deepEqual(simulate(bombHand,{type:2,len:2,high:15,enemy:17}).chosen,[],'对方余牌很多且没有收尾计划时保留炸弹');
console.log('PASS: multi-control runouts, safe bomb recapture for doubling, all-pair flexibility, public pair-road inference and active partner takeover.');

assert.deepEqual(simulate([6,14,14,14,14],{type:1,len:1,high:9,enemy:7,discards:[15,16,17,4]}).chosen,[14,14,14,14],'送小单被接后用保留炸弹回手');
assert.deepEqual(simulate([4,9,10,11,12,13],{enemy:6,discards:brokenBombs.concat([14,14,14,14])}).chosen,[9,10,11,12,13],'炸上对子后继续大顺，最后小4直接走完');
assert.deepEqual(simulate([4,6,14,14,14,14],{enemy:8}).chosen,[4,6,14,14,14,14],'未排除更大炸弹或王炸时直接获胜，不冒险追倍数');

// Complete plans retain bomb value and protection rather than splitting controls.
for(const enemy of [1,3,8]){
 const opts={enemy,discards:[16]};
 assert.deepEqual(simulate([15,15,15,15,5,5],opts).chosen,[15,15,15,15],'最大炸弹加对子：先炸再一手走对子');
 assert.deepEqual(simulate([5,5],{...opts,discards:[16,15,15,15,15]}).chosen,[5,5]);
}
assert.deepEqual(simulate([15,15,15,15,5,5],{enemy:3}).chosen,[15,15,15,15,5,5],'未排除王炸时不放弃立即获胜');
for(const lord of [1,2]){
 assert.deepEqual(simulate([6,7,16,17],{lord,enemy:1}).chosen,[7],'对手报单时先尝试较大的弱单，保留王炸');
 assert.deepEqual(simulate([6,16,17],{lord,enemy:1,discards:[7]}).chosen,[16,17],'7未被接管后出王炸，再用6结束');
 assert.deepEqual(simulate([6],{lord,enemy:1,discards:[7,16,17]}).chosen,[6]);
}
for(const discards of [[],Array.from({length:12},(_,i)=>i+3)]){
 assert.deepEqual(simulate([15,15,15,15,16],{enemy:8,discards}).chosen,[15,15,15,15],'四个2加小王保留完整炸弹，不拆两次对2');
 assert.deepEqual(simulate([16],{enemy:8,discards:[...discards,15,15,15,15]}).chosen,[16]);
}
console.log('PASS: bomb-plus-pair multiplier finish, rocket protection across turns and intact quad-plus-joker finish; uncertain rocket still favors immediate victory.');
