execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top[0] run return 0
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.deck prepend from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top[0]
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.top[0]
function sanguosha:skill/guanxing_restore_top
