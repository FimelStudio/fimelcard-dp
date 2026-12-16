data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/jieming_repeat"
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime offered.need set from storage sanguosha:runtime frame.amount
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
