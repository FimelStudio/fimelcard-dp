$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(id)}]
