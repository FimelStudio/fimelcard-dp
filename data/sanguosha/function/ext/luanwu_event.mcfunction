data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/luanwu_choose"
execute store result storage sanguosha:runtime offered.actor int 1 run scoreboard players get @s sgs_seat
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
