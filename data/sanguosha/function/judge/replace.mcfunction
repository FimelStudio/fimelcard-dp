execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment{id:0} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:hooks/hand_changed
function sanguosha:feedback/skill {key:"guicai"}
function sanguosha:prompt/close
