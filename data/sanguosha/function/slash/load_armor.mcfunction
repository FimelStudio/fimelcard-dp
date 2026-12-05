$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.attacks.a$(attack) run return 0
$data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.attacks.a$(attack)
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.attacks.a$(attack)
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:slash/armor with storage sanguosha:runtime frame
