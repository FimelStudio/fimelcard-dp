data modify storage fimel_title:io text set value {text:"",extra:[],shadow_color:0}
scoreboard players set #hand_column sgs_ctx 0
function sanguosha:hud/overflow_cells
execute store result storage sanguosha:hud hand_style.size int 1 run scoreboard players get #hand_size sgs_ctx
function sanguosha:hud/hand_font with storage sanguosha:hud hand_style
scoreboard players operation #hand_y sgs_ctx = #hand_row sgs_ctx
scoreboard players operation #hand_y sgs_ctx *= #hand_size sgs_ctx
scoreboard players remove #hand_y sgs_ctx 40
execute if score #hand_row sgs_ctx matches 1.. run scoreboard players operation #hand_y sgs_ctx -= #hand_size sgs_ctx
execute if score #hand_row sgs_ctx matches 1.. run scoreboard players add #hand_y sgs_ctx 54
execute store result storage sanguosha:hud hand_style.y int 1 run scoreboard players get #hand_y sgs_ctx
function sanguosha:hud/hand_line with storage sanguosha:hud hand_style
scoreboard players add #hand_row sgs_ctx 1
execute if score #hand_index sgs_ctx < #hand_count sgs_ctx run function sanguosha:hud/overflow_row
