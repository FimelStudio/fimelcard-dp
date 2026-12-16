execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_team matches 2 run function sanguosha:ddz/gongku_queue
