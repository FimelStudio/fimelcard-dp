$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[$(index)]
$data remove entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[$(index)]
execute as @e[type=minecraft:marker,tag=sgs.target,limit=1] run function sanguosha:hooks/hand_changed
function sanguosha:system/bump
