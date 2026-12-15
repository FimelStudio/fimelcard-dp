# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:system/player_context
execute unless score #found sgs_ctx matches 1 run return 0
tag @a[tag=sgs.operator,limit=1] remove sgs.operator
tag @s add sgs.operator
tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
scoreboard players operation #input_seat sgs_ctx = @s sgs_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #input_seat sgs_ctx run tag @s add sgs.actor
scoreboard players set #input_ok sgs_ctx 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute unless entity @s[tag=ct.player] run return 0
execute unless score @s ct_id = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id run return 0
execute unless score @s ct_session = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_session run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_state matches 1 run return 0
# 原中文：["本桌因玩家离线而暂停，请等待重新加入。"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_paused matches 1 run return run function sanguosha:feedback/notice {"text":{"translate":"fimel_card.game.24.sanguosha.input.context.text_001","fallback":"本桌因玩家离线而暂停，请等待重新加入。","color":"red"}}
scoreboard players set #input_ok sgs_ctx 1
