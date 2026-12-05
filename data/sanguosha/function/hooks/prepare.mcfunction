$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 7 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"luoshen"}}
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 11 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"guanxing"}}
