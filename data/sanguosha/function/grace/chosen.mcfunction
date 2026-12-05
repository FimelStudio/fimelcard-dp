$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[{id:$(offered_card)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[{id:$(offered_card)}]
$data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.market[{id:$(offered_card)}]
function sanguosha:system/bump
