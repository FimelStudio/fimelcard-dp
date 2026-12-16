$execute if data storage sanguosha:runtime cost{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/discard {id:$(id)}
$execute unless data storage sanguosha:runtime cost{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"$(zone)",to:0}
