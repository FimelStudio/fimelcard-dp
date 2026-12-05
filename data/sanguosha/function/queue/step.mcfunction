execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 1 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0] run return 0
data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:queue/run with storage sanguosha:runtime frame
