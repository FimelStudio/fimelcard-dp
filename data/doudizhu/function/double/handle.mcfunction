execute if score @s ct_paused matches 1 run return 0
function doudizhu:action/context
scoreboard players operation #double_input dd_ctx = @s dd_double_pick
scoreboard players set @s dd_double_pick 0
function doudizhu:double/submit
function doudizhu:action/clear_context
