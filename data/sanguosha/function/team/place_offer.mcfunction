execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 6.. run return run function sanguosha:team/ask_start
scoreboard players set #place_order sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 0 run scoreboard players set #place_order sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 1 run scoreboard players set #place_order sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 2 run scoreboard players set #place_order sgs_ctx 2
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 3 run scoreboard players set #place_order sgs_ctx 4
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 4 run scoreboard players set #place_order sgs_ctx 3
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_place matches 5 run scoreboard players set #place_order sgs_ctx 5
scoreboard players set #place_team sgs_ctx 1
execute if score #place_order sgs_ctx matches 3.. run scoreboard players set #place_team sgs_ctx 2
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order = #place_order sgs_ctx store result storage sanguosha:runtime frame.place_seat int 1 run scoreboard players get @s sgs_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #place_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
execute if score #place_team sgs_ctx matches 1 run data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.red
execute if score #place_team sgs_ctx matches 2 run data modify storage sanguosha:runtime frame.choices set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.draft.blue
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["主帅布阵：依次为本方主帅、第一先锋、第二先锋选将。主帅额外增加1点体力上限。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"team_place","prompt_text":{"translate":"fimel_card.game.24.sanguosha.team.place_offer.text_001","fallback":"主帅布阵：依次为本方主帅、第一先锋、第二先锋选将。主帅额外增加1点体力上限。","color":"yellow"},"accept":"sanguosha:team/place_chosen","reject":"sanguosha:team/place_first"}
function sanguosha:prompt/open
