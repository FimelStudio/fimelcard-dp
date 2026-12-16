$data modify storage sanguosha:ui gx_migration set value {zone:"$(zone)"}
data modify storage sanguosha:ui gx_reversed set value []
function sanguosha:skill/guanxing_reverse_loop with storage sanguosha:ui gx_migration
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.guanxing.$(zone) set from storage sanguosha:ui gx_reversed
