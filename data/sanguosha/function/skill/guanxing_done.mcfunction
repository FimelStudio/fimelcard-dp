data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.remaining[]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck[]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.bottom[]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing
function sanguosha:system/bump
