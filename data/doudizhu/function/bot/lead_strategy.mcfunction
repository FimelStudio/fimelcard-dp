# Only immediate threat handling. No rank cutoff or per-type shedding order.
execute if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run scoreboard players add #bot_cost dd_ctx 100
execute if score #bot_enemy_min dd_ctx matches 1 if score #type dd_ctx matches 1 unless score #bot_feed_single dd_ctx matches 1 run function doudizhu:bot/emergency
