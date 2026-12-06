scoreboard players set #notes_ok dc_ctx 0
execute unless entity @s[tag=dc.player,tag=ct.player] run return 0
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[tag=ct.paused_return] run return 0
execute unless score @s dc_id = @s ct_id run return 0
scoreboard players operation #notes_id dc_ctx = @s dc_id
tag @e[tag=dc.notes_table] remove dc.notes_table
execute as @e[type=minecraft:marker,tag=dc.controller,scores={dc_state=1..8}] if score @s dc_id = #notes_id dc_ctx run tag @s add dc.notes_table
execute if entity @e[tag=dc.notes_table,limit=1] run scoreboard players set #notes_ok dc_ctx 1
