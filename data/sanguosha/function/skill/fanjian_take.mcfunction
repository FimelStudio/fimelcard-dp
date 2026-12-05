$data modify storage sanguosha:runtime gift set from entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[$(index)]
data modify entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand append from storage sanguosha:runtime gift
$data remove entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[$(index)]
execute as @e[type=minecraft:marker,tag=sgs.source,limit=1] run function sanguosha:hooks/hand_changed
function sanguosha:skill/fanjian_damage with storage sanguosha:runtime gift
function sanguosha:system/bump
