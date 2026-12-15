execute if score @s ct_paused matches 1 run return 0
execute unless score @s bw_state matches 4 run return 0
scoreboard players remove @s bw_timer 1
execute if score @s bw_timer matches ..0 run function bullshit:round/next
