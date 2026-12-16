execute if data storage sanguosha:runtime frame{transferred:1b} run return 0
execute if data storage sanguosha:runtime frame{chain_damage:1} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.source,limit=1] data.sgs.equipment.weapon{key:"ice_sword"} run return 0
execute unless data storage sanguosha:runtime frame{prompt_kind:"jink"} run return 0
execute unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[0] unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id unless data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run return 0
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime offered.skill set value "ice_sword"
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
