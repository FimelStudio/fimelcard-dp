execute if score @s ct_paused matches 1 run return 0
execute unless score @s dd_state matches 5 run return 0
execute if score @s dd_dtime matches 200 run function doudizhu:double/popup_all
scoreboard players remove @s dd_dtime 1
execute if score @s dd_dtime matches ..0 run function doudizhu:double/finish
