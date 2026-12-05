execute unless score @s sgs_alive matches 1 run return 0
execute if score @s sgs_hero matches 21 unless data entity @s data.sgs.hand[0] run function sanguosha:hooks/self_offer {skill:"lianying"}
