$execute if data storage sanguosha:runtime cost{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run return run function sanguosha:card/commit {id:$(id)}
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone){id:$(id)} run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing append from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone)
$execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"$(zone)",to:1}
function sanguosha:system/bump
