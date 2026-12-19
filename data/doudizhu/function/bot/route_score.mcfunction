execute if score #n dd_ctx = #bot_total dd_ctx run return 0
execute if score #bot_total dd_ctx matches 11.. run return 0
function doudizhu:bot/route_scan
# Do not spend the last control just to expose multiple losing groups.
execute if score #type dd_ctx matches 13..14 if score #bot_type dd_ctx matches 0 if score #route_turns dd_ctx matches 20 run scoreboard players add #plan_score dd_ctx 64
execute if score #type dd_ctx matches 13..14 if score #bot_type dd_ctx matches 0 if score #route_turns dd_ctx matches 20 if score #bot_enemy_min dd_ctx matches 1 run scoreboard players add #plan_score dd_ctx 128
execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players set #plan_score dd_ctx -50000
execute if score #plan_replies dd_ctx matches 0 if score #route_turns dd_ctx matches ..19 run scoreboard players operation #plan_score dd_ctx += #route_turns dd_ctx
scoreboard players operation #recapture_limit dd_ctx = #n dd_ctx
execute if score #unseen_bombs dd_ctx matches 1.. if score #recapture_limit dd_ctx matches ..3 run scoreboard players set #recapture_limit dd_ctx 4
execute if score #unseen_rocket dd_ctx matches 1 if score #recapture_limit dd_ctx matches ..1 run scoreboard players set #recapture_limit dd_ctx 2
execute if score #route_recapture dd_ctx matches 1 if score #bot_enemy_min dd_ctx > #recapture_limit dd_ctx unless score #plan_score dd_ctx matches ..-45000 run scoreboard players set #plan_score dd_ctx -45000
# Among proven wins preserve bomb integrity and collect its multiplier.
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have3 dd_ctx matches 4 if score #r3 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have4 dd_ctx matches 4 if score #r4 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have5 dd_ctx matches 4 if score #r5 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have6 dd_ctx matches 4 if score #r6 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have7 dd_ctx matches 4 if score #r7 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have8 dd_ctx matches 4 if score #r8 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have9 dd_ctx matches 4 if score #r9 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have10 dd_ctx matches 4 if score #r10 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have11 dd_ctx matches 4 if score #r11 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have12 dd_ctx matches 4 if score #r12 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have13 dd_ctx matches 4 if score #r13 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have14 dd_ctx matches 4 if score #r14 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #have15 dd_ctx matches 4 if score #r15 dd_ctx matches 1..3 run scoreboard players add #plan_score dd_ctx 16
execute if score #plan_score dd_ctx matches -50000..-49000 if score #type dd_ctx matches 13..14 run scoreboard players remove #plan_score dd_ctx 8
