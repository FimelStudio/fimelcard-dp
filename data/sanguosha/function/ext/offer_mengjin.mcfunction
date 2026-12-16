data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify storage sanguosha:runtime offered.skill set value "mengjin"
data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.source
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
