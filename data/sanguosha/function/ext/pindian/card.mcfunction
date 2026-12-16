$execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(id)}] run return 0
function sanguosha:prompt/close
execute if data storage sanguosha:runtime frame{stage:0} run data modify storage sanguosha:runtime frame.stake_a set from storage sanguosha:runtime response
execute if data storage sanguosha:runtime frame{stage:1} run data modify storage sanguosha:runtime frame.stake_b set from storage sanguosha:runtime response
$execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/commit {id:$(id)}
execute if data storage sanguosha:runtime frame{stage:1} run return run function sanguosha:ext/pindian/finish
data modify storage sanguosha:runtime frame.stage set value 1
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.pindian_target
function sanguosha:ext/pindian/ask
