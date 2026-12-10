execute if score #quhu_auto sgs_ctx matches 1 run return 0
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] remove sgs.check_target
tag @s add sgs.check_target
scoreboard players set #selection_ok sgs_ctx 1
function sanguosha:ext/check_quhu_reach
execute unless score #selection_ok sgs_ctx matches 1 run return 0
data modify storage sanguosha:runtime frame.targets set value [0]
execute store result storage sanguosha:runtime frame.targets[0] int 1 run scoreboard players get @s sgs_seat
scoreboard players set #quhu_auto sgs_ctx 1
function sanguosha:skill/apply_quhu_target
