execute store result storage sanguosha:runtime frame.before int 1 run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:2}
function sanguosha:skill/yiji_record with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.skill set value "yiji"
function sanguosha:skill/select with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"yiji"}
