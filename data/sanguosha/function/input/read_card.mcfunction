# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #owned sgs_ctx 0
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}] run return 0
$data modify storage sanguosha:runtime response set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
data modify storage sanguosha:runtime response.zone set value "hand"
scoreboard players set #owned sgs_ctx 1
function sanguosha:ext/hongyan_response
