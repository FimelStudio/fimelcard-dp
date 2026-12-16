# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #hero_grid_index sgs_ctx = #hero_grid_row sgs_ctx
execute store result storage sanguosha:ui hero_cell.slice int 1 run scoreboard players get #hero_grid_slice sgs_ctx
function sanguosha:ui/hero_grid_cell
function sanguosha:ui/hero_grid_cell
function sanguosha:ui/hero_grid_cell
function sanguosha:ui/hero_grid_cell
function sanguosha:ui/hero_grid_cell
function sanguosha:ui/hero_grid_cell
data modify storage sanguosha:ui grid.extra append value {"text":"\n"}
scoreboard players add #hero_grid_slice sgs_ctx 1
execute if score #hero_grid_slice sgs_ctx matches ..7 run function sanguosha:ui/hero_grid_slices
