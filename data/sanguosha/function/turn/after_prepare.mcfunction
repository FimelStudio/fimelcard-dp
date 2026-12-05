scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 2
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/draw","actor":$(actor)}}
$function sanguosha:queue/push {"event":{"fn":"sanguosha:judge/next","actor":$(actor)}}
