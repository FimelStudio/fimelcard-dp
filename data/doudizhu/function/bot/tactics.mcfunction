# Public upper bounds are certain; pass/shape observations are soft evidence.
scoreboard players set #bot_control dd_ctx 0
execute if score #type dd_ctx matches 1 unless score #high dd_ctx < #unseen_single dd_ctx run scoreboard players set #bot_control dd_ctx 1
execute if score #type dd_ctx matches 2 unless score #high dd_ctx < #unseen_pair dd_ctx run scoreboard players set #bot_control dd_ctx 1
# Prefer a guaranteed re-entry when the residual hand is small.
execute if score #bot_control dd_ctx matches 1 if score #bot_total dd_ctx matches ..6 run scoreboard players remove #bot_cost dd_ctx 34
# Upstream farmer: make the landlord spend control cards. Never split bombs just to top.
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_next dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1..2 if score #bot_type dd_ctx matches 1..2 if score #high dd_ctx matches 12..15 run scoreboard players remove #bot_cost dd_ctx 30
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #bot_next dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1..2 if score #bot_type dd_ctx matches 1..2 if score #high dd_ctx matches 14..15 run scoreboard players remove #bot_cost dd_ctx 12
# Following a high single previously declined by landlord is slightly more attractive.
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx if score #type dd_ctx matches 1 if score #bot_lord_pass dd_ctx matches 11.. unless score #high dd_ctx < #bot_lord_pass dd_ctx run scoreboard players remove #bot_cost dd_ctx 8
# Lead low singles/pairs to the next-seat teammate with one/two cards.
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 if score #type dd_ctx matches 1 run scoreboard players remove #bot_cost dd_ctx 140
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 2 if score #bot_mate_shape dd_ctx matches 2 if score #type dd_ctx matches 2 run scoreboard players remove #bot_cost dd_ctx 95
# Matching teammate's observed sequence is only a small preference, not proof.
execute if score #bot_type dd_ctx matches 0 if score #bot_next dd_ctx = #bot_mate dd_ctx if score #type dd_ctx matches 6..10 if score #type dd_ctx = #bot_mate_shape dd_ctx run scoreboard players remove #bot_cost dd_ctx 16
# When nobody else has a higher pair, play AA before KK to keep flexible re-entry.
execute if score #type dd_ctx matches 2 if score #bot_control dd_ctx matches 1 if score #bot_total dd_ctx matches 7.. if score #high dd_ctx matches 14..15 run function doudizhu:bot/control_pair
execute if score #bot_type dd_ctx matches 2 if score #type dd_ctx matches 2 if score #high dd_ctx matches 14 if score #left13 dd_ctx matches 2 if score #bot_total dd_ctx matches 7.. run scoreboard players remove #bot_cost dd_ctx 12
