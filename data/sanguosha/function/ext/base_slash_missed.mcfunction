execute unless score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_alive matches 1 run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"blade"} run function sanguosha:combat/offer_blade
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"axe"} run function sanguosha:combat/offer_axe_cost
