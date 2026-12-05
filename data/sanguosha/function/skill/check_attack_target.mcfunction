tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
scoreboard players set #legal sgs_ctx 1
function sanguosha:rules/attack
execute if score #legal sgs_ctx matches 0 run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:queue/context with storage sanguosha:runtime frame
