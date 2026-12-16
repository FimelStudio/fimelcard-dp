$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[{skill:"leiji",leiji_reply:$(id)}] run return 0
$data modify storage sanguosha:runtime leiji_event set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[{skill:"leiji",leiji_reply:$(id)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[{skill:"leiji",leiji_reply:$(id)}]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime leiji_event
