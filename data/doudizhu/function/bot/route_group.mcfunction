$scoreboard players set #q_type dd_ctx $(kind)
$scoreboard players set #q_high dd_ctx $(high)
function doudizhu:bot/route_pressure
execute if score #q_replies dd_ctx matches 1.. if score #q_wing dd_ctx matches 0 run scoreboard players add #q_bad dd_ctx 1
execute if score #q_replies dd_ctx matches 1.. if score #q_wing dd_ctx matches 1 run scoreboard players add #q_wing_bad dd_ctx 1
execute if score #q_type dd_ctx matches 13..14 if score #q_replies dd_ctx matches 0 run scoreboard players set #q_safe_bomb dd_ctx 1
