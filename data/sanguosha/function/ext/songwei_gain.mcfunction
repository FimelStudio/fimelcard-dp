data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lord
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"songwei"}
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:1}
