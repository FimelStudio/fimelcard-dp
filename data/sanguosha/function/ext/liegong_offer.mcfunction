execute store result score #target_hand sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand
function sanguosha:rules/range
scoreboard players set #liegong sgs_ctx 0
execute if score #target_hand sgs_ctx >= @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_hp run scoreboard players set #liegong sgs_ctx 1
execute if score #target_hand sgs_ctx <= #range sgs_ctx run scoreboard players set #liegong sgs_ctx 1
execute if score #liegong sgs_ctx matches 1 run function sanguosha:ext/liegong_enqueue
