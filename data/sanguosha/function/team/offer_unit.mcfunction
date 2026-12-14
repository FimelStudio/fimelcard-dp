scoreboard players operation #unit_team sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team
scoreboard players set #available sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players add #available sgs_ctx 1
execute if score #available sgs_ctx matches 0 run return run function sanguosha:team/change_team
data modify storage sanguosha:runtime frame set value {"fn":"sanguosha:engine/noop","actor":0,"source":0,"target":0,"card":0,"kind":0,"amount":0,"element":"normal","stage":0,"need":1,"skill":"","flags":0,"red":0,"suit":0,"rank":0,"ignore_armor":0,"materials":[],"effect":"sanguosha:engine/noop","cursor":0,"checked":0,"cancelled":0,"responded":0,"zone":"hand","accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop","prompt_kind":"","choices":[],"targets":[],"offered_card":0,"prompt_text":{"text":""},"on_cancel":"sanguosha:engine/noop","continuation":"sanguosha:engine/noop","reason":"","jcard":0,"jsuit":-1,"jrank":0,"jred":0,"chain_damage":0,"suspended":0,"attack":0,"effect_actor":0,"unavoidable":0}
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team = #unit_team sgs_ctx if score @s sgs_leader matches 1 store result storage sanguosha:runtime frame.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["主帅指定本方未行动角色：选主帅执行一个回合；选先锋则先执行该先锋、再执行另一名未行动先锋。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"team_unit","prompt_text":{"translate":"fimel_card.game.24.sanguosha.team.offer_unit.text_001","fallback":"主帅指定本方未行动角色：选主帅执行一个回合；选先锋则先执行该先锋、再执行另一名未行动先锋。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
function sanguosha:system/bump
