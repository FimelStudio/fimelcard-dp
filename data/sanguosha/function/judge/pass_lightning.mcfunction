scoreboard players operation #lightning_order sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
scoreboard players set #lightning_found sgs_ctx 0
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
execute if score #lightning_found sgs_ctx matches 0 run function sanguosha:judge/lightning_scan
function sanguosha:system/dirty
