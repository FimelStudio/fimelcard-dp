data modify entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[0]
function sanguosha:system/bump
