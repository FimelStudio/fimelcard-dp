$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.attacks.a$(attack) run return 0
$data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.attacks.a$(attack)
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.skill set value "liuli"
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:skill/select with storage sanguosha:runtime frame
