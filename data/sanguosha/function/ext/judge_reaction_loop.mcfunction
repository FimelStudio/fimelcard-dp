execute if score #judge_left sgs_ctx matches ..0 run return 0
scoreboard players operation #judge_slot sgs_ctx = #judge_order sgs_ctx
scoreboard players operation #judge_slot sgs_ctx %= #eight sgs_ctx
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #judge_slot sgs_ctx run function sanguosha:ext/judge_enqueue
scoreboard players remove #judge_order sgs_ctx 1
scoreboard players remove #judge_left sgs_ctx 1
function sanguosha:ext/judge_reaction_loop
