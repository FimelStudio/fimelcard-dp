$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(slot).id as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"$(slot)",to:0}
$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(slot) set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
function sanguosha:system/bump
