execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment.id unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment{id:0} run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.judgment
function sanguosha:system/dirty
