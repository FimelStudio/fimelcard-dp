tag @s add sk.keep
# Migrate an already-running table once, without replacing its card entities.
$execute unless data entity @s data.skull_visual{layout:2} run tp @s ~$(x) ~$(y) ~$(z) $(yaw) 0
execute unless data entity @s data.skull_visual{layout:2} run scoreboard players set @s sk_timer 0
execute unless data entity @s data.skull_visual{layout:2} run data merge entity @s {data:{skull_visual:{layout:2}},item_display:"on_shelf",start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],scale:[0.68f,0.68f,0.68f],right_rotation:[0f,0f,-1f,0f]}}
$execute if data entity @s data.skull_visual{model:"$(model)"} run return 0
# Install the real model facing down; send at least one tick before turning it up.
data merge entity @s {start_interpolation:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
$data modify entity @s item.components."minecraft:item_model" set value "$(model)"
$data modify entity @s data.skull_visual.model set value "$(model)"
scoreboard players set @s sk_timer 26
