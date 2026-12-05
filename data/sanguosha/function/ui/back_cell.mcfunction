# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage sanguosha:ui back_cell.index int 1 run scoreboard players get #back_index sgs_ctx
function sanguosha:ui/back_read with storage sanguosha:ui back_cell
scoreboard players add #back_index sgs_ctx 1
