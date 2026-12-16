scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_luoyi 0
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk 0
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 25 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"biyue"}}
