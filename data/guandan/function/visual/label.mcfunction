tag @s add gd.visual
tag @s add gd.label
scoreboard players operation @s ct_id = #vis_table gd_ctx
$scoreboard players set @s gd_v_seat $(seat)
# 原中文：[" · 队$(team)$(count_text)$(turn_text)"]
$data merge entity @s {billboard:"fixed",Rotation:[$(yaw)f,-90f],background:0,shadow:0b,view_range:0.5f,line_width:300,transformation:{scale:[0.13f,0.13f,0.13f]}}
$data modify entity @s text set value {text:"",extra:[$(name),{"translate":"fimel_card.game.18.guandan.visual.label.text_001","fallback":" · 队%1$s%2$s%3$s","with":[{"translate":"$(team)","fallback":"$(team)"},$(count_text),{"translate":"$(turn_text)","fallback":"$(turn_text)"}],color:"gray"}]}
