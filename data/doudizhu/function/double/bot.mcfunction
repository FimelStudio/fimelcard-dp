function doudizhu:action/context
function doudizhu:bot/bid_strength
scoreboard players set @s dd_factor 1
execute if score #bid_strength dd_ctx matches 19.. run scoreboard players set @s dd_factor 2
execute if score #bid_strength dd_ctx matches 28.. run scoreboard players set @s dd_factor 4
scoreboard players set @s dd_dchosen 1
function doudizhu:action/clear_context
