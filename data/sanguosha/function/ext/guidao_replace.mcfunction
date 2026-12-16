execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment{id:0} run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
$execute if data storage sanguosha:runtime response{zone:"hand"} run data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
$execute unless data storage sanguosha:runtime response{zone:"hand"} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone)
$execute unless data storage sanguosha:runtime response{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"$(zone)",to:1}
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:hooks/hand_changed
function sanguosha:feedback/skill {key:"guidao"}
function sanguosha:prompt/close
function sanguosha:system/bump
