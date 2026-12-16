execute unless score @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_alive matches 1 run return 0
scoreboard players add @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq 1
execute store result storage sanguosha:runtime frame.attack int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_seq
data modify storage sanguosha:runtime frame.ignore_armor set value 0
execute if data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"qinggang_sword"} run data modify storage sanguosha:runtime frame.ignore_armor set value 1
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source
function sanguosha:slash/save with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/load_armor"
function sanguosha:queue/copy
function sanguosha:hooks/slash with storage sanguosha:runtime frame
