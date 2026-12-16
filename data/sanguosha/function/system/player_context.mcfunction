scoreboard players set #found sgs_ctx 0
scoreboard players operation #input_table sgs_ctx = @s sgs_table
execute as @e[type=minecraft:marker,tag=sgs.controller] if score @s ct_id = #input_table sgs_ctx at @s run function sanguosha:system/context
execute if entity @e[type=minecraft:marker,tag=sgs.current,limit=1] if score @e[type=minecraft:marker,tag=sgs.current,limit=1] ct_id = #input_table sgs_ctx run scoreboard players set #found sgs_ctx 1
