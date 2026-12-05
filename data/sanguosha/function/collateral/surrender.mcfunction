execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"weapon",to:1}
function sanguosha:system/bump
