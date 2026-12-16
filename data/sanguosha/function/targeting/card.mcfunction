execute unless score #aim_found sgs_ctx matches 0 run return 0
execute store result score #card_dx sgs_ctx run data get entity @s Pos[0] 64
execute store result score #card_dz sgs_ctx run data get entity @s Pos[2] 64
scoreboard players operation #card_dx sgs_ctx -= #ray_x sgs_ctx
scoreboard players operation #card_dz sgs_ctx -= #ray_z sgs_ctx
execute store result score #card_half_x sgs_ctx run data get entity @s transformation.scale[0] 20
execute store result score #card_half_z sgs_ctx run data get entity @s transformation.scale[0] 32
scoreboard players add #card_half_x sgs_ctx 1
scoreboard players add #card_half_z sgs_ctx 1
execute store result score #card_yaw sgs_ctx run data get entity @s Rotation[0]
execute if score #card_yaw sgs_ctx matches 90 run scoreboard players operation #card_half_x sgs_ctx >< #card_half_z sgs_ctx
execute if score #card_yaw sgs_ctx matches -90 run scoreboard players operation #card_half_x sgs_ctx >< #card_half_z sgs_ctx
execute if score #card_dx sgs_ctx > #card_half_x sgs_ctx run return 0
execute if score #card_dz sgs_ctx > #card_half_z sgs_ctx run return 0
scoreboard players set #card_min_x sgs_ctx 0
scoreboard players set #card_min_z sgs_ctx 0
scoreboard players operation #card_min_x sgs_ctx -= #card_half_x sgs_ctx
scoreboard players operation #card_min_z sgs_ctx -= #card_half_z sgs_ctx
execute if score #card_dx sgs_ctx < #card_min_x sgs_ctx run return 0
execute if score #card_dz sgs_ctx < #card_min_z sgs_ctx run return 0
scoreboard players operation #card_seat sgs_ctx = @s sgs_vseat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #card_seat sgs_ctx if score @s sgs_alive matches 1 run scoreboard players operation #aim_found sgs_ctx = @s sgs_seat
