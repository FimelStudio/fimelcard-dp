tag @s add ch.clock
tag @s add ch.visual
scoreboard players operation @s ct_id = #table ch_ctx
# 原中文：["国际象棋"]
data merge entity @s {billboard:"vertical",alignment:"center",line_width:300,background:0,shadow:1b,see_through:0b,view_range:24f,brightness:{block:15,sky:15}}
data modify entity @s text set value {"translate":"fimel_card.game.12.chess.clock.entity.text_001","fallback":"国际象棋",color:"gold",bold:true}
