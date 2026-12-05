$execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.processing[{id:$(card),key:"slash"}] run return 0
execute if data storage sanguosha:runtime frame{skill:"wusheng"} run return 0
execute if data storage sanguosha:runtime frame{skill:"longdan"} run return 0
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime offered.skill set value "fan"
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
