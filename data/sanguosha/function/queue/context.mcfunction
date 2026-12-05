tag @e[tag=sgs.actor] remove sgs.actor
tag @e[tag=sgs.source] remove sgs.source
tag @e[tag=sgs.target] remove sgs.target
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(actor) run tag @s add sgs.actor
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(source) run tag @s add sgs.source
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(target) run tag @s add sgs.target
