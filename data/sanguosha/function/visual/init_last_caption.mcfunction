tag @s add sgs.visual
scoreboard players operation @s ct_id = #vis_table sgs_ctx
scoreboard players operation @s sgs_vid = #caption_id sgs_ctx
data merge entity @s {billboard:"vertical",background:0,shadow:1b,line_width:180,brightness:{block:15,sky:15},view_range:1f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.11f,0.11f,0.11f]}}
data modify entity @s text set value {text:""}
