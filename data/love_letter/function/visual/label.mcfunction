tag @s add ll.visual
tag @s add ll.label
scoreboard players operation @s ct_id = #vis_table ll_ctx
$scoreboard players set @s ll_v_seat $(seat)
# 原中文：["$(seat)号位 · ♥$(points) · 弃$(count)"]
data merge entity @s {billboard:"center",background:0,shadow:1b,see_through:0b,view_range:0.5f,line_width:240,transformation:{scale:[0.30f,0.30f,0.30f]}}
$data modify entity @s text set value {"translate":"fimel_card.game.17.love_letter.visual.label.text_001","fallback":"%1$s号位 · ♥%2$s · 弃%3$s","with":[{"translate":"$(seat)","fallback":"$(seat)"},{"translate":"$(points)","fallback":"$(points)"},{"translate":"$(count)","fallback":"$(count)"}],color:"gold"}
