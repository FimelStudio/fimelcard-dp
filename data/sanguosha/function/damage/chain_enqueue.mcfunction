execute store result storage sanguosha:runtime chain.actor int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:runtime chain.target int 1 run scoreboard players get @s sgs_seat
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime chain
