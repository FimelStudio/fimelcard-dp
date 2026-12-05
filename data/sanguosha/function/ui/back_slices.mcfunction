# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #back_index sgs_ctx = #back_row sgs_ctx
execute store result storage sanguosha:ui back_cell.slice int 1 run scoreboard players get #back_slice sgs_ctx
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
function sanguosha:ui/back_cell
data modify storage sanguosha:ui grid.extra append value {"text":"\n"}
scoreboard players add #back_slice sgs_ctx 1
execute if score #back_slice sgs_ctx matches ..7 run function sanguosha:ui/back_slices
