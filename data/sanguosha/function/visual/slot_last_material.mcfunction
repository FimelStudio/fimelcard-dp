execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.cards[1] run return 0
data modify storage sanguosha:visual physical set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play.cards[1]
data modify entity @e[tag=sgs.draw_entity,limit=1] transformation.translation[1] set value 0.006f
function sanguosha:visual/physical with storage sanguosha:visual physical
