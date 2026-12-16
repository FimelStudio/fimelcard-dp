"""按桌隔离的开局、角色冻结、选将、重连恢复与结束清理。"""
from sanguosha_codegen import *
from sanguosha_catalog import IDENTITIES,HEROES
from build_sanguosha_cards import prompt


def build():
    put('session/count_living',[
        'scoreboard players set #sgs_expected ct_ctx 0',
        'scoreboard players set #session_online ct_ctx 0',
        'execute as @e[type=minecraft:marker,tag=sgs.part,scores={sgs_alive=1}] if score @s ct_id = #session_table ct_ctx run function sanguosha:session/count_member',
        'scoreboard players operation @s ct_expected = #sgs_expected ct_ctx',
    ])
    put('session/count_member',[
        'scoreboard players add #sgs_expected ct_ctx 1',
        'execute if data entity @s data.sgs.uuid run function sanguosha:session/count_online with entity @s data.sgs',
    ])
    put('session/count_online',[
        '$execute as @a[tag=ct.player,tag=!ct.rejoining] if data entity @s {UUID:$(uuid)} if score @s ct_id = #session_table ct_ctx if score @s ct_session = #session_id ct_ctx run scoreboard players add #session_online ct_ctx 1',
    ])
    put('system/load',[
        *[f'scoreboard objectives add {n} dummy' for n in ['sgs_ctx',*OBJECTIVES]],
        'scoreboard objectives add sgs_drop minecraft.dropped:minecraft.paper',
        'scoreboard objectives add sgs_ui trigger',
        'scoreboard players add #load sgs_ctx 1',
        'scoreboard players set #minus_one sgs_ctx -1',
        'function sanguosha:visual/load',
        'function sanguosha:team/load',
        'function sanguosha:settings/load',
        'function sanguosha:catalog/load','function sanguosha:skill/specifications',
        *[f'execute in minecraft:{dim} as @e[type=minecraft:marker,tag=sgs.controller] at @s run function sanguosha:system/restore' for dim in ('overworld','the_nether','the_end')],
    ])
    put('system/tick',[
        'execute as @a[scores={sgs_settings=1..}] at @s run function sanguosha:settings/save',
        *[f'execute in minecraft:{dim} as @e[type=minecraft:marker,tag=sgs.controller,scores={{ct_state=1}}] at @s run function sanguosha:engine/tick' for dim in ('overworld','the_nether','the_end')],
        'execute as @a[tag=sgs.player,scores={sgs_ui=1..}] at @s run function sanguosha:ui/receive',
        'execute as @a[tag=sgs.player,tag=ct.player] at @s run function sanguosha:input/tick',
        *[f'execute in minecraft:{dim} as @e[type=minecraft:item,nbt={{Item:{{components:{{"minecraft:custom_data":{{sanguosha:{{mirror:1b}}}}}}}}}}] at @s run function sanguosha:input/drop' for dim in ('overworld','the_nether','the_end')],
        *[f'execute in minecraft:{dim} as @e[type=minecraft:interaction,tag=sgs.hit] if data entity @s interaction at @s run function sanguosha:visual/click' for dim in ('overworld','the_nether','the_end')],
    ])
    put('settings/defaults',[
        'execute unless score @s sgs_mode matches 0..1 run scoreboard players set @s sgs_mode 0',
        'execute unless score @s sgs_teams matches 0..1 run scoreboard players set @s sgs_teams 0',
        'execute unless score @s sgs_aimmode matches 0..1 run scoreboard players set @s sgs_aimmode 0',
        'execute unless score @s sgs_music matches 0..1 run scoreboard players set @s sgs_music 1',
        'execute unless score @s sgs_heromode matches 0..1 run scoreboard players set @s sgs_heromode 0',
    ])
    put('game/init_table',[
        'tag @s add sgs.controller','function sanguosha:settings/defaults',
        'execute unless score @s sgs_epoch matches 1.. run scoreboard players set @s sgs_epoch 1',
        'execute if score @s ct_state matches 0 run scoreboard players set @s sgs_state 0',
        'execute if score @s ct_state matches 0 at @s run function sanguosha:visual/lobby',
    ])
    put('game/start',[
        'function sanguosha:game/init_table','function sanguosha:system/context',
        'scoreboard players set #start_ok sgs_ctx 1',
        'execute if score @s sgs_mode matches 0 unless score @s ct_joined matches 5..8 run scoreboard players set #start_ok sgs_ctx 0',
        'execute if score @s sgs_mode matches 1 unless score @s ct_joined matches 2 run function sanguosha:game/check_team_count',
        'execute unless score #start_ok sgs_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {text:"[三国杀] 身份局需要5～8人；团战需要2、4、6或8人。请调整人数或游戏设置。",color:"red"}',
        'execute unless score #start_ok sgs_ctx matches 1 run return fail',
        'scoreboard players set #online sgs_ctx 0','scoreboard players set #blocked sgs_ctx 0',
        'execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx run scoreboard players add #online sgs_ctx 1',
        *[f'execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx if items entity @s hotbar.{i} * run scoreboard players set #blocked sgs_ctx 1' for i in range(9)],
        'execute unless score #online sgs_ctx = @s ct_joined run return fail',
        'execute if score #blocked sgs_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {text:"[三国杀] 请所有玩家先腾空快捷栏，保留主物品栏中的普通物品即可。",color:"red"}',
        'execute if score #blocked sgs_ctx matches 1 run return fail',
        f'execute as {B} run kill @s',
        'data modify entity @s data.sgs set value {deck:[],discard:[],processing:[],queue:[],suspended:{},attacks:{},market:[],hero_pool:[],draft:{}}',
        'data modify storage sanguosha:shuffle pool set from storage sanguosha:catalog cards','function sanguosha:deck/shuffle',
        'data modify entity @s data.sgs.deck set from storage sanguosha:shuffle output',
        'data modify entity @s data.sgs.hero_pool set from storage sanguosha:catalog heroes',
        'scoreboard players set @s sgs_state 2','scoreboard players set @s sgs_phase 0',
        'scoreboard players set @s sgs_setup 1','scoreboard players set @s sgs_turn 0',
        'scoreboard players set @s sgs_wait 0','scoreboard players set @s sgs_win 0',
        'scoreboard players set @s sgs_seq 0','scoreboard players set @s sgs_finish 0',
        'scoreboard players set @s sgs_clock 0','scoreboard players set @s sgs_direction 1',
        'scoreboard players operation @s sgs_count = @s ct_joined',
        'scoreboard players set #join_order sgs_ctx 0',
        *[f'execute as @a[tag=ct.player,scores={{ct_seat={seat}}}] if score @s ct_id = #table sgs_ctx at @s run function sanguosha:player/join' for seat in range(1,9)],
        'function sanguosha:system/context',
        'execute if score @s sgs_mode matches 0 run function sanguosha:setup/identities',
        'execute if score @s sgs_mode matches 1 run function sanguosha:setup/teams',
        'execute if score @s sgs_mode matches 1 if score @s sgs_count matches 6 run function sanguosha:team/draft_start',
        'execute unless score @s sgs_mode matches 1 run function sanguosha:setup/hero_next',
        'execute if score @s sgs_mode matches 1 unless score @s sgs_count matches 6 run function sanguosha:setup/hero_next',
        'scoreboard players set @s ct_start 1','function sanguosha:system/bump',
        tell('请先选将。手牌可直接使用快捷栏；出牌与弃牌会按当前阶段核验。'),
    ])
    put('game/check_team_count',[
        'execute unless score @s ct_joined matches 4 unless score @s ct_joined matches 6 unless score @s ct_joined matches 8 run scoreboard players set #start_ok sgs_ctx 0',
    ])
    resource('loot_table','player_name',{'pools':[{'rolls':1,'entries':[{'type':'minecraft:item','name':'minecraft:paper','functions':[{'function':'minecraft:set_name','entity':'this','name':{'selector':'@s'}}]}]}]})
    put('player/join',[
        'tag @s add sgs.player','scoreboard players operation @s sgs_table = @s ct_id',
        'scoreboard players operation @s sgs_seat = @s ct_seat',
        'scoreboard players operation @s sgs_order = #join_order sgs_ctx',
        'scoreboard players set @s sgs_alive 1','scoreboard players set @s sgs_step 0',
        'scoreboard players reset @s sgs_prompt_epoch',
        *[f'scoreboard players set @s {key} 0' for key in ('sgs_drop','sgs_ui','sgs_cast','sgs_hint','sgs_notice','sgs_aimttl','sgs_aim','sgs_pick','sgs_selected','sgs_musicttl')],
        'function sanguosha:name/capture',
        'tag @e[tag=sgs.new] remove sgs.new',
        'summon minecraft:marker ~ ~ ~ {Tags:["sgs.part","sgs.new"],data:{sgs:{hand:[],equipment:{},judges:[],used:[],hero:{},name:{text:"玩家"},profile:{}}}}',
        *[f'scoreboard players operation @e[type=minecraft:marker,tag=sgs.new,limit=1] {key} = @s {value}' for key,value in [('ct_id','ct_id'),('sgs_table','sgs_table'),('sgs_seat','sgs_seat'),('sgs_order','sgs_order')]],
        'data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.uuid set from entity @s UUID',
        'data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.profile.id set from entity @s UUID',
        'data modify entity @e[type=minecraft:marker,tag=sgs.new,limit=1] data.sgs.name set from storage sanguosha:runtime name',
        'execute as @e[type=minecraft:marker,tag=sgs.new,limit=1] run function sanguosha:player/part_init',
        'tag @e[tag=sgs.new] remove sgs.new','scoreboard players add #join_order sgs_ctx 1',
    ])
    put('player/part_init',[
        *[f'scoreboard players set @s {key} 0' for key in ('sgs_hero','sgs_role','sgs_team','sgs_leader','sgs_chain','sgs_face','sgs_acted','sgs_chosen','sgs_dying','sgs_slash','sgs_slashany','sgs_drunk','sgs_luoyi','sgs_wineused')],
        'scoreboard players set @s sgs_alive 1',
    ])
    resolver='@e[type=minecraft:item_display,tag=sgs.name_resolver,limit=1]'
    put('name/capture',[
        'kill @e[type=minecraft:item_display,tag=sgs.name_resolver]',
        'summon minecraft:item_display ~ ~ ~ {Tags:["sgs.name_resolver"],view_range:0f}',
        f'loot replace entity {resolver} contents loot sanguosha:player_name',
        f'data modify storage sanguosha:runtime name set from entity {resolver} item.components."minecraft:custom_name"',
        f'kill {resolver}',
    ])
    put('setup/identities',[
        *[f'execute if score @s sgs_count matches {count} run data modify storage sanguosha:shuffle pool set value '+js([('lord','loyalist','rebel','renegade').index(role)+1 for role in roles]) for count,roles in IDENTITIES.items()],
        'function sanguosha:deck/shuffle',
        f'execute as {B} run function sanguosha:setup/assign_role',
    ])
    put('setup/assign_role',[
        'execute store result score @s sgs_role run data get storage sanguosha:shuffle output[0]',
        'data remove storage sanguosha:shuffle output[0]',
        f'execute if score @s sgs_role matches 1 run scoreboard players operation {C} sgs_turn = @s sgs_seat',
        'function sanguosha:setup/announce_role',
    ])
    put('setup/announce_role',[
        'scoreboard players operation #role_seat sgs_ctx = @s sgs_seat',
        *[f'execute if score @s sgs_role matches {n} as {U} if score @s sgs_seat = #role_seat sgs_ctx run tellraw @s '+js({'text':'[三国杀] 你的身份：'+name+'。'+task,'color':color}) for n,name,color,task in ((1,'主公','gold','保护自己，与忠臣一起消灭反贼和内奸。你先选择武将。'),(2,'忠臣','yellow','保护主公，消灭反贼和内奸；你的身份暂不公开。'),(3,'反贼','red','消灭主公；你的身份暂不公开。'),(4,'内奸','light_purple','成为唯一存活者；你的身份暂不公开。'))],
    ])
    put('setup/teams',[
        f'scoreboard players operation #half sgs_ctx = {C} sgs_count',
        'scoreboard players set #two sgs_ctx 2','scoreboard players operation #half sgs_ctx /= #two sgs_ctx',
        'data modify storage sanguosha:shuffle pool set value []',
        'scoreboard players set #team_build sgs_ctx 0',
        'function sanguosha:setup/team_pool','function sanguosha:deck/shuffle',
        f'execute as {B} run function sanguosha:setup/assign_team',
        f'execute as {B} if score @s sgs_order matches 0 run scoreboard players operation {C} sgs_turn = @s sgs_seat',
    ])
    put('setup/team_pool',[
        'execute if score #team_build sgs_ctx >= #half sgs_ctx run return 0',
        'data modify storage sanguosha:shuffle pool append value 1','data modify storage sanguosha:shuffle pool append value 2',
        'scoreboard players add #team_build sgs_ctx 1','function sanguosha:setup/team_pool',
    ])
    put('setup/assign_team',[
        f'execute if score {C} sgs_teams matches 0 store result score @s sgs_team run data get storage sanguosha:shuffle output[0]',
        f'execute if score {C} sgs_teams matches 0 run data remove storage sanguosha:shuffle output[0]',
        f'execute if score {C} sgs_teams matches 1 if score @s sgs_order < #half sgs_ctx run scoreboard players set @s sgs_team 1',
        f'execute if score {C} sgs_teams matches 1 if score @s sgs_order >= #half sgs_ctx run scoreboard players set @s sgs_team 2',
    ])
    put('setup/hero_next',[
        'scoreboard players set #hero_seat sgs_ctx 0',
        f'execute as {B} if score @s sgs_seat = {C} sgs_turn run scoreboard players operation #hero_start sgs_ctx = @s sgs_order',
        'scoreboard players set #hero_offset sgs_ctx 0',
        *['execute if score #hero_seat sgs_ctx matches 0 run function sanguosha:setup/hero_scan']*8,
        'execute if score #hero_seat sgs_ctx matches 0 run return run function sanguosha:setup/selection_done',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get #hero_seat sgs_ctx',
        'function sanguosha:queue/context with storage sanguosha:runtime frame',
        'function sanguosha:setup/hero_offer with storage sanguosha:runtime frame',
    ])
    put('setup/hero_scan',[
        'scoreboard players operation #hero_order sgs_ctx = #hero_start sgs_ctx',
        'scoreboard players operation #hero_order sgs_ctx += #hero_offset sgs_ctx',
        f'scoreboard players operation #hero_order sgs_ctx %= {C} sgs_count',
        f'execute as {B} if score @s sgs_chosen matches 0 if score @s sgs_order = #hero_order sgs_ctx run scoreboard players operation #hero_seat sgs_ctx = @s sgs_seat',
        'scoreboard players add #hero_offset sgs_ctx 1',
    ])
    put('setup/hero_offer',[
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 正在选择武将，请稍候。",color:"yellow"}}]',
        f'data modify storage sanguosha:shuffle pool set from entity {C} data.sgs.hero_pool',
        'function sanguosha:deck/shuffle',
        'data modify storage sanguosha:runtime frame.choices set value []',
        *[f'execute if data storage sanguosha:shuffle output[{i}] run data modify storage sanguosha:runtime frame.choices append from storage sanguosha:shuffle output[{i}]' for i in range(3)],
        f'execute if score {A} sgs_role matches 1 run function sanguosha:setup/lord_choices',
        f'execute if score {C} sgs_heromode matches 1 run data modify storage sanguosha:runtime frame.choices set from entity {C} data.sgs.hero_pool',
        *prompt('hero','选择你的武将。身份只向自己展示，主公身份公开。','setup/hero_chosen','setup/hero_first',actor='$(actor)'),
    ])
    put('setup/lord_choices',[
        'data modify storage sanguosha:runtime frame.choices set value []',
        *[f'execute if data entity {C} data.sgs.hero_pool[{{key:"{key}"}}] run data modify storage sanguosha:runtime frame.choices append from entity {C} data.sgs.hero_pool[{{key:"{key}"}}]' for key in ('caocao','liubei','sunquan')],
        *[f'execute unless data storage sanguosha:runtime frame.choices[4] run function sanguosha:setup/lord_extra {{index:{i}}}' for i in range(len(HEROES))],
    ])
    put('setup/lord_extra',[
        '$data modify storage sanguosha:runtime lord_extra set from storage sanguosha:shuffle output[$(index)]',
        'function sanguosha:setup/lord_add with storage sanguosha:runtime lord_extra',
    ])
    put('setup/lord_add',[
        '$execute unless data storage sanguosha:runtime frame.choices[{id:$(id)}] run data modify storage sanguosha:runtime frame.choices append from storage sanguosha:runtime lord_extra',
    ])
    put('setup/hero_first',[
        'data modify storage sanguosha:runtime frame.offered_card set from storage sanguosha:runtime frame.choices[0].id',
        'function sanguosha:setup/hero_chosen with storage sanguosha:runtime frame',
    ])
    put('setup/hero_chosen',[
        f'$execute unless data entity {C} data.sgs.hero_pool[{{id:$(offered_card)}}] run return 0',
        f'$data modify entity {A} data.sgs.hero set from entity {C} data.sgs.hero_pool[{{id:$(offered_card)}}]',
        f'$data remove entity {C} data.sgs.hero_pool[{{id:$(offered_card)}}]',
        f'$scoreboard players set {A} sgs_hero $(offered_card)',
        'function sanguosha:setup/apply_hero',
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 unless score {C} sgs_heromode matches 1 run return run function sanguosha:team/place_next',
        'function sanguosha:setup/hero_next',
    ])
    put('setup/selection_done',[
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 if score {C} sgs_heromode matches 1 run return run function sanguosha:team/ask_start',
        'function sanguosha:setup/deal',
    ])
    put('setup/apply_hero',[
        f'execute store result score {A} sgs_maxhp run data get entity {A} data.sgs.hero.hp',
        f'execute if score {C} sgs_mode matches 0 if score {A} sgs_role matches 1 run scoreboard players add {A} sgs_maxhp 1',
        f'execute if score {C} sgs_mode matches 1 if score {C} sgs_count matches 6 if score {A} sgs_leader matches 1 run scoreboard players add {A} sgs_maxhp 1',
        f'scoreboard players operation {A} sgs_hp = {A} sgs_maxhp',
        f'data modify entity {A} data.sgs.kingdom set value {{key:""}}',
        f'data modify entity {A} data.sgs.kingdom.key set from entity {A} data.sgs.hero.kingdom',
        f'scoreboard players set {A} sgs_chosen 1',
        f'tellraw {U} [{{text:"[三国杀] ",color:"gold"}},{{nbt:"data.sgs.name",entity:"{A}",interpret:true}},{{text:" 选择了 ",color:"yellow"}},{{nbt:"data.sgs.hero.name",entity:"{A}",interpret:true,color:"white"}}]',
        'function sanguosha:system/bump',
    ])
    put('setup/deal',[
        f'scoreboard players set {C} sgs_setup 0',
        f'execute as {B} run function sanguosha:deck/draw {{n:4}}',
        'data modify storage sanguosha:runtime frame set value '+js(FRAME),
        'data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/begin"',
        f'execute store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get {C} sgs_turn',
        f'scoreboard players set {C} sgs_round 1',
        'function sanguosha:queue/copy','function sanguosha:system/bump',
    ])
    put('system/restore',[
        'execute if score @s ct_state matches 0 if score @s ct_game matches 24 at @s run return run function sanguosha:visual/lobby',
        'execute unless score @s ct_state matches 1 run return 0',
        'function sanguosha:system/context',
        'function sanguosha:system/bump',
        'function sanguosha:visual/clear',
        'function sanguosha:visual/refresh',
        f'execute as {U} run function sanguosha:player/restore',
    ])
    put('player/restore',[
        'scoreboard players reset @s sgs_nonce','scoreboard players reset @s sgs_uiepoch',
        'scoreboard players set @s sgs_ui 0','scoreboard players set @s sgs_aimttl 0',
        'scoreboard players reset @s sgs_prompt_epoch',
        'function sanguosha:input/sync','function sanguosha:hud/build',
    ])
    put('game/victory',[
        f'execute unless score {C} sgs_state matches 2 run return 0',
        f'scoreboard players set {C} sgs_state 3',f'scoreboard players set {C} sgs_finish 140',
        f'scoreboard players set {C} sgs_wait 0',f'data remove entity {C} data.sgs.prompt',
        f'data modify entity {C} data.sgs.queue set value []',
        f'execute as {C} run function cardtable:session/finish',
        'function sanguosha:feedback/victory','function sanguosha:system/bump',
    ])
    put('system/slow_tick',[
        f'scoreboard players set {C} sgs_clock 0',
        f'execute if score {C} sgs_state matches 3 run scoreboard players remove {C} sgs_finish 5',
        f'execute if score {C} sgs_state matches 3 if score {C} sgs_finish matches ..0 as {C} run return run function sanguosha:game/cleanup',
        f'execute as {U} run function sanguosha:hud/build',
        f'execute as {U} run function sanguosha:audio/tick',
    ])
    put('system/refresh',[
        'function sanguosha:visual/refresh',
        f'execute as {U} run function sanguosha:input/sync',
        f'execute as {U} run function sanguosha:hud/build',
        f'scoreboard players set {C} sgs_dirty 0',
    ])
    put('game/abort',[
        'function sanguosha:system/context',tell('本局已中止，返回大厅。'),
        'function sanguosha:game/cleanup',
    ])
    put('game/end_vote','function sanguosha:game/abort')
    put('ui/refresh',[
        'function sanguosha:system/context','function sanguosha:system/bump',
        f'execute as {U} run function sanguosha:player/restore',
    ])
    put('game/cleanup',[
        'function sanguosha:system/context','function sanguosha:visual/clear',
        f'execute as {U} run function sanguosha:player/clear_state',
        f'execute as {B} run kill @s',
        'scoreboard players set @s sgs_state 0','data remove entity @s data.sgs',
        'function cardtable:game/return_lobby',
        'execute if score @s ct_game matches 24 at @s run function sanguosha:visual/lobby',
    ])
    put('game/remove',[
        'function sanguosha:system/context','function sanguosha:visual/clear',
        'execute as @a[tag=ct.player] if score @s ct_id = #table sgs_ctx run function sanguosha:settings/clear_session',
        f'execute as {U} run function sanguosha:player/clear_state',f'execute as {B} run kill @s',
        'data remove entity @s data.sgs','tag @s remove sgs.controller',
    ])
    put('admin/abort',[
        'execute if entity @s[type=minecraft:marker,tag=ct.controller,scores={ct_game=24}] run return run function sanguosha:game/abort',
        'execute unless entity @e[type=minecraft:marker,tag=ct.controller,scores={ct_game=24,ct_state=1},distance=..8] run tellraw @s {text:"[三国杀] 同维度8格内没有进行中的三国杀。",color:"yellow"}',
        'execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_game=24,ct_state=1},sort=nearest,limit=1,distance=..8] at @s run function sanguosha:game/abort',
    ])
    put('player/clear_state',[
        'execute if entity @s[tag=sgs.aim_preview] run effect clear @s minecraft:glowing',
        'tag @s remove sgs.aim_preview',
        'clear @s *[minecraft:custom_data~{sanguosha:{}}]',
        'function sanguosha:hud/deactivate','function sanguosha:audio/stop_music',
        'function sanguosha:settings/clear_session',
        *[f'scoreboard players reset @s {key}' for key in OBJECTIVES if key.startswith('sgs_') and key not in ('sgs_panel',)],
        'scoreboard players set @s sgs_ui 0',
        'tag @s remove sgs.player','tag @s remove sgs.audience',
    ])


if __name__=='__main__':build()
