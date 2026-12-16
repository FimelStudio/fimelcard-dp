execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing{layout:2} run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.remaining[]
function sanguosha:skill/guanxing_reverse {zone:"top"}
function sanguosha:skill/guanxing_reverse {zone:"bottom"}
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.remaining
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.layout set value 2
