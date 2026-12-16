scoreboard players operation @s sgs_oldorder = @s sgs_order
execute store result storage sanguosha:runtime frozen.seat int 1 run scoreboard players get @s sgs_seat
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.seat_slots append from storage sanguosha:runtime frozen
