tag @s add sgs.visual
tag @s add sgs.flight
$scoreboard players set @s ct_id $(table)
$scoreboard players set @s sgs_fxid $(id)
$data merge entity @s {item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"card:sanguosha/$(model)"}},item_display:"none",brightness:{block:15,sky:15},view_range:1f,shadow_radius:0f,teleport_duration:1,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.28f,0.28f,0.28f]}}
