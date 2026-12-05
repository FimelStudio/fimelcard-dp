execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play run return 0
data modify storage sanguosha:visual last set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.last_play
function sanguosha:inspect/last_image with storage sanguosha:visual last
function sanguosha:ui/show with storage sanguosha:ui dialog
