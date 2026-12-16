# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players set #aim_found sgs_ctx 0
scoreboard players operation #ray_table sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id
kill @e[type=minecraft:marker,tag=sgs.ray]
execute anchored eyes positioned ^ ^ ^ run summon minecraft:marker ~ ~ ~ {Tags:["sgs.ray"]}
function sanguosha:targeting/project
execute if score #aim_found sgs_ctx matches 0 run function sanguosha:targeting/players
kill @e[type=minecraft:marker,tag=sgs.ray]
execute store result score #pitch sgs_ctx run data get entity @s Rotation[1]
execute if score #aim_found sgs_ctx matches 0 if score #pitch sgs_ctx matches 80.. run scoreboard players set @s sgs_aim 0
execute if score #aim_found sgs_ctx matches 0 if score #pitch sgs_ctx matches 80.. run scoreboard players set @s sgs_aimttl 0
scoreboard players set #aim_legal sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #aim_found sgs_ctx if score @s sgs_alive matches 1 run scoreboard players set #aim_legal sgs_ctx 1
execute if score #aim_found sgs_ctx matches 1.. unless score #aim_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aim 0
execute if score #aim_found sgs_ctx matches 1.. unless score #aim_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aimttl 0
execute unless score #aim_legal sgs_ctx matches 1 run scoreboard players set #aim_found sgs_ctx 0
execute if score #aim_found sgs_ctx matches 1.. run scoreboard players operation @s sgs_aim = #aim_found sgs_ctx
execute if score #aim_found sgs_ctx matches 1.. run scoreboard players set @s sgs_aimttl 50
scoreboard players operation #remember sgs_ctx = @s sgs_aim
scoreboard players set #remember_legal sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #remember sgs_ctx if score @s sgs_alive matches 1 run scoreboard players set #remember_legal sgs_ctx 1
execute unless score #remember_legal sgs_ctx matches 1 run scoreboard players set @s sgs_aim 0
execute unless score @s sgs_aimttl matches 1.. run scoreboard players set @s sgs_aim 0
