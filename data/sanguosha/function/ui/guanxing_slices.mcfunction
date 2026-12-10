# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage sanguosha:ui gx_cell.slice int 1 run scoreboard players get #gx_slice sgs_ctx
scoreboard players set #gx_index sgs_ctx 0
function sanguosha:ui/guanxing_cell
function sanguosha:ui/guanxing_cell
function sanguosha:ui/guanxing_cell
function sanguosha:ui/guanxing_cell
function sanguosha:ui/guanxing_cell
execute unless data storage sanguosha:ui gx_cards[0] run data modify storage sanguosha:ui grid.extra append value {text:" "}
execute if score #gx_slice sgs_ctx matches ..6 run data modify storage sanguosha:ui grid.extra append value {"text":"\n"}
scoreboard players add #gx_slice sgs_ctx 1
execute if score #gx_slice sgs_ctx matches ..7 run function sanguosha:ui/guanxing_slices
