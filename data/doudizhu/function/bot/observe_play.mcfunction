# Same-format leads after both opponents pass are public tempo evidence.
scoreboard players set #observe_chain dd_ctx 0
execute if score #type dd_ctx = @s dd_ai_shape if score @e[tag=dd.current,limit=1] dd_type matches 0 if score @s dd_seat = @e[tag=dd.current,limit=1] dd_last run scoreboard players set #observe_chain dd_ctx 1
execute unless score #observe_chain dd_ctx matches 1 run scoreboard players set @s dd_ai_chain 0
scoreboard players add @s dd_ai_chain 1
execute if score @s dd_ai_chain matches 5.. run scoreboard players set @s dd_ai_chain 4
scoreboard players operation @s dd_ai_shape = #type dd_ctx
# Later plays invalidate earlier soft pass-strength evidence.
scoreboard players set @s dd_ai_pass 0
