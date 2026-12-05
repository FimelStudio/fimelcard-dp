execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 14 run return 0
execute if data storage sanguosha:runtime frame{kind:18,target:0,targets:[]} run return 0
$execute if data storage sanguosha:runtime frame{kind:7} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:8} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:9} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:10} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:11} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:12} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:13} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:14} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:15} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:16} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:17} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
$execute if data storage sanguosha:runtime frame{kind:18} run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"jizhi"}}
