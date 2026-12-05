# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui equipped set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(slot)
function sanguosha:ui/equipment_label with storage sanguosha:ui equipped
