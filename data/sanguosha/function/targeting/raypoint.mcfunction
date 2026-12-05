$execute anchored eyes positioned ^ ^ ^$(distance) run tp @e[type=minecraft:marker,tag=sgs.ray,limit=1] ~ ~ ~
execute store result score #ray_x sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[0] 64
execute store result score #ray_z sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.ray,limit=1] Pos[2] 64
execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vslot=0}] if score @s ct_id = #ray_table sgs_ctx if data entity @s item at @s run function sanguosha:targeting/card
