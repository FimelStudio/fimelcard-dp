function sanguosha:feedback/skill {key:"shensu"}
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.ext.skip_judge set value 1b
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_skipdraw 1
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.red set value 0
data modify storage sanguosha:runtime frame.suit set value -1
data modify storage sanguosha:runtime frame.skill set value "shensu"
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.element set value "normal"
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/card with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"
function sanguosha:queue/copy
