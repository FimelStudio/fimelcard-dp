execute if score #mass_scan sgs_ctx matches ..0 run return 0
scoreboard players remove #mass_scan sgs_ctx 1
$scoreboard players set #mass_order sgs_ctx $(start)
scoreboard players operation #mass_order sgs_ctx += #mass_scan sgs_ctx
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_direction matches -1 run scoreboard players operation #mass_order sgs_ctx -= #mass_scan sgs_ctx
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_direction matches -1 run scoreboard players operation #mass_order sgs_ctx -= #mass_scan sgs_ctx
execute if score #mass_order sgs_ctx matches ..-1 run scoreboard players operation #mass_order sgs_ctx += @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
scoreboard players operation #mass_order sgs_ctx %= @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order = #mass_order sgs_ctx run function sanguosha:trick/mass_target with storage sanguosha:runtime mass
function sanguosha:trick/mass_loop with storage sanguosha:runtime mass
