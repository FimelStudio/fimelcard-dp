data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market set value []
function sanguosha:system/dirty
