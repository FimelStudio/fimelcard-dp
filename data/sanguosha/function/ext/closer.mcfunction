tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @s add sgs.target
function sanguosha:rules/distance
execute if score #distance sgs_ctx < #chosen_distance sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
