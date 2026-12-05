tag @s add sgs.visual
tag @s add sgs.draw_entity
scoreboard players operation @s ct_id = #vis_table sgs_ctx
$scoreboard players set @s sgs_vid $(id)
$data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"card:sanguosha/$(model)"}},item_display:"none",brightness:{block:15,sky:15},view_range:1f,shadow_radius:0f,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[$(scale)f,$(scale)f,$(scale)f]}}
execute if score @s sgs_vid matches 2 run data modify entity @s transformation.translation[1] set value 0.2f
