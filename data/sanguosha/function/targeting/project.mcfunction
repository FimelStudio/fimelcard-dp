execute store result score #ray_eye_y sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[1] 10000
execute anchored eyes positioned ^ ^ ^1 run tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~
execute store result score #ray_dy sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[1] 10000
scoreboard players operation #ray_dy sgs_ctx -= #ray_eye_y sgs_ctx
execute if score #ray_dy sgs_ctx matches 0 run return 0
execute store result score #ray_distance sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] Pos[1] 10000
scoreboard players add #ray_distance sgs_ctx 10650
scoreboard players operation #ray_distance sgs_ctx -= #ray_eye_y sgs_ctx
execute unless score #ray_distance sgs_ctx matches -100000..100000 run return 0
scoreboard players set #ray_scale sgs_ctx 10000
scoreboard players operation #ray_distance sgs_ctx *= #ray_scale sgs_ctx
scoreboard players operation #ray_distance sgs_ctx /= #ray_dy sgs_ctx
execute unless score #ray_distance sgs_ctx matches 0..96000 run return 0
execute store result storage sanguosha:input ray.distance double 0.0001 run scoreboard players get #ray_distance sgs_ctx
function sanguosha:targeting/raypoint with storage sanguosha:input ray
