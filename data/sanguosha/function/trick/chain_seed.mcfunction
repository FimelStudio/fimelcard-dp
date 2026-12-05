data modify storage sanguosha:runtime frame.targets append value 0
execute store result storage sanguosha:runtime frame.targets[0] int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat
