execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_chain 0
function sanguosha:feedback/chain_released
function sanguosha:damage/start with storage sanguosha:runtime frame
