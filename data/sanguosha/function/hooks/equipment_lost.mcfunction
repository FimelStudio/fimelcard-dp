execute unless score @s sgs_alive matches 1 run return 0
execute if data storage sanguosha:runtime lost{key:"silver_lion"} run function sanguosha:health/heal {n:1}
execute if score @s sgs_hero matches 22 run function sanguosha:hooks/self_offer {skill:"xiaoji"}
