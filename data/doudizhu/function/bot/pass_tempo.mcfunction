scoreboard players operation #tempo_turns dd_ctx = #bot_last_count dd_ctx
scoreboard players operation #tempo_turns dd_ctx += #bot_len dd_ctx
scoreboard players remove #tempo_turns dd_ctx 1
scoreboard players operation #tempo_turns dd_ctx /= #bot_len dd_ctx
scoreboard players set #tempo_urgency dd_ctx 5
scoreboard players operation #tempo_urgency dd_ctx -= #tempo_turns dd_ctx
scoreboard players set #tempo_zero dd_ctx 0
scoreboard players operation #tempo_urgency dd_ctx > #tempo_zero dd_ctx
scoreboard players operation #tempo_chain dd_ctx = #bot_last_chain dd_ctx
scoreboard players remove #tempo_chain dd_ctx 1
scoreboard players operation #tempo_chain dd_ctx > #tempo_zero dd_ctx
scoreboard players set #tempo_cap dd_ctx 3
scoreboard players operation #tempo_chain dd_ctx < #tempo_cap dd_ctx
scoreboard players operation #tempo_urgency dd_ctx += #tempo_chain dd_ctx
scoreboard players set #tempo_weight dd_ctx 16
scoreboard players operation #tempo_urgency dd_ctx *= #tempo_weight dd_ctx
scoreboard players operation #plan_pass dd_ctx += #tempo_urgency dd_ctx
