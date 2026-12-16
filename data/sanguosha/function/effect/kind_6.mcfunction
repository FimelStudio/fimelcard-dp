scoreboard players add @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slash 1
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_slashany 1
data modify storage sanguosha:runtime frame.amount set value 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk matches 1 run data modify storage sanguosha:runtime frame.amount set value 2
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk 0
data modify storage sanguosha:runtime frame.element set value "thunder"
function sanguosha:slash/enqueue_targets with storage sanguosha:runtime frame
