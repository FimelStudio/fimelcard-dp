$data modify storage sanguosha:runtime converted set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}]
$execute unless data storage sanguosha:runtime frame.selected[{zone:"hand"}] run data modify storage sanguosha:runtime converted set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone)
data modify storage sanguosha:runtime frame.red set from storage sanguosha:runtime converted.red
data modify storage sanguosha:runtime frame.suit set from storage sanguosha:runtime converted.suit
data modify storage sanguosha:runtime frame.rank set from storage sanguosha:runtime converted.rank
