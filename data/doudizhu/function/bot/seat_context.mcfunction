scoreboard players operation #bot_other dd_ctx = @s dd_seat
scoreboard players set #bot_count dd_ctx 0
execute as @e[tag=dd.card] if score @s dd_id = #bot_table dd_ctx if score @s dd_owner = #bot_other dd_ctx run scoreboard players add #bot_count dd_ctx 1
execute unless score #bot_count dd_ctx matches 1.. run return 0
scoreboard players operation #bot_wrap dd_ctx < @s dd_seat
execute if score @s dd_seat > #bot_seat dd_ctx run scoreboard players operation #bot_next dd_ctx < @s dd_seat
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate dd_ctx = @s dd_seat
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate_count dd_ctx = #bot_count dd_ctx
execute unless score #bot_seat dd_ctx = #bot_lord dd_ctx unless score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_mate_shape dd_ctx = @s dd_ai_shape
execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_pass dd_ctx = @s dd_ai_pass
execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_shape dd_ctx = @s dd_ai_shape
execute if score @s dd_seat = #bot_lord dd_ctx run scoreboard players operation #bot_lord_chain dd_ctx = @s dd_ai_chain
execute if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players operation #bot_last_count dd_ctx = #bot_count dd_ctx
execute if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players operation #bot_last_chain dd_ctx = @s dd_ai_chain
