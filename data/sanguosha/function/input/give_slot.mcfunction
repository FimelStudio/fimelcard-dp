$data modify storage sanguosha:input item set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[$(index)]
$data modify storage sanguosha:input slot set value $(slot)
function sanguosha:input/choose_stack with storage sanguosha:input item
function sanguosha:input/place with storage sanguosha:input
