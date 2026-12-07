"""Poker-style right-rotation interpolation, retaining table card entities."""
from pathlib import Path
import json

PACK = Path(__file__).resolve().parents[1]


def put(name, text):
    path = PACK/'data'/name
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text.strip()+'\n', encoding='utf8')


def build():
    path = PACK/'data/avalon/function/reveal/init.mcfunction'
    text = path.read_text(encoding='utf8')
    text = text.replace('item_display:"none"', 'item_display:"on_shelf"')
    text = text.replace('scale:[0.43f,0.43f,0.43f]', 'scale:[0.86f,0.86f,0.86f]')
    # on_shelf supplies the flat pose and 0.5 model scale, just as in Holdem.
    text = '\n'.join(line for line in text.splitlines() if 'transformation.left_rotation set value' not in line)
    for seat in range(1,9):
        q = ('0f,0f,0f,1f','0f,-0.7071068f,0f,0.7071068f','0f,1f,0f,0f','0f,0.7071068f,0f,0.7071068f')[(seat-1)//2]
        text += f'\nexecute if score @s av_seat matches {seat} run data modify entity @s transformation.left_rotation set value [{q}]'
    path.write_text(text+'\n', encoding='utf8')
    put('avalon/function/reveal/flip.mcfunction', '''
# Like liars_holdem:community/reveal_flop: rotate the existing card for 15 ticks.
data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{right_rotation:[0f,0f,-1f,0f]}}
''')
    path = PACK/'data/avalon/function/game/ending_tick.mcfunction'
    text = path.read_text(encoding='utf8')
    text = '\n'.join(line for line in text.splitlines() if not any(f'run function avalon:reveal/{name}' in line for name in ('lift','flip','lower')))
    line = 'execute if score @s av_timer matches 95 as @e[type=minecraft:item_display,tag=av.reveal] if score @s av_id = #reveal_table av_ctx run function avalon:reveal/flip'
    text = text.replace('execute if score @s av_timer matches ..0', line+'\nexecute if score @s av_timer matches ..0')
    path.write_text(text+'\n', encoding='utf8')
    for name in ('lift','lower'):
        put(f'avalon/function/reveal/{name}.mcfunction', '# Compatibility entry: reveal/flip now performs the complete in-place animation.\nreturn 0')

    put('skull/function/visual/card.mcfunction', '''
$data modify storage skull:visual card set from entity @s data.skull.seats.s$(seat).visible[$(index)]
$execute if data storage skull:visual card{model:"card:skull/back"} run data modify storage skull:visual card.model set value "card:skull/set$(seat)/back"
$data modify storage skull:visual card merge value {seat:$(seat),x:$(x),y:$(y),z:$(z),yaw:$(yaw)}
function skull:visual/sync_card with storage skull:visual card
''')
    put('skull/function/visual/sync_card.mcfunction', '''
tag @e[tag=sk.current_visual] remove sk.current_visual
$execute as @e[type=minecraft:item_display,tag=sk.visual,nbt={data:{skull_visual:{seat:$(seat),slot:$(slot)}}}] if score @s sk_id = #visual_table sk_ctx run tag @s add sk.current_visual
execute as @e[tag=sk.current_visual] run function skull:visual/update_card with storage skull:visual card
$execute unless entity @e[tag=sk.current_visual] positioned ~$(x) ~$(y) ~$(z) summon minecraft:item_display run function skull:visual/entity with storage skull:visual card
tag @e[tag=sk.current_visual] remove sk.current_visual
''')
    put('skull/function/visual/entity.mcfunction', '''
tag @s add sk.game_entity
tag @s add sk.visual
tag @s add sk.keep
scoreboard players operation @s sk_id = #visual_table sk_ctx
$data merge entity @s {data:{skull_visual:{layout:2,seat:$(seat),slot:$(slot),model:"$(model)"}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"$(model)"}},item_display:"on_shelf",Rotation:[$(yaw)f,0f],brightness:{block:15,sky:15},view_range:0.6f,shadow_radius:0f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,-1f,0f],scale:[0.68f,0.68f,0.68f]}}
''')
    put('skull/function/visual/update_card.mcfunction', '''
tag @s add sk.keep
# Migrate an already-running table once, without replacing its card entities.
$execute unless data entity @s data.skull_visual{layout:2} run tp @s ~$(x) ~$(y) ~$(z) $(yaw) 0
execute unless data entity @s data.skull_visual{layout:2} run scoreboard players set @s sk_timer 0
execute unless data entity @s data.skull_visual{layout:2} run data merge entity @s {data:{skull_visual:{layout:2}},item_display:"on_shelf",start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],scale:[0.68f,0.68f,0.68f],right_rotation:[0f,0f,-1f,0f]}}
$execute if data entity @s data.skull_visual{model:"$(model)"} run return 0
# Install the real model facing down; send at least one tick before turning it up.
data merge entity @s {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
$data modify entity @s item.components."minecraft:item_model" set value "$(model)"
$data modify entity @s data.skull_visual.model set value "$(model)"
scoreboard players set @s sk_timer 26
''')
    put('skull/function/visual/animate_tick.mcfunction', '''
scoreboard players remove @s sk_timer 1
execute if score @s sk_timer matches 24 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.14f,0f]}}
execute if score @s sk_timer matches 19 run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{right_rotation:[0f,0f,-1f,0f]}}
execute if score @s sk_timer matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0f,0f]}}
''')
    put('skull/function/visual/tick.mcfunction', '''
scoreboard players operation #visual_table sk_ctx = @s sk_id
execute as @e[type=minecraft:item_display,tag=sk.visual,scores={sk_timer=1..}] if score @s sk_id = #visual_table sk_ctx run function skull:visual/animate_tick
''')
    lines=['scoreboard players operation #visual_table sk_ctx = @s sk_id',
           'execute as @e[tag=sk.visual] if score @s sk_id = #visual_table sk_ctx run tag @s remove sk.keep']
    for capacity,centers in ((4,[(0,-.91),(.91,0),(0,.91),(-.91,0)]),
                             (8,[(-.6,-1.38),(.6,-1.38),(1.38,-.6),(1.38,.6),(.6,1.38),(-.6,1.38),(-1.38,.6),(-1.38,-.6)])):
        for seat,(cx,cz) in enumerate(centers,1):
            side=(seat-1)//(2 if capacity==8 else 1)
            for index in range(4):
                offset=(index-1.5)*.28
                dx,dz=((offset,0),(0,offset),(-offset,0),(0,-offset))[side]
                args=dict(seat=seat,index=index,x=round(cx+dx,3),z=round(cz+dz,3),y=1.055,yaw=(0,-90,180,90)[side])
                lines.append(f'execute if score @s ct_capacity matches {capacity} if data entity @s data.skull.seats.s{seat}.visible[{index}] at @s run function skull:visual/card '+json.dumps(args,separators=(',',':')))
    lines.append('execute as @e[tag=sk.visual,tag=!sk.keep] if score @s sk_id = #visual_table sk_ctx run kill @s')
    put('skull/function/visual/refresh.mcfunction','\n'.join(lines))
    path = PACK/'data/skull/function/tick.mcfunction'
    text = path.read_text(encoding='utf8')
    line = 'execute as @e[type=minecraft:marker,tag=sk.controller,scores={sk_state=1..7}] unless score @s ct_paused matches 1 at @s run function skull:visual/tick'
    if line not in text: text = text.replace('scoreboard players add #clock sk_ctx 1', line+'\nscoreboard players add #clock sk_ctx 1')
    path.write_text(text, encoding='utf8')
    # Keep the last flipped card long enough to finish its animation at game end.
    path = PACK/'data/skull/function/game/finish.mcfunction'
    text = path.read_text(encoding='utf8')
    guard = 'execute if data entity @s data.skull.finishing run return 0'
    if guard not in text: text = guard+'\n'+text
    text = text.replace('function skull:game/abort', 'data modify entity @s data.skull.finishing set value 1b\nscoreboard players set @s sk_state 6\nscoreboard players set @s sk_timer 20')
    text = text.replace('scoreboard players set @s sk_timer 20', 'scoreboard players set @s sk_timer 32')
    path.write_text(text, encoding='utf8')
    path = PACK/'data/skull/function/round/settle_tick.mcfunction'
    text = path.read_text(encoding='utf8')
    line = 'execute if data entity @s data.skull.finishing run return run function skull:game/abort'
    if line not in text: text = text.replace('function skull:player/audience', line+'\nfunction skull:player/audience')
    path.write_text(text, encoding='utf8')


if __name__ == '__main__':
    build()
