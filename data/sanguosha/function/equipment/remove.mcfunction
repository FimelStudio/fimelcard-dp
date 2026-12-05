$execute unless data entity @s data.sgs.equipment.$(slot).id run return 0
data modify storage sanguosha:runtime lost set value {key:""}
$data modify storage sanguosha:runtime lost set from entity @s data.sgs.equipment.$(slot)
$execute if predicate {condition:"minecraft:value_check",value:$(to),range:0} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.equipment.$(slot)
$data remove entity @s data.sgs.equipment.$(slot)
function sanguosha:hooks/equipment_lost
function sanguosha:system/dirty
