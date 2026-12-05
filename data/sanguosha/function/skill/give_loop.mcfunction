execute unless data storage sanguosha:runtime costs[0] run return 0
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime costs[0]
data remove storage sanguosha:runtime costs[0]
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/give with storage sanguosha:runtime cost
function sanguosha:skill/give_loop
