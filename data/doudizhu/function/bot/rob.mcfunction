function doudizhu:bot/bid_strength
scoreboard players set #action dd_ctx 206
execute if score @e[tag=dd.current,limit=1] dd_bid matches 0 if score #bid_target dd_ctx matches 1.. run scoreboard players set #action dd_ctx 204
execute if score @e[tag=dd.current,limit=1] dd_bid matches 1 if score #bid_target dd_ctx matches 2.. run scoreboard players set #action dd_ctx 205
function doudizhu:bid/rob_submit
