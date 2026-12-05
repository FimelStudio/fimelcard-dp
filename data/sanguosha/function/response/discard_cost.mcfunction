tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(owner) run tag @s add sgs.actor
$execute if data storage sanguosha:runtime response{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/discard {id:$(id)}
$execute unless data storage sanguosha:runtime response{zone:"hand"} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:equipment/remove {slot:"$(zone)",to:0}
function sanguosha:feedback/response with storage sanguosha:runtime response
function sanguosha:queue/context with storage sanguosha:runtime frame
