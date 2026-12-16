scoreboard players operation #cover_threshold dd_ctx = #bot_high dd_ctx
function doudizhu:bot/cover_risk
scoreboard players operation #cover_before dd_ctx = #cover_risk dd_ctx
execute unless score #cover_before dd_ctx matches 1.. run return 0
scoreboard players set #bot_cover dd_ctx 1
scoreboard players set #bot_friend dd_ctx 0
# Baseline shape of keeping the entire hand. Actual selections are untouched.
scoreboard players set #r3 dd_ctx 0
scoreboard players set #r4 dd_ctx 0
scoreboard players set #r5 dd_ctx 0
scoreboard players set #r6 dd_ctx 0
scoreboard players set #r7 dd_ctx 0
scoreboard players set #r8 dd_ctx 0
scoreboard players set #r9 dd_ctx 0
scoreboard players set #r10 dd_ctx 0
scoreboard players set #r11 dd_ctx 0
scoreboard players set #r12 dd_ctx 0
scoreboard players set #r13 dd_ctx 0
scoreboard players set #r14 dd_ctx 0
scoreboard players set #r15 dd_ctx 0
scoreboard players set #r16 dd_ctx 0
scoreboard players set #r17 dd_ctx 0
scoreboard players set #bot_cost dd_ctx 0
function doudizhu:bot/shape
scoreboard players operation #cover_shape dd_ctx = #shape_groups dd_ctx
function doudizhu:bot/cover_patterns
scoreboard players operation #cover_patterns_before dd_ctx = #cover_patterns dd_ctx
