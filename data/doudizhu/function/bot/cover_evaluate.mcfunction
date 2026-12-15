scoreboard players set #bot_cover_ok dd_ctx 0
execute if score #n dd_ctx = #bot_total dd_ctx run scoreboard players set #bot_cover_ok dd_ctx 1
execute if score #bot_cover_ok dd_ctx matches 1 run return 0
execute if score #bot_enemy_min dd_ctx matches ..2 if score #type dd_ctx matches 13..14 run scoreboard players set #bot_cover_ok dd_ctx 1
execute unless score #type dd_ctx = #bot_type dd_ctx run return 0
scoreboard players operation #cover_threshold dd_ctx = #high dd_ctx
function doudizhu:bot/cover_risk
# Benefit is the reduction in public reply possibilities. Remaining
# replies are already priced by plan_pressure, not subtracted again here.
scoreboard players operation #cover_score dd_ctx = #cover_before dd_ctx
scoreboard players operation #cover_score dd_ctx -= #cover_risk dd_ctx
# Imminent matching-size finish needs reliable blocking, not just pressure.
execute if score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players operation #cover_score dd_ctx -= #cover_risk dd_ctx
scoreboard players set #cover_weight dd_ctx 2
execute if score #type dd_ctx matches 2 run scoreboard players set #cover_weight dd_ctx 8
scoreboard players operation #cover_score dd_ctx *= #cover_weight dd_ctx
execute if score #cover_risk dd_ctx matches 0 run scoreboard players add #cover_score dd_ctx 20
scoreboard players set #cover_limit dd_ctx 36
scoreboard players operation #cover_score dd_ctx < #cover_limit dd_ctx
# Compare residual structure to passing; charge actual pair/triple/bomb splits.
scoreboard players operation #cover_score dd_ctx += #cover_shape dd_ctx
scoreboard players operation #cover_score dd_ctx -= #shape_groups dd_ctx
function doudizhu:bot/cover_patterns
scoreboard players operation #cover_score dd_ctx += #cover_patterns dd_ctx
scoreboard players operation #cover_score dd_ctx -= #cover_patterns_before dd_ctx
scoreboard players remove #cover_score dd_ctx 15
execute if score #high dd_ctx matches 14.. run scoreboard players remove #cover_score dd_ctx 12
execute if score #high dd_ctx matches 15.. run scoreboard players remove #cover_score dd_ctx 10
execute if score #high dd_ctx matches 16.. run scoreboard players remove #cover_score dd_ctx 30
execute if score #r3 dd_ctx matches 1.. if score #r3 dd_ctx < #have3 dd_ctx if score #have3 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r3 dd_ctx matches 1.. if score #r3 dd_ctx < #have3 dd_ctx if score #have3 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r3 dd_ctx matches 1.. if score #r3 dd_ctx < #have3 dd_ctx if score #have3 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r4 dd_ctx matches 1.. if score #r4 dd_ctx < #have4 dd_ctx if score #have4 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r4 dd_ctx matches 1.. if score #r4 dd_ctx < #have4 dd_ctx if score #have4 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r4 dd_ctx matches 1.. if score #r4 dd_ctx < #have4 dd_ctx if score #have4 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r5 dd_ctx matches 1.. if score #r5 dd_ctx < #have5 dd_ctx if score #have5 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r5 dd_ctx matches 1.. if score #r5 dd_ctx < #have5 dd_ctx if score #have5 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r5 dd_ctx matches 1.. if score #r5 dd_ctx < #have5 dd_ctx if score #have5 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r6 dd_ctx matches 1.. if score #r6 dd_ctx < #have6 dd_ctx if score #have6 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r6 dd_ctx matches 1.. if score #r6 dd_ctx < #have6 dd_ctx if score #have6 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r6 dd_ctx matches 1.. if score #r6 dd_ctx < #have6 dd_ctx if score #have6 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r7 dd_ctx matches 1.. if score #r7 dd_ctx < #have7 dd_ctx if score #have7 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r7 dd_ctx matches 1.. if score #r7 dd_ctx < #have7 dd_ctx if score #have7 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r7 dd_ctx matches 1.. if score #r7 dd_ctx < #have7 dd_ctx if score #have7 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r8 dd_ctx matches 1.. if score #r8 dd_ctx < #have8 dd_ctx if score #have8 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r8 dd_ctx matches 1.. if score #r8 dd_ctx < #have8 dd_ctx if score #have8 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r8 dd_ctx matches 1.. if score #r8 dd_ctx < #have8 dd_ctx if score #have8 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r9 dd_ctx matches 1.. if score #r9 dd_ctx < #have9 dd_ctx if score #have9 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r9 dd_ctx matches 1.. if score #r9 dd_ctx < #have9 dd_ctx if score #have9 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r9 dd_ctx matches 1.. if score #r9 dd_ctx < #have9 dd_ctx if score #have9 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r10 dd_ctx matches 1.. if score #r10 dd_ctx < #have10 dd_ctx if score #have10 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r10 dd_ctx matches 1.. if score #r10 dd_ctx < #have10 dd_ctx if score #have10 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r10 dd_ctx matches 1.. if score #r10 dd_ctx < #have10 dd_ctx if score #have10 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r11 dd_ctx matches 1.. if score #r11 dd_ctx < #have11 dd_ctx if score #have11 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r11 dd_ctx matches 1.. if score #r11 dd_ctx < #have11 dd_ctx if score #have11 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r11 dd_ctx matches 1.. if score #r11 dd_ctx < #have11 dd_ctx if score #have11 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r12 dd_ctx matches 1.. if score #r12 dd_ctx < #have12 dd_ctx if score #have12 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r12 dd_ctx matches 1.. if score #r12 dd_ctx < #have12 dd_ctx if score #have12 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r12 dd_ctx matches 1.. if score #r12 dd_ctx < #have12 dd_ctx if score #have12 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r13 dd_ctx matches 1.. if score #r13 dd_ctx < #have13 dd_ctx if score #have13 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r13 dd_ctx matches 1.. if score #r13 dd_ctx < #have13 dd_ctx if score #have13 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r13 dd_ctx matches 1.. if score #r13 dd_ctx < #have13 dd_ctx if score #have13 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r14 dd_ctx matches 1.. if score #r14 dd_ctx < #have14 dd_ctx if score #have14 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r14 dd_ctx matches 1.. if score #r14 dd_ctx < #have14 dd_ctx if score #have14 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r14 dd_ctx matches 1.. if score #r14 dd_ctx < #have14 dd_ctx if score #have14 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #r15 dd_ctx matches 1.. if score #r15 dd_ctx < #have15 dd_ctx if score #have15 dd_ctx matches 2 run scoreboard players remove #cover_score dd_ctx 18
execute if score #r15 dd_ctx matches 1.. if score #r15 dd_ctx < #have15 dd_ctx if score #have15 dd_ctx matches 3 run scoreboard players remove #cover_score dd_ctx 28
execute if score #r15 dd_ctx matches 1.. if score #r15 dd_ctx < #have15 dd_ctx if score #have15 dd_ctx matches 4 run scoreboard players remove #cover_score dd_ctx 48
execute if score #have16 dd_ctx matches 1 if score #have17 dd_ctx matches 1 unless score #r16 dd_ctx = #r17 dd_ctx run scoreboard players remove #cover_score dd_ctx 180
# Landlord passing a lower/equal single reduces urgency, but proves no absence.
execute if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 1.. unless score #bot_lord_pass dd_ctx > #bot_high dd_ctx run scoreboard players remove #cover_score dd_ctx 40
execute if score #bot_enemy_min dd_ctx matches ..5 run scoreboard players add #cover_score dd_ctx 20
execute if score #bot_enemy_min dd_ctx matches ..2 run scoreboard players add #cover_score dd_ctx 70
execute if score #bot_mate_count dd_ctx matches ..2 unless score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players remove #cover_score dd_ctx 40
execute if score #cover_score dd_ctx matches 1.. run scoreboard players set #bot_cover_ok dd_ctx 1
scoreboard players operation #bot_cost dd_ctx -= #cover_score dd_ctx
