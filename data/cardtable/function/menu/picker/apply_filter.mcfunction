execute if score #pick_choice ct_ctx matches 30..32 run scoreboard players operation @s ct_pick_kind = #pick_choice ct_ctx
execute if score #pick_choice ct_ctx matches 30..32 run scoreboard players remove @s ct_pick_kind 30
execute if score #pick_choice ct_ctx matches 40..48 run scoreboard players operation @s ct_pick_count = #pick_choice ct_ctx
execute if score #pick_choice ct_ctx matches 40..48 run scoreboard players remove @s ct_pick_count 40
tag @s add ct.switch_actor
execute as @e[tag=ct.switch_controller,limit=1] at @s run function cardtable:menu/picker/open
tag @s remove ct.switch_actor
tag @e[tag=ct.switch_controller] remove ct.switch_controller
