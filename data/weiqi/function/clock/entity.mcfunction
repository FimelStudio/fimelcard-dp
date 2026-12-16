tag @s add go.clock
tag @s add go.visual
scoreboard players operation @s ct_id = #table go_ctx
# 原中文：["围棋"]
data merge entity @s {billboard:"vertical",alignment:"center",line_width:320,background:0,shadow:1b,see_through:0b,view_range:0.5f,brightness:{block:15,sky:15}}
data modify entity @s text set value {"translate":"fimel_card.game.20.weiqi.clock.entity.text_001","fallback":"围棋",color:"gold",bold:true}
