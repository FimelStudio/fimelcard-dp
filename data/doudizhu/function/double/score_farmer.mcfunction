scoreboard players operation #share dd_ctx = #unit dd_ctx
scoreboard players operation #share dd_ctx *= #lord_factor dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 2 run scoreboard players operation #share dd_ctx += #share dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 4 run scoreboard players operation #share dd_ctx += #share dd_ctx
execute if score #double_enabled dd_ctx matches 1 if score @s dd_factor matches 4 run scoreboard players operation #share dd_ctx += #share dd_ctx
scoreboard players operation @s dd_points = #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points -= #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points += #share dd_ctx
execute if score #winner dd_ctx = #lord dd_ctx as @e[tag=dd.actors] if score @s dd_id = #score_table dd_ctx if score @s dd_seat = #lord dd_ctx run scoreboard players operation @s dd_points += #share dd_ctx
