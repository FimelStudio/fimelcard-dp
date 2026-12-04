# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function uno:system/context
execute unless entity @s[type=minecraft:marker,tag=un.controller] run return fail
execute unless score @s ct_game matches 11 run return fail
execute unless score @s ct_state matches 1 run return fail
execute unless entity @e[tag=un.actor,tag=un.player,tag=ct.player,tag=un.audience,limit=1] run return fail
scoreboard players set #u_actors un_ctx 0
execute as @e[tag=un.actor] run scoreboard players add #u_actors un_ctx 1
execute unless score #u_actors un_ctx matches 1 run return fail
scoreboard players operation #u_actor un_ctx = @e[tag=un.actor,tag=un.audience,limit=1] un_seat

execute unless score @s un_state matches 3 run return fail
execute if score #u_actor un_ctx = @s un_pending run return fail
scoreboard players operation #seat un_ctx = @s un_pending
scoreboard players set #amount un_ctx 2
function uno:deck/draw
# 原中文：["[UNO] 抓 UNO 成功，漏喊者摸两张。"]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.action.catch.text_001","fallback":"[UNO] 抓 UNO 成功，漏喊者摸两张。",color:'yellow'}]
function uno:round/resolve_play
