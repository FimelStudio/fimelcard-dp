execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute store result score #jieming_left sgs_ctx run data get storage sanguosha:runtime frame.need
scoreboard players remove #jieming_left sgs_ctx 1
execute store result storage sanguosha:runtime frame.need int 1 run scoreboard players get #jieming_left sgs_ctx
execute if score #jieming_left sgs_ctx matches 1.. run function sanguosha:queue/copy
data modify storage sanguosha:runtime frame.skill set value "jieming"
function sanguosha:skill/select with storage sanguosha:runtime frame
