# Two independent transfers conserve zero-sum points even for unequal farmer factors.
scoreboard players set #lord_factor dd_ctx 1
scoreboard players operation #score_table dd_ctx = @s dd_id
scoreboard players set @e[tag=dd.actors] dd_points 0
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 1 run scoreboard players set #lord_factor dd_ctx 1
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 2 run scoreboard players set #lord_factor dd_ctx 2
execute if score @s dd_double matches 1 as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_factor matches 4 run scoreboard players set #lord_factor dd_ctx 4
scoreboard players set #double_enabled dd_ctx 0
scoreboard players operation #double_enabled dd_ctx = @s dd_double
execute as @e[tag=dd.actors] unless score @s dd_seat = #lord dd_ctx run function doudizhu:double/score_farmer
