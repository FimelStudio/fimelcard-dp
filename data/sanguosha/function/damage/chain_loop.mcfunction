execute if score #chain_scan sgs_ctx matches ..0 run return 0
scoreboard players remove #chain_scan sgs_ctx 1
scoreboard players operation #chain_order sgs_ctx = #chain_start sgs_ctx
scoreboard players operation #chain_order sgs_ctx += #chain_scan sgs_ctx
scoreboard players operation #chain_order sgs_ctx %= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_chain matches 1 if score @s sgs_order = #chain_order sgs_ctx run function sanguosha:damage/chain_enqueue
function sanguosha:damage/chain_loop
