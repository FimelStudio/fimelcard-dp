execute if score #riot_left sgs_ctx matches ..0 run return 0
scoreboard players operation #riot_slot sgs_ctx = #riot_order sgs_ctx
scoreboard players operation #riot_slot sgs_ctx %= #eight sgs_ctx
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #riot_slot sgs_ctx unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat run function sanguosha:ext/luanwu_event
scoreboard players remove #riot_order sgs_ctx 1
scoreboard players remove #riot_left sgs_ctx 1
function sanguosha:ext/luanwu_enqueue
