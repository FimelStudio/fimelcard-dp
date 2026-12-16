# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{id:$(id)} run data modify storage sanguosha:input dropped.zone set value "weapon"
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{id:$(id)} run data modify storage sanguosha:input dropped.zone set value "armor"
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse{id:$(id)} run data modify storage sanguosha:input dropped.zone set value "offhorse"
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse{id:$(id)} run data modify storage sanguosha:input dropped.zone set value "defhorse"
execute if data storage sanguosha:input dropped{zone:"hand"} run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{prompt_kind:"skill_select"} run return run function sanguosha:ui/toggle_cost with storage sanguosha:input dropped
function sanguosha:ui/equipment_response with storage sanguosha:input dropped
