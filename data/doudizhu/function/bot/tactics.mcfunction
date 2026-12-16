# Cooperation/evidence only; no fixed-point top-card or AA/KK bonuses.
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 11.. unless score #high dd_ctx < #bot_lord_pass dd_ctx run scoreboard players remove #bot_cost dd_ctx 8
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 if score #type dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 140
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 2 if score #bot_mate_shape dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players remove #bot_cost dd_ctx 95
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #type dd_ctx matches 6..10 if score #type dd_ctx = #bot_mate_shape dd_ctx run scoreboard players remove #bot_cost dd_ctx 16
