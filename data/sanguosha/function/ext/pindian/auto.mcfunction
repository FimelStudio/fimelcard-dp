execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0] run return run function sanguosha:ext/pindian/abandon
data modify storage sanguosha:runtime response set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0]
data modify storage sanguosha:runtime response.zone set value "hand"
function sanguosha:ext/pindian/card with storage sanguosha:runtime response
