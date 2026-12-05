execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[-1] run return 0
data modify storage sanguosha:runtime delayed set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[-1]
data remove entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.judges[-1]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing append from storage sanguosha:runtime delayed
$function sanguosha:queue/push {"event":{"fn":"sanguosha:judge/next","actor":$(actor)}}
data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime delayed.id
data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime delayed.as_kind
data modify storage sanguosha:runtime frame.reason set from storage sanguosha:runtime delayed.as_key
$data modify storage sanguosha:runtime frame.target set value $(actor)
data modify storage sanguosha:runtime frame.source set value 0
function sanguosha:judge/schedule_delayed with storage sanguosha:runtime frame
