scoreboard players remove @s sk_timer 1
execute if score @s sk_timer matches 24 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,0.14f,0f]}}
execute if score @s sk_timer matches 19 run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{right_rotation:[0f,0f,-1f,0f]}}
execute if score @s sk_timer matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0f,0f]}}
