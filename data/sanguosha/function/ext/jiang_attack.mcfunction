execute unless data storage sanguosha:runtime frame{red:1} run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"jiang"}] run function sanguosha:ext/offer_jiang_source
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hero.skills[{key:"jiang"}] run function sanguosha:ext/offer_jiang_target
