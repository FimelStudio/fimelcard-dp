$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}] run return 0
$data modify storage sanguosha:runtime cleanup_card set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
execute if data storage sanguosha:runtime cleanup_card.savage_user run function sanguosha:ext/juxiang_cleanup with storage sanguosha:runtime cleanup_card
$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card)}]
function sanguosha:system/dirty
