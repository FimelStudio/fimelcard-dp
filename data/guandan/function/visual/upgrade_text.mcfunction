tag @s add gd.visual
tag @s add gd.fx
tag @s add gd.upgrade
scoreboard players operation @s ct_id = #vis_table gd_ctx
scoreboard players set @s gd_v_age 0
scoreboard players set @s gd_v_life 30
# 原中文：["升 $(steps) 级"]
data merge entity @s {billboard:"center",background:0,shadow:1b,view_range:0.5f,interpolation_duration:30,start_interpolation:0,transformation:{translation:[0f,0.32f,0f],scale:[0.25f,0.25f,0.25f]}}
$data modify entity @s text set value {"translate":"fimel_card.game.18.guandan.visual.upgrade_text.text_001","fallback":"升 %1$s 级","with":[{"translate":"$(steps)","fallback":"$(steps)"}],color:"gold",bold:1b}
