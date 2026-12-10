data modify storage sanguosha:runtime offered set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime offered.fn set value "sanguosha:skill/offer"
data modify storage sanguosha:runtime offered.skill set value "xingshang"
data modify storage sanguosha:runtime offered.continuation set value "sanguosha:engine/noop"
execute store result storage sanguosha:runtime offered.actor int 1 run scoreboard players get @s sgs_seat
data modify storage sanguosha:runtime offered.loot set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon.id run data modify storage sanguosha:runtime offered.loot append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.weapon
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor.id run data modify storage sanguosha:runtime offered.loot append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.armor
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse.id run data modify storage sanguosha:runtime offered.loot append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.offhorse
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse.id run data modify storage sanguosha:runtime offered.loot append from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.defhorse
execute if data storage sanguosha:runtime offered.loot[0] run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.queue prepend from storage sanguosha:runtime offered
