function sanguosha:combat/kylin_offer
$data modify storage sanguosha:runtime frame.actor set value $(target)
function sanguosha:queue/context with storage sanguosha:runtime frame
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 1 run function sanguosha:skill/offer_jianxiong with storage sanguosha:runtime frame
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 2 if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_alive matches 1 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(target),"source":$(source),"target":$(target),"skill":"fankui"}}
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 3 if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_alive matches 1 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(target),"source":$(source),"target":$(source),"skill":"ganglie"}}
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 6 run function sanguosha:skill/yiji_offers with storage sanguosha:runtime frame
