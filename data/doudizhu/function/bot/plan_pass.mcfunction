# Compare passing against the same whole-hand decomposition as actual replies.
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
scoreboard players set #decomp_best dd_ctx 2147483647
scoreboard players set #runout_turns dd_ctx 20
function doudizhu:bot/decomp_variant1
function doudizhu:bot/decomp_variant2
function doudizhu:bot/decomp_variant3
scoreboard players operation #plan_pass dd_ctx = #decomp_best dd_ctx
execute unless score #bot_team_last dd_ctx matches 1 if score #bot_type dd_ctx matches 1 run function doudizhu:bot/pass_flexibility
# Losing initiative gets costlier as the holder approaches a finish or
# repeatedly sheds the same format without either opponent intervening.
execute unless score #bot_team_last dd_ctx matches 1 run function doudizhu:bot/pass_tempo
execute unless score #bot_team_last dd_ctx matches 1 run scoreboard players add #plan_pass dd_ctx 12
execute unless score #bot_team_last dd_ctx matches 1 if score #decomp_turns dd_ctx matches ..2 run scoreboard players add #plan_pass dd_ctx 128
execute unless score #bot_team_last dd_ctx matches 1 if score #bot_enemy_min dd_ctx matches ..2 run scoreboard players add #plan_pass dd_ctx 192
execute if score #bot_cover dd_ctx matches 1 if score #bot_enemy_min dd_ctx = #bot_len dd_ctx run scoreboard players add #plan_pass dd_ctx 192
execute unless score #plan_pass dd_ctx < #plan_best dd_ctx run return 0
scoreboard players operation #plan_best dd_ctx = #plan_pass dd_ctx
scoreboard players set #bot_found dd_ctx 0
tag @e[tag=dd.hand] remove dd.plan_pick
