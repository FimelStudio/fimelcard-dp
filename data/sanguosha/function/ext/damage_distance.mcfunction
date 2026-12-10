data modify storage sanguosha:runtime frame.kuanggu set value 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.hero.skills[{key:"kuanggu"}] run return 0
tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
tag @e[type=minecraft:marker,tag=sgs.source,limit=1] add sgs.actor
function sanguosha:rules/distance
execute if score #distance sgs_ctx matches ..1 run data modify storage sanguosha:runtime frame.kuanggu set value 1
function sanguosha:queue/context with storage sanguosha:runtime frame
