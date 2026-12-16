tag @s add sk.game_entity
tag @s add sk.visual
tag @s add sk.keep
scoreboard players operation @s sk_id = #visual_table sk_ctx
$data merge entity @s {data:{skull_visual:{layout:2,seat:$(seat),slot:$(slot),model:"$(model)"}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"$(model)"}},item_display:"on_shelf",Rotation:[$(yaw)f,0f],brightness:{block:15,sky:15},view_range:0.6f,shadow_radius:0f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,-1f,0f],scale:[0.68f,0.68f,0.68f]}}
