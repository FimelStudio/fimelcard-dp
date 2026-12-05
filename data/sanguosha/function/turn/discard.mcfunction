execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 5
function sanguosha:hooks/discard with storage sanguosha:runtime frame
