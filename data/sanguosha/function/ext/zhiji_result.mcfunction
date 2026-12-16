execute if data storage sanguosha:runtime frame{offered_card:0} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:health/heal {n:1}
execute unless data storage sanguosha:runtime frame{offered_card:0} as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:deck/draw {n:2}
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify storage sanguosha:runtime offered.skill set value "guanxing"
data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.actor
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
