$execute unless data entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.judges[$(index)] run return 0
$data modify storage sanguosha:visual physical set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.judges[$(index)]
function sanguosha:visual/physical with storage sanguosha:visual physical
