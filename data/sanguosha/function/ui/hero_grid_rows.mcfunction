# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result score #hero_grid_total sgs_ctx run data get storage sanguosha:ui heroes
execute if score #hero_grid_row sgs_ctx >= #hero_grid_total sgs_ctx run return 0
scoreboard players set #hero_grid_slice sgs_ctx 0
function sanguosha:ui/hero_grid_slices
scoreboard players add #hero_grid_row sgs_ctx 6
function sanguosha:ui/hero_grid_rows
