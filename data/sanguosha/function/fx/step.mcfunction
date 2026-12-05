function sanguosha:fx/find
execute unless data entity @s data.fx.path[0] run return run function sanguosha:fx/advance
data modify storage sanguosha:fx point set from entity @s data.fx.path[0]
data modify storage sanguosha:fx point.sx set from entity @s data.fx.source_position.x
data modify storage sanguosha:fx point.sz set from entity @s data.fx.source_position.z
function sanguosha:fx/move with storage sanguosha:fx point
data remove entity @s data.fx.path[0]
