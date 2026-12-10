execute if score @e[tag=dd.current,limit=1] dd_bidmode matches 1 run return run function doudizhu:bot/rob
execute if score @e[tag=dd.current,limit=1] dd_bidmode matches 2 run return run function doudizhu:bid/speed_submit
function doudizhu:bot/bid_strength
scoreboard players set #action dd_ctx 200
execute if score #bid_target dd_ctx > @e[tag=dd.current,limit=1] dd_bid run scoreboard players operation #action dd_ctx += #bid_target dd_ctx
function doudizhu:bid/submit
