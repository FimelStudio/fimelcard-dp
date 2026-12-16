data modify storage sanguosha:runtime queued set from storage sanguosha:runtime frame
$data modify storage sanguosha:runtime queued.target set value $(seat)
data modify storage sanguosha:runtime queued.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime queued.fn set value "sanguosha:skill/tuxi_pick"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue append from storage sanguosha:runtime queued
