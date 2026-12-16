tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~
execute as @a[tag=sgs.audience,distance=..2.1] if score @s sgs_table = #ray_table sgs_ctx unless score @s sgs_seat = #ray_actor sgs_ctx at @s anchored eyes positioned ^ ^ ^ run function sanguosha:targeting/body
scoreboard players add #ray_step sgs_ctx 1
execute if score #aim_found sgs_ctx matches 0 if score #ray_step sgs_ctx matches ..48 positioned ^ ^ ^0.2 run function sanguosha:targeting/player_ray
