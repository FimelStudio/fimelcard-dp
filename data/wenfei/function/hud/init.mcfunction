tag @s add wq.game_entity
tag @s add wq.board
scoreboard players operation @s wq_id = #ctx wq_ctx
# 原中文：["问非所答"]
data merge entity @s {billboard:"center",line_width:240,background:0,shadow:1b,see_through:0b,view_range:20f,brightness:{block:15,sky:15},transformation:{scale:[0.65f,0.65f,0.65f]}}
data modify entity @s text set value {"translate":"fimel_card.game.08.wenfei.hud.init.text_001","fallback":"问非所答"}
