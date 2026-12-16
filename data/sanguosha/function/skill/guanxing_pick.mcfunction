$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(from)[{id:$(id)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone) append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(from)[{id:$(id)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(from)[{id:$(id)}]
function sanguosha:system/bump
