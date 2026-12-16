$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone)[-1] run return 0
$data modify storage sanguosha:ui gx_reversed append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone)[-1]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone)[-1]
function sanguosha:skill/guanxing_reverse_loop with storage sanguosha:ui gx_migration
