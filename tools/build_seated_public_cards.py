"""出包魔法师/命悬一线的已公开牌，按真实座位摆放。"""
import json
import math
from pathlib import Path

PACK=Path(__file__).resolve().parents[1]
SEATS={4:[(0,-.91,0),(.91,0,-90),(0,.91,180),(-.91,0,90)],
       8:[(-.85,-1.38,0),(.85,-1.38,0),(1.38,-.85,-90),(1.38,.85,-90),(.85,1.38,180),(-.85,1.38,180),(-1.38,.85,90),(-1.38,-.85,90)]}
def js(v):return json.dumps(v,ensure_ascii=False,separators=(',',':'))
def layout(game):
    out=[]
    for cap,seats in SEATS.items():
        for seat,(x,z,yaw) in enumerate([(0,0,0)]+seats):
            for count in range(1,(37 if game=='abraca' else 4)):
                positions=[];a=math.radians(yaw);q=math.sqrt(.5)
                for i in range(count):
                    cols=min(count,18);dx=(i%18-(cols-1)/2)*min(.28,.78/max(1,cols-1));dz=(i//18)*.34
                    positions.append(dict(x=round(x+dx*math.cos(a)+dz*math.sin(a),6),z=round(z-dx*math.sin(a)+dz*math.cos(a),6),
                        y=round(1.055+i*.001,6),yaw=yaw,slot=i,
                        qx=round(q*math.cos(a/2),8),qy=round(q*math.sin(a/2),8),qz=round(-q*math.sin(a/2),8),qw=round(q*math.cos(a/2),8)))
                out.append(f'data modify storage {game}:public layout.c{cap}.s{seat}.n{count} set value '+js(positions))
    return '\n'.join(out)+'\n'

def refresh(game):
    p='ab' if game=='abraca' else 'it';table='ab_id' if game=='abraca' else 'ct_id'
    tag='ab.public_card' if game=='abraca' else 'it.visual'
    text=[f'execute unless data storage {game}:public layout run function {game}:public/load',
          f'scoreboard players operation #pub_table {p}_ctx = @s {table}',
          f'execute as @e[type=minecraft:item_display,tag={tag}] if score @s {table} = #pub_table {p}_ctx run kill @s']
    if game=='abraca':text+=['execute unless data entity @s data.abraca.played run function abraca:public/migrate']
    text += [f'execute store result storage {game}:public args.cap int 1 run scoreboard players get @s ct_capacity']
    for seat in range(9):
        prefix=f'execute if score @s ct_capacity matches {4 if seat<=4 else 8}' if seat>4 else 'execute'
        text += [prefix+f' run function {game}:public/seat {{seat:{seat}}}'] if seat>4 else [f'function {game}:public/seat {{seat:{seat}}}']
    return '\n'.join(text)+'\n'

def normalize_public(game,name,text):
    if game not in ('abraca','ito'):return text
    if name==('public/refresh' if game=='abraca' else 'visual/refresh'):return refresh(game)
    if game=='abraca':
        hook='function abraca:public/record'
        anchor='tag @e[tag=ab.chosen,limit=1] add ab.played'
        if name=='action/success' and hook not in text:text=text.replace(anchor,anchor+'\n'+hook)
        if name in ('game/start','game/next_round') and 'function abraca:public/reset' not in text:
            text='function abraca:public/reset\n'+text
        if name=='game/resume' and 'function abraca:public/refresh' not in text:text='function abraca:public/refresh\n'+text
    return text


def build():
    from build_table_pause_guards import write_guarded
    def put(game,name,text):
        path=PACK/f'data/{game}/function/{name}.mcfunction';path.parent.mkdir(parents=True,exist_ok=True)
        write_guarded(path,text,encoding='utf8')
    for game in ('abraca','ito'):
        p='ab' if game=='abraca' else 'it';table='ab_id' if game=='abraca' else 'ct_id'
        hist='abraca.played' if game=='abraca' else 'ito.history'
        put(game,'public/load',layout(game))
        put(game,'public/seat',f'''data modify storage {game}:public pending set value []
$data modify storage {game}:public pending append from entity @s data.{hist}[{{seat:$(seat)}}]
execute unless data storage {game}:public pending[0] run return 0
execute store result storage {game}:public args.count int 1 run data get storage {game}:public pending
$data modify storage {game}:public args.seat set value $(seat)
function {game}:public/positions with storage {game}:public args
function {game}:public/loop
''')
        put(game,'public/positions',f'$data modify storage {game}:public positions set from storage {game}:public layout.c$(cap).s$(seat).n$(count)')
        put(game,'public/loop',f'''execute unless data storage {game}:public pending[0] run return 0
execute unless data storage {game}:public positions[0] run return 0
data modify storage {game}:public card set from storage {game}:public positions[0]
data modify storage {game}:public card merge from storage {game}:public pending[0]
function {game}:public/spawn with storage {game}:public card
data remove storage {game}:public pending[0]
data remove storage {game}:public positions[0]
function {game}:public/loop
''')
        model='card:abraca/spell_$(spell)' if game=='abraca' else 'card:ito/table/$(number)'
        if game=='abraca':
            transform='translation:[0f,0.026875f,0f],left_rotation:[$(qx)f,$(qy)f,$(qz)f,$(qw)f],right_rotation:[0f,1f,0f,0f]'
            rotation=''
        else:
            transform='translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]'
            rotation='Rotation:[$(yaw)f,0f],'
        tag='ab.public_card' if game=='abraca' else 'it.visual'
        tags=[tag,'ab.game_entity'] if game=='abraca' else [tag]
        put(game,'public/spawn',f'$execute positioned ~$(x) ~$(y) ~$(z) summon minecraft:item_display run function {game}:public/entity with storage {game}:public card')
        put(game,'public/entity',f'''scoreboard players operation @s {table} = #pub_table {p}_ctx
$data merge entity @s {{Tags:{js(tags)},data:{{public_card:{{seat:$(seat),slot:$(slot),model:"{model}"}}}},item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{model}"}}}},item_display:"none",{rotation}brightness:{{block:15,sky:15}},view_range:1f,shadow_radius:0f,transformation:{{{transform},scale:[0.43f,0.43f,0.43f]}}}}
''')
        target='public/refresh' if game=='abraca' else 'visual/refresh'
        put(game,target,refresh(game))
    put('abraca','public/reset','''scoreboard players operation #pub_table ab_ctx = @s ct_id
execute as @e[tag=ab.public_card] if score @s ab_id = #pub_table ab_ctx run kill @s
data modify entity @s data.abraca.played set value []
''')
    put('abraca','public/record','''execute unless data entity @s data.abraca.played run function abraca:public/migrate
# chosen已改为played；迁移时已包含它，避免重载旧局的第一次施法重复。
execute store result storage abraca:public entry.spell int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_spell
execute store result storage abraca:public entry.seat int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_owner
execute store result storage abraca:public entry.id int 1 run scoreboard players get @e[tag=ab.chosen,limit=1] ab_card
function abraca:public/append with storage abraca:public entry
function abraca:public/refresh
''')
    put('abraca','public/append','''$execute if data entity @s data.abraca.played[{id:$(id)}] run return 0
data modify entity @s data.abraca.played append from storage abraca:public entry
''')
    put('abraca','public/migrate','''data modify entity @s data.abraca.played set value []
scoreboard players operation #pub_table ab_ctx = @s ab_id
tag @e[tag=ab.public_controller] remove ab.public_controller
tag @s add ab.public_controller
execute as @e[type=minecraft:marker,tag=ab.played] if score @s ab_id = #pub_table ab_ctx run function abraca:public/migrate_one
tag @s remove ab.public_controller
''')
    put('abraca','public/migrate_one','''execute store result storage abraca:public entry.spell int 1 run scoreboard players get @s ab_spell
execute store result storage abraca:public entry.seat int 1 run scoreboard players get @s ab_owner
execute store result storage abraca:public entry.id int 1 run scoreboard players get @s ab_card
data modify entity @e[tag=ab.public_controller,limit=1] data.abraca.played append from storage abraca:public entry
''')
    for name in ('action/success','game/start','game/next_round','game/resume'):
        path=PACK/f'data/abraca/function/{name}.mcfunction'
        put('abraca',name,normalize_public('abraca',name,path.read_text(encoding='utf8')))
    # 只扩充新增展示的卸载项，保留清单中的其他游戏修改。
    path=PACK/'tools/uninstall_manifest.json';manifest=json.loads(path.read_text(encoding='utf8'))
    additions={'storages':['abraca:public','ito:public'],'tags':['ab.public_card','ab.public_controller']}
    for key,values in additions.items():
        for value in values:
            if value not in manifest[key]:manifest[key].append(value)
    path.write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    root=PACK/'data/cardtable/function/uninstall'
    path=root/'entities.mcfunction';text=path.read_text(encoding='utf8')
    for tag in additions['tags']:
        line=f'kill @e[type=!minecraft:player,tag={tag}]'
        if line not in text:text+=line+'\n'
    path.write_text(text,encoding='utf8')
    path=root/'step.mcfunction';lines=path.read_text(encoding='utf8').splitlines()
    for index,line in enumerate(lines):
        if line.startswith('data modify storage cardtable:uninstall queue set value [') and 'abraca:' in line:
            prefix,raw=line.split(' set value ',1);queue=json.loads(raw)
            for value in additions['storages']:
                if not any(item['id']==value for item in queue):queue.append({'id':value})
            lines[index]=prefix+' set value '+js(queue)
    path.write_text('\n'.join(lines)+'\n',encoding='utf8')


if __name__=='__main__':build()
