execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0] run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] run return 0
data modify storage sanguosha:runtime frame.pindian_actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.pindian_target set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.stage set value 0
data modify storage sanguosha:runtime frame.stake_a set value {"id":0,"rank":0}
data modify storage sanguosha:runtime frame.stake_b set value {"id":0,"rank":0}
function sanguosha:ext/pindian/ask
