function sanguosha:ext/base_slash_missed with storage sanguosha:runtime frame
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"mengjin"}] if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run function sanguosha:ext/offer_mengjin
