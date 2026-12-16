execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.bottom[-1] run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.bottom[-1]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.bottom[-1]
function sanguosha:skill/guanxing_restore_bottom
