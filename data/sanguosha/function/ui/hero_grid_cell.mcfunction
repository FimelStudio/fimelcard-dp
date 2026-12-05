# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage sanguosha:ui hero_cell.index int 1 run scoreboard players get #hero_grid_index sgs_ctx
function sanguosha:ui/hero_grid_read with storage sanguosha:ui hero_cell
scoreboard players add #hero_grid_index sgs_ctx 1
