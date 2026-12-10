execute if score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_hero matches 20 run function sanguosha:combat/offer_liuli
execute if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_hero matches 13 run function sanguosha:combat/offer_tieji
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"double_sword"} run function sanguosha:combat/offer_double_sword
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"fan"} if data storage sanguosha:runtime frame{element:"normal"} run function sanguosha:combat/offer_fan with storage sanguosha:runtime frame
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"liegong"}] if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 4 if score @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn run function sanguosha:ext/liegong_offer
function sanguosha:ext/jiang_attack
