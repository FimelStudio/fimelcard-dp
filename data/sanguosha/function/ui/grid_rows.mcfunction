# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage sanguosha:ui cell.row int 1 run scoreboard players get #grid_row sgs_ctx
scoreboard players set #grid_slice sgs_ctx 0
function sanguosha:ui/grid_slices
scoreboard players add #grid_row sgs_ctx 6
execute store result score #grid_total sgs_ctx run data get storage sanguosha:ui cards
execute if score #grid_row sgs_ctx < #grid_total sgs_ctx run function sanguosha:ui/grid_rows
