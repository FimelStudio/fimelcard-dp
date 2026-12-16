"""本桌聊天、私密 actionbar、关键字幕、适量音画反馈。"""
from sanguosha_codegen import *
from sanguosha_catalog import CARDS,HEROES,SKILLS


def build():
    audio=json.loads((RP/'.source/sanguosha/audio_manifest.json').read_text(encoding='utf8'))
    available={r['key']:r for r in audio}
    put('feedback/notice',[
        'execute unless entity @s[tag=sgs.hud] run function sanguosha:hud/activate',
        '$data modify storage sanguosha:hud incoming set value $(text)',
        'execute store result storage sanguosha:hud panel int 1 run scoreboard players get @s sgs_panel',
        'function sanguosha:hud/store_notice with storage sanguosha:hud',
        'scoreboard players set @s sgs_notice 80',
        'function sanguosha:system/dirty',
    ])
    put('feedback/card',[
        'function sanguosha:history/action',
        '$data modify storage sanguosha:runtime action_name set value {text:""}',
        *[f'$execute if predicate {{condition:"minecraft:value_check",value:$(kind),range:{c["kind"]}}} run data modify storage sanguosha:runtime action_name.text set value "{c["name"]}"' for c in CARDS.values()],
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{S}",interpret:true}},{{text:" 使用了 ",color:"yellow"}},{{nbt:"action_name",storage:"sanguosha:runtime",interpret:true}}]',
        f'execute if entity {T} run tellraw {U} [{{text:"  目标：",color:"gray"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}}]',
        'function sanguosha:audio/card with storage sanguosha:runtime frame',
    ])
    put('feedback/response',[
        'function sanguosha:history/response',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 打出 ",color:"aqua"}},{{nbt:"response.label",storage:"sanguosha:runtime"}}]',
        'function sanguosha:audio/response with storage sanguosha:runtime response',
    ])
    put('feedback/skill',[
        '$data modify storage sanguosha:runtime announced_skill set from storage sanguosha:catalog skills[{key:"$(key)"}]',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 发动 ",color:"light_purple"}},{{nbt:"announced_skill.name",storage:"sanguosha:runtime"}}]',
        '$function sanguosha:audio/skill_$(key)',
    ])
    put('feedback/prompt',[
        f'scoreboard players operation #prompt_seat sgs_ctx = {C} sgs_need',
        f'data modify storage sanguosha:hud prompt_text set from entity {C} data.sgs.prompt.prompt_text',
        f'execute as {U} if score @s sgs_seat = #prompt_seat sgs_ctx run function sanguosha:feedback/prompt_notice with storage sanguosha:hud',
    ])
    put('feedback/prompt_notice','$function sanguosha:feedback/notice {text:$(prompt_text)}')
    put('feedback/damage',[
        f'$tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 受到 $(amount) 点伤害",color:"red"}}]',
        f'scoreboard players operation #effect_seat sgs_ctx = {T} sgs_seat',
        f'execute as {U} if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/hurt_player',
    ])
    put('feedback/hurt_player',[
        'particle minecraft:damage_indicator ~ ~1 ~ 0.15 0.25 0.15 0.02 5 force @s',
        'playsound card:sanguosha.system.injure1 master @s ~ ~ ~ 0.55',
    ])
    put('feedback/heal',[
        'scoreboard players operation #effect_seat sgs_ctx = @s sgs_seat',
        f'execute as {U} if score @s sgs_seat = #effect_seat sgs_ctx at @s run particle minecraft:heart ~ ~1.3 ~ 0.15 0.1 0.15 0 3 force',
    ])
    put('feedback/dying',[
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 进入濒死，正在依次询问救援。",color:"red"}}]',
    ])
    put('feedback/death',[
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{T}",interpret:true}},{{text:" 阵亡。",color:"red"}}]',
        f'scoreboard players operation #effect_seat sgs_ctx = {T} sgs_seat',
        f'execute as {U} if score @s sgs_seat = #effect_seat sgs_ctx at @s run function sanguosha:feedback/dead_player',
        *[f'execute if score {T} sgs_hero matches {h["id"]} as {U} at @s run playsound card:sanguosha.death.{h["key"]} master @s ~ ~ ~ 0.65' for h in HEROES],
    ])
    put('feedback/dead_player',[
        'title @s times 5 70 15','title @s subtitle {text:"你已阵亡，可以继续观战。",color:"red"}','title @s title {text:" "}',
        'particle minecraft:smoke ~ ~1 ~ 0.25 0.3 0.25 0.01 8 force',
    ])
    put('feedback/victory',[
        'data modify storage sanguosha:runtime outcome set value {name:"本局结束"}',
        *[f'execute if score {C} sgs_win matches {i} run data modify storage sanguosha:runtime outcome.name set value "{name}"' for i,name in ((1,'红队获胜'),(2,'蓝队获胜'),(3,'反贼获胜'),(4,'主公与忠臣获胜'),(5,'内奸独自获胜'))],
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"outcome.name",storage:"sanguosha:runtime",interpret:true,color:"green"}}]',
        f'execute as {B} run function sanguosha:feedback/reveal_role',
        f'execute as {U} run function sanguosha:feedback/result_player',
    ])
    put('feedback/reveal_role',[
        'data modify storage sanguosha:runtime revealed set value {text:"未知",color:"yellow"}',
        *[f'execute if score @s sgs_role matches {i} run data modify storage sanguosha:runtime revealed set value '+js({'text':name,'color':color}) for i,name,color in ((1,'主公','red'),(2,'忠臣','yellow'),(3,'反贼','green'),(4,'内奸','blue'))],
        *[f'execute if score {C} sgs_mode matches 1 if score @s sgs_team matches {i} run data modify storage sanguosha:runtime revealed set value '+js({'text':name,'color':color}) for i,name,color in ((1,'红队','red'),(2,'蓝队','aqua'))],
        f'tellraw {U} [{{nbt:"data.sgs.name",entity:"@s",interpret:true}},{{text:" · ",color:"white"}},{{nbt:"data.sgs.hero.name",entity:"@s",interpret:true,color:"white"}},{{text:" · ",color:"white"}},{{nbt:"revealed",storage:"sanguosha:runtime",interpret:true}}]',
    ])
    put('feedback/result_player',[
        'function sanguosha:audio/stop_music',
        'scoreboard players operation #result_seat sgs_ctx = @s sgs_seat',
        'scoreboard players set #won sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = #result_seat sgs_ctx run function sanguosha:feedback/check_winner',
        'title @s times 10 100 20','title @s title {text:"三国杀 · 对局结束",color:"gold"}',
        'execute if score #won sgs_ctx matches 1 run title @s subtitle {text:"你所在的阵营获胜！",color:"green"}',
        'execute unless score #won sgs_ctx matches 1 run title @s subtitle {text:"本局惜败，下次再战。",color:"yellow"}',
        'execute if score #won sgs_ctx matches 1 at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.45',
        'execute unless score #won sgs_ctx matches 1 at @s run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 0.5',
        'execute if score #won sgs_ctx matches 1 at @s run particle minecraft:firework ~ ~1.5 ~ 0.2 0.3 0.2 0.02 12 force @s',
    ])
    put('feedback/check_winner',[
        *[f'execute if score {C} sgs_win matches {win} if score @s {field} matches {value} run scoreboard players set #won sgs_ctx 1' for win,field,value in ((1,'sgs_team','1'),(2,'sgs_team','2'),(3,'sgs_role','3'),(4,'sgs_role','1..2'),(5,'sgs_role','4'))],
    ])
    for c in CARDS.values():
        for gender in ('male','female'):
            name=f'sanguosha.card.{gender}.{c["key"]}'
            sound=name if name in available else 'sanguosha.card.common.'+('horse' if c['category'] in ('offhorse','defhorse') else c['category'] if c['category'] in ('armor','weapon') else 'chain')
            put(f'audio/card_{c["kind"]}_{gender}',f'execute as {U} at @s run playsound card:{sound} master @s ~ ~ ~ 0.65')
    put('audio/card',[
        f'$execute if data entity {S} data.sgs.hero{{gender:"female"}} run return run function sanguosha:audio/card_$(kind)_female',
        '$function sanguosha:audio/card_$(kind)_male',
    ])
    put('audio/response',[
        f'$execute if data entity {A} data.sgs.hero{{gender:"female"}} run return run function sanguosha:audio/card_$(kind)_female',
        '$function sanguosha:audio/card_$(kind)_male',
    ])
    for key in SKILLS:
        names=[name for name in available if name.startswith('sanguosha.skill.'+key) and name.removeprefix('sanguosha.skill.'+key) in ('','1','2','3')]
        lines=['scoreboard players set #voice sgs_ctx 1']
        if len(names)>1:lines=[f'execute store result score #voice sgs_ctx run random value 1..{len(names)}']
        lines += [f'execute if score #voice sgs_ctx matches {i+1} as {U} at @s run playsound card:{name} master @s ~ ~ ~ 0.65' for i,name in enumerate(names)]
        put('audio/skill_'+key,lines)
    # Streamed audio follows wall time, not world tick rate. Native stopwatches
    # provide a monotonic real clock, sampled at 20 units/second. Leave one
    # second for delivery/decoder startup before issuing another playsound.
    duration=available['sanguosha.system.background']['ticks']+20
    put('audio/clock',[
        'execute store success score #music_clock_exists sgs_ctx run stopwatch query sanguosha:music 20',
        'execute if score #music_clock_exists sgs_ctx matches 0 run stopwatch create sanguosha:music',
    ])
    put('audio/tick',[
        f'execute unless score {C} sgs_music matches 1 run return run function sanguosha:audio/stop_music',
        f'execute unless score {C} sgs_state matches 2 run return run function sanguosha:audio/stop_music',
        'execute unless score @s sgs_musicttl matches 1.. run return run function sanguosha:audio/start_music',
        'execute unless score @s sgs_musicat = @s sgs_musicat run return run function sanguosha:audio/start_music',
        'execute store result score #music_now sgs_ctx run stopwatch query sanguosha:music 20',
        'scoreboard players operation #music_elapsed sgs_ctx = #music_now sgs_ctx',
        'scoreboard players operation #music_elapsed sgs_ctx -= @s sgs_musicat',
        f'scoreboard players set @s sgs_musicttl {duration}',
        'scoreboard players operation @s sgs_musicttl -= #music_elapsed sgs_ctx',
        'execute unless score @s sgs_musicttl matches 1.. run function sanguosha:audio/start_music',
    ])
    put('audio/start_music',[
        'function sanguosha:audio/stop_music',
        'function sanguosha:audio/clock',
        f'execute if score {C} sgs_state matches 2 at @s run playsound card:sanguosha.system.background music @s ~ ~ ~ 0.22',
        f'execute if score {C} sgs_state matches 2 run scoreboard players set @s sgs_musicttl {duration}',
        f'execute if score {C} sgs_state matches 2 store result score @s sgs_musicat run stopwatch query sanguosha:music 20',
    ])
    put('audio/stop_music',[
        'stopsound @s music card:sanguosha.system.background',
        'scoreboard players set @s sgs_musicttl 0',
        'scoreboard players reset @s sgs_musicat',
    ])
    put('audio/pause',[
        'function sanguosha:system/context',f'execute as {U} run function sanguosha:audio/stop_music',
    ])
    put('audio/resume',[
        'function sanguosha:system/context',f'execute as {U} run function sanguosha:audio/tick',
    ])


if __name__=='__main__':build()
