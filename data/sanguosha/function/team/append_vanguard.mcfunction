execute store result storage sanguosha:runtime unit_seat int 1 run scoreboard players get @s sgs_seat
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.unit_remaining append from storage sanguosha:runtime unit_seat
