scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase 2
$function sanguosha:queue/push {"event":{"fn":"sanguosha:turn/draw","actor":$(actor)}}
$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{skip_judge:1b} run function sanguosha:queue/push {"event":{"fn":"sanguosha:judge/next","actor":$(actor)}}

$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext{skip_judge:1b} run function sanguosha:queue/push {"event":{"fn":"sanguosha:ddz/feiyang_offer","actor":$(actor)}}
