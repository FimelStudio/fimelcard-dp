execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipplay matches 1 run return run function sanguosha:turn/discard with storage sanguosha:runtime frame
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 4
function sanguosha:system/bump
