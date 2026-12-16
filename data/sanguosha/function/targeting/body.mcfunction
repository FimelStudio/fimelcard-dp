execute unless score #aim_found sgs_ctx matches 0 run return 0
execute if score #aim_found sgs_ctx matches 0 positioned ~ ~0 ~ if entity @e[type=minecraft:marker,tag=sgs.ray,distance=..0.38,limit=1] run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat
execute if score #aim_found sgs_ctx matches 0 positioned ~ ~-0.5 ~ if entity @e[type=minecraft:marker,tag=sgs.ray,distance=..0.38,limit=1] run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat
execute if score #aim_found sgs_ctx matches 0 positioned ~ ~-1 ~ if entity @e[type=minecraft:marker,tag=sgs.ray,distance=..0.38,limit=1] run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat
execute if score #aim_found sgs_ctx matches 0 positioned ~ ~-1.5 ~ if entity @e[type=minecraft:marker,tag=sgs.ray,distance=..0.38,limit=1] run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat
