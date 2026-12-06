// 只读检查图标选游界面，不调用依赖个人桌面素材的图标生成器。
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import assert from 'node:assert/strict';

const read=n=>fs.readFileSync('data/cardtable/function/'+n+'.mcfunction','utf8').replace(/\r\n/g,'\n');
const names=['Fast Card','赌命德州扑克','花火','出包魔法师','瞎掰王','谍报风云','临界点','问非所答','骷髅牌','斗地主','UNO','国际象棋','中国象棋','五子棋','飞行棋','阿瓦隆','情书','掼蛋','命悬一线','围棋','卡坦岛','璀璨宝石','胡闹运动会'];
names.push('\u4e09\u56fd\u6740');
const ids=names.map((_,i)=>i+1),count=ids.length,highest=Math.max(...ids);
const rp=path.resolve('../../../..','resourcepacks/fimelcard-rp');
const font=JSON.parse(fs.readFileSync(path.join(rp,'assets/card/font/game_icons.json'),'utf8'));
const bitmaps=font.providers.filter(p=>p.type==='bitmap');
const space=font.providers.find(p=>p.type==='space');
assert.equal(bitmaps.length,count);assert.ok(space);
const allChars=new Set();

// 解码RGBA PNG，以真实透明边界验证切片字距；无需额外图片库。
function rgbaPng(file){
 const data=fs.readFileSync(file);
 assert.equal(data.subarray(0,8).toString('hex'),'89504e470d0a1a0a',file);
 let pos=8,width,height,channels;const compressed=[];
 while(pos<data.length){
  const length=data.readUInt32BE(pos),kind=data.toString('ascii',pos+4,pos+8),part=data.subarray(pos+8,pos+8+length);
  if(kind==='IHDR'){
   width=part.readUInt32BE(0);height=part.readUInt32BE(4);
   assert.equal(part[8],8);assert.equal(part[9],6);assert.equal(part[12],0);channels=4;
  }
  if(kind==='IDAT')compressed.push(part);
  pos+=length+12;
 }
 const raw=zlib.inflateSync(Buffer.concat(compressed)),stride=width*channels,pixels=Buffer.alloc(stride*height);
 assert.equal(raw.length,(stride+1)*height);
 for(let y=0;y<height;y++){
  const filter=raw[y*(stride+1)];assert.ok(filter<=4);
  for(let x=0;x<stride;x++){
   const a=x>=channels?pixels[y*stride+x-channels]:0,b=y?pixels[(y-1)*stride+x]:0,c=y&&x>=channels?pixels[(y-1)*stride+x-channels]:0;
   let predicted=0;
   if(filter===1)predicted=a;
   if(filter===2)predicted=b;
   if(filter===3)predicted=Math.floor((a+b)/2);
   if(filter===4){const p=a+b-c,pa=Math.abs(p-a),pb=Math.abs(p-b),pc=Math.abs(p-c);predicted=pa<=pb&&pa<=pc?a:pb<=pc?b:c;}
   pixels[y*stride+x]=(raw[y*(stride+1)+1+x]+predicted)&255;
  }
 }
 return {width,height,pixels};
}

for(const id of ids){
 const provider=bitmaps.find(p=>p.file===`card:gui/game_icons/${id}.png`);assert.ok(provider,'缺少图标字体映射 '+id);
 assert.equal(provider.height,9);assert.equal(provider.ascent,8);assert.equal(provider.chars.length,8);
 const image=rgbaPng(path.join(rp,`assets/card/textures/gui/game_icons/${id}.png`));
 assert.equal(image.width,256);assert.equal(image.height,256);
 const columns=[...provider.chars[0]].length,cellWidth=image.width/columns,cellHeight=image.height/provider.chars.length;
 assert.ok(cellWidth<=256&&cellHeight<=256,'FontTexture原始字形切片不能超过256');
 for(let strip=0;strip<8;strip++){
  const ch=String.fromCodePoint(0xE600+id*8+strip),gap=String.fromCodePoint(0xE800+id*8+strip);
  assert.equal(provider.chars[strip],ch);assert.ok(!allChars.has(ch));allChars.add(ch);
  let right=0;
  for(let y=strip*32;y<(strip+1)*32;y++)for(let x=0;x<256;x++)if(image.pixels[(y*256+x)*4+3])right=Math.max(right,x+1);
  assert.ok(right>0,'图标切片不能全透明');
  const advance=Math.floor(right*provider.height/cellHeight+.5)+1;
  assert.equal(advance+space.advances[gap],76,'72像素图标的边缘间距必须为4像素');
 }
}
for(let row=1;row<4;row++){
 const variant=JSON.parse(fs.readFileSync(path.join(rp,`assets/card/font/game_icons/row_${row}.json`),'utf8'));
 const images=variant.providers.filter(p=>p.type==='bitmap');assert.equal(images.length,count);
 for(const provider of images){
  const original=bitmaps.find(p=>p.file===provider.file);
  assert.deepEqual(provider,{...original,ascent:original.ascent-row*4});
 }
 assert.deepEqual(variant.providers.at(-1),{type:'reference',id:'card:game_icons'});
}

const text=c=>c?.text??c?.fallback??'';
let iconCount=0,sliceCount=0;
const languages=['zh_cn','en_us'].map(locale=>JSON.parse(fs.readFileSync(path.join(rp,`assets/card/lang/${locale}.json`),'utf8')));
function translated(node){
 if(!node||typeof node!=='object')return;
 if(node.translate)for(const lang of languages)assert.ok(lang[node.translate],`Missing translation: ${node.translate}`);
 for(const value of Object.values(node))if(typeof value==='object')translated(value);
}
for(const cap of [4,8]){
 const src=read('menu/picker/show'+cap),dialog=JSON.parse(src.slice(src.indexOf('{')));
 const meta=JSON.parse(fs.readFileSync(`docs/game-icons/picker${cap}-original.json`,'utf8'));
 const labels=new Map(meta.actions.map(a=>[Number(a.action.command.match(/p(\d+)/)[1]),a.label]));
 assert.equal(dialog.type,'minecraft:notice');assert.equal(dialog.pause,false);assert.equal(dialog.after_action,'none');
 assert.equal(dialog.action.action.command,'trigger ct_ui_close set 1');
 assert.equal(dialog.body.length,3);
 assert.equal(dialog.body[0].contents.click_event.command,'trigger ct_game_pick set $(about)');
 assert.equal(dialog.body[0].contents.hover_event.action,'show_text');
 assert.equal(dialog.body[1].contents.extra[1].text,'\n');
 assert.equal(dialog.body[1].contents.extra[3].text,'\n');
 assert.equal(text(dialog.title),`\u9009\u62e9\u6e38\u620f \u00b7 ${cap}\u4eba\u684c`);
 for(const [row,base,length] of [[0,30,3],[1,40,9]]){
  const options=dialog.body[1].contents.extra[row*2].extra;
  assert.equal(options.length,length);assert.equal(options[0].color,'gold');assert.equal(options[0].bold,true);
  assert.equal(options[0].click_event,undefined);
  for(let n=1;n<length;n++){
   assert.equal(options[n].color,'aqua');
   assert.equal(options[n].click_event.command,`trigger ct_game_pick set $(f${base+n})`);
  }
 }
 const block=dialog.body[2];
 assert.equal(block.type,'minecraft:plain_message');assert.equal(block.width,466);
 const pieces=block.contents.extra;let offset=0;
 for(let row=0;row<Math.ceil(count/6);row++){
  const rowIds=ids.slice(row*6,row*6+6),font='card:game_icons'+(row?`/row_${row}`:'');
  if(row)assert.equal(pieces[offset++].text,'\n');
  for(let strip=0;strip<8;strip++){
   for(const id of rowIds){
    const tile=pieces[offset++],gap=pieces[offset++];
    assert.equal(tile.text,String.fromCodePoint(0xE600+id*8+strip));assert.equal(tile.font,font);
    assert.equal(tile.color,'white');assert.equal(tile.shadow_color,0);
    assert.equal(tile.click_event.command,`trigger ct_game_pick set $(p${id})`);
    assert.equal(text(tile.hover_event.value),text(labels.get(id)));
    assert.equal(gap.text,String.fromCodePoint(0xE800+id*8+strip));assert.equal(gap.click_event,undefined);
    sliceCount++;
   }
   if(strip<7)assert.equal(pieces[offset++].text,'\n');
  }
  iconCount+=rowIds.length;
 }
 for(let n=0;n<Math.ceil((Math.ceil(count/6)-1)*4/9);n++)
  assert.deepEqual(pieces[offset++],{text:'\n'+String.fromCodePoint(0xEFFF),font:'card:game_icons'});
 assert.equal(offset,pieces.length);
 translated(dialog);
}
const open=read('menu/picker/open'),handle=read('menu/picker/handle');
assert.match(open,/players add #pick_nonce ct_ctx 100/);
assert.equal((open.match(/store result storage cardtable:picker p\d+ int 1/g)||[]).length,count);
assert.match(open,/ct_pick_table = @s ct_id/);assert.match(open,/ct_pick_base = #pick_nonce ct_ctx/);
assert.match(open,/function cardtable:menu\/picker\/filters/);
assert.match(open,/prepare8 with storage cardtable:picker/);assert.match(open,/prepare4 with storage cardtable:picker/);
assert.match(handle,/ct_pick_table = @s ct_id/);assert.match(handle,/scores=\{ct_state=0\}.*ct_id = #pick_table ct_ctx/);
assert.ok(handle.indexOf('reset @s ct_game_pick')<handle.indexOf('menu/picker/apply_filter'));
assert.match(handle,/function cardtable:menu\/picker\/validate/);
assert.match(handle,/unless score #pick_allowed ct_ctx matches 1 run return/);
assert.match(read('menu/next_game'),/ct_pick_kind 0/);assert.match(read('menu/next_game'),/ct_pick_count 0/);
for(let n=0;n<8;n++)assert.ok(read('menu/picker/append_icon').includes(`candidate.slices[${n}][]`));
assert.match(read('menu/picker/append_icon'),/#pick_col ct_ctx matches 6/);
assert.match(read('menu/picker/eligible'),/candidate.players.p\$\(filter_count\)/);
for(const key of ['ct_pick_kind','ct_pick_count']){
 assert.ok(read('menu/picker/load').includes(`objectives add ${key} dummy`));
 assert.ok(read('uninstall/finish').includes(`objectives remove ${key}`));
}
console.log(`Passed: ${count} PNG/font mappings, shared PNGs with 4px gaps, ${iconCount} icons / ${sliceCount} clickable slices, six-column layout, both filters, translations and server validation hooks. Real clicks: python tools/test_game_picker_icons.py`);
