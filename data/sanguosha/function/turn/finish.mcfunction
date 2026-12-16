scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 6
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/next","actor":$(actor)}}
function sanguosha:hooks/finish with storage sanguosha:runtime frame
