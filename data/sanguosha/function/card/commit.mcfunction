$execute unless data entity @s data.sgs.hand[{id:$(id)}] run return 0
$data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing append from entity @s data.sgs.hand[{id:$(id)}]
$data remove entity @s data.sgs.hand[{id:$(id)}]
function sanguosha:hooks/hand_changed
function sanguosha:system/bump
