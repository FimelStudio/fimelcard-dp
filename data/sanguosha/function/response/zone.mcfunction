data remove storage sanguosha:runtime choice
data modify storage sanguosha:runtime choice set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.chosen_option
execute unless data storage sanguosha:runtime choice.id run return 0
function sanguosha:response/zone_apply with storage sanguosha:runtime choice
