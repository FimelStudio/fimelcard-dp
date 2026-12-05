execute if score #hand_column sgs_ctx >= #hand_columns sgs_ctx run return 0
execute if score #hand_index sgs_ctx >= #hand_count sgs_ctx run return 0
execute store result storage sanguosha:hud cell.index int 1 run scoreboard players get #hand_index sgs_ctx
function sanguosha:hud/overflow_read with storage sanguosha:hud cell
scoreboard players add #hand_column sgs_ctx 1
scoreboard players add #hand_index sgs_ctx 1
function sanguosha:hud/overflow_cells
