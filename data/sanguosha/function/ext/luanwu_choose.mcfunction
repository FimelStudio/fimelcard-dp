execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
data modify storage sanguosha:runtime frame.skill set value "luanwu_target"
function sanguosha:skill/select with storage sanguosha:runtime frame
