execute unless score @s ct_game matches 24 run return 0
execute unless score @s ct_state matches 0 run return 0
scoreboard players operation #vis_table sgs_ctx = @s ct_id
execute if score @s ct_capacity matches 4 at @s run function sanguosha:visual/base_4
execute if score @s ct_capacity matches 8 at @s run function sanguosha:visual/base_8
