scoreboard players set #bot_next dd_ctx 99
scoreboard players set #bot_wrap dd_ctx 99
scoreboard players set #bot_mate dd_ctx 0
scoreboard players set #bot_mate_count dd_ctx 99
scoreboard players set #bot_mate_shape dd_ctx 0
scoreboard players set #bot_lord_pass dd_ctx 0
scoreboard players set #bot_lord_shape dd_ctx 0
scoreboard players set #bot_lord_chain dd_ctx 0
scoreboard players set #bot_last_count dd_ctx 99
scoreboard players set #bot_last_chain dd_ctx 0
execute as @e[tag=dd.actor] if score @s dd_id = #bot_table dd_ctx unless score @s dd_seat = #bot_seat dd_ctx run function doudizhu:bot/seat_context
execute if score #bot_next dd_ctx matches 99 run scoreboard players operation #bot_next dd_ctx = #bot_wrap dd_ctx
scoreboard players set #bot_feed_single dd_ctx 0
execute if score #bot_next dd_ctx = #bot_mate dd_ctx if score #bot_mate_count dd_ctx matches 1 run scoreboard players set #bot_feed_single dd_ctx 1
function doudizhu:bot/memory
function doudizhu:bot/resource_context
