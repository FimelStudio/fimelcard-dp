execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run return 0
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_role matches 1 run return 0
data modify storage sanguosha:runtime frame.skill set value "jijiang_target"
function sanguosha:skill/select with storage sanguosha:runtime frame
