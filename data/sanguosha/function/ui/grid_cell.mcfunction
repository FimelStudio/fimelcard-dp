# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage sanguosha:ui cell.index int 1 run scoreboard players get #grid_index sgs_ctx
execute store result storage sanguosha:ui cell.slice int 1 run scoreboard players get #grid_slice sgs_ctx
function sanguosha:ui/grid_read with storage sanguosha:ui cell
scoreboard players add #grid_index sgs_ctx 1
