from pathlib import Path
import json,re,math
P=Path(__file__).resolve().parents[1];F=P/'data/avalon/function';B=P.parents[3]
def read(n):return (F/(n+'.mcfunction')).read_text(encoding='utf-8')
finish=read('game/finish')
assert finish.index('avalon:reveal/start')<finish.index('avalon:player/clear')
assert 'execute as @a[tag=av.audience]' in read('reveal/start')
uno=(P/'data/uno/function/visual/play.mcfunction').read_text(encoding='utf-8')
ours=read('reveal/player')
for seat in range(1,9):
 other=seat+1 if seat%2 else seat-1
 for condition in ('if','unless'):
  u=re.search(r'ct_capacity matches 8 '+condition+r' score @s ct_c'+str(other)+r' matches 1 if score #vis_seat un_ctx matches '+str(seat)+r' positioned ~([^ ]+) ~1.04 ~([^ ]+)',uno)
  a=re.search(condition+r' score #reveal_c'+str(other)+r' av_ctx matches 1 if score @s av_seat matches '+str(seat)+r' positioned ~([^ ]+) ~1.08 ~([^ ]+)',ours)
  assert u and a and tuple(map(float,u.groups()))==tuple(map(float,a.groups()))
  if condition=='unless':assert float(u.group(1 if seat<=2 or 5<=seat<=6 else 2))==0
# Check transformed north-face normal: back upward initially, front upward after flip.
qs=re.findall(r'left_rotation set value \[([^]]+)\]',read('reveal/init'))
assert len(qs)==8
for values in qs:
 x,y,z,w=[float(v.rstrip('f')) for v in values.split(',')]
 # Seat orientation now contributes only yaw; on_shelf supplies the flat pose.
 assert x==0 and z==0 and abs(y*y+w*w-1)<1e-6
assert 'item_display:"on_shelf"' in read('reveal/init')
assert 'right_rotation:[0f,0f,-1f,0f]' in read('reveal/flip')
assert 'interpolation_duration:15' in read('reveal/flip')
assert 'translation:' not in read('reveal/flip')
assert 'av_timer matches 95 as @e[type=minecraft:item_display,tag=av.reveal] if score @s av_id = #reveal_table av_ctx run function avalon:reveal/flip' in read('game/ending_tick')
assert 'reveal/lift' not in read('game/ending_tick') and 'reveal/lower' not in read('game/ending_tick')
assert 'tag @s add av.game_entity' in read('reveal/init')
assert 'av_timer matches ..0 run function avalon:game/abort' in read('game/ending_tick')
assert '@e[tag=av.game_entity] if score @s av_id = #table av_ctx run kill @s' in read('game/abort')
roles=['merlin','percival','loyalist','morgana','assassin','oberon','minion']
packs=[B/'resourcepacks/fimelcard-rp']
alternate=B/'resourcepacks/Fimel桌游馆'
if alternate.is_dir():packs.append(alternate)
for rp in packs:
 atlas=json.loads((rp/'assets/minecraft/atlases/items.json').read_text(encoding='utf-8'))
 assert any(s.get('resource')=='card:avalon/reveal_back' for s in atlas['sources'])
 for role in roles:
  model=json.loads((rp/f'assets/card/models/item/avalon/reveal/{role}.json').read_text(encoding='utf-8'))
  assert model['elements'][0]['faces']['north']['texture']=='#front'
  assert model['elements'][0]['faces']['south']['texture']=='#back'
  for path in model['textures'].values():assert (rp/('assets/'+path.replace(':','/textures/')+'.png')).exists()
print('PASS: all 8 UNO seat coordinates with single-chair centering, front/back normals, 7 role models, animation timing and scoped cleanup.')
