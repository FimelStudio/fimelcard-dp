execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 3
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/play","actor":$(actor)}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipdraw matches 1 run return 0
function sanguosha:hooks/draw with storage sanguosha:runtime frame
