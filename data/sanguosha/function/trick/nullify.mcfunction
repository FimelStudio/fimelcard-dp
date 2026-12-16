data modify storage sanguosha:runtime frame.counter_name set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.name
$data modify storage sanguosha:runtime frame.actor set value $(effect_actor)
data modify storage sanguosha:runtime frame.checked set value -1
$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:0} run data modify storage sanguosha:runtime frame.cancelled set value 1
$execute if predicate {condition:"minecraft:value_check",value:$(cancelled),range:1} run data modify storage sanguosha:runtime frame.cancelled set value 0
function sanguosha:trick/advance with storage sanguosha:runtime frame
