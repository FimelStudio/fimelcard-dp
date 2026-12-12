$execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 2 if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_team matches 1 run function sanguosha:queue/push {"event":{"fn":"sanguosha:ddz/bahu","actor":$(actor)}}
$execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hero matches 7 run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"luoshen"}}
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"guanxing"}] run function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"guanxing"}}
function sanguosha:ext/prepare with storage sanguosha:runtime frame
