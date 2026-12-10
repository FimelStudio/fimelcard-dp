data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:ext/tianxiang_select"
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime offered.skill set value "tianxiang"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
