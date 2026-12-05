execute unless data storage sanguosha:shuffle pool[0] run return 0
execute store result score #pool sgs_ctx run data get storage sanguosha:shuffle pool
scoreboard players remove #pool sgs_ctx 1
execute store result storage sanguosha:shuffle last int 1 run scoreboard players get #pool sgs_ctx
function sanguosha:deck/random_index with storage sanguosha:shuffle
function sanguosha:deck/shuffle_take with storage sanguosha:shuffle
function sanguosha:deck/shuffle_loop
