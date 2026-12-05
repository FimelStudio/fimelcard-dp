# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:runtime response set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone)
$data modify storage sanguosha:runtime response.zone set value "$(zone)"
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return run function sanguosha:response/card
execute unless score @s sgs_cast matches 1.. run return 0
function sanguosha:input/use_owned
