execute unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand[0] run return 0
execute store result score #random_count sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hand
scoreboard players remove #random_count sgs_ctx 1
execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #random_count sgs_ctx
function sanguosha:deck/random_index with storage sanguosha:shuffle
function sanguosha:skill/fanjian_take with storage sanguosha:shuffle
