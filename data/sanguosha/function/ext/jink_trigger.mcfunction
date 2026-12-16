execute unless data storage sanguosha:runtime response{effective_kind:2} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hero.skills[{key:"leiji"}] run return 0
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify storage sanguosha:runtime offered.skill set value "leiji"
data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime offered.leiji_reply set from storage sanguosha:runtime response.id
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
