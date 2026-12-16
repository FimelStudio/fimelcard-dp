$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue[{fn:"sanguosha:damage/apply",damage_id:$(damage_id)}] run return 0
function sanguosha:skill/select with storage sanguosha:runtime frame
