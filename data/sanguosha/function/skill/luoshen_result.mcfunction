$execute unless predicate {condition:"minecraft:value_check",value:$(jred),range:0} run return 0
$execute if predicate {condition:"minecraft:value_check",value:$(jcard),range:0} run return 0
$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard[{id:$(jcard)}] run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard[{id:$(jcard)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard[{id:$(jcard)}]
$function sanguosha:queue/push {"event":{"fn":"sanguosha:skill/offer","actor":$(actor),"skill":"luoshen"}}
function sanguosha:system/bump
