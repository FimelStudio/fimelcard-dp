execute if score #auto_cost sgs_ctx matches ..0 run return 0
data remove storage sanguosha:runtime cost
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0] run data modify storage sanguosha:runtime cost set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[0]
data modify storage sanguosha:runtime cost.zone set value "hand"
execute unless data storage sanguosha:runtime cost.id if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id run data modify storage sanguosha:runtime cost set value {zone:"weapon"}
execute unless data storage sanguosha:runtime cost.id if data storage sanguosha:runtime cost{zone:"weapon"} run data modify storage sanguosha:runtime cost.id set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id
execute unless data storage sanguosha:runtime cost.id if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor.id run data modify storage sanguosha:runtime cost set value {zone:"armor"}
execute unless data storage sanguosha:runtime cost.id if data storage sanguosha:runtime cost{zone:"armor"} run data modify storage sanguosha:runtime cost.id set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor.id
execute unless data storage sanguosha:runtime cost.id if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id run data modify storage sanguosha:runtime cost set value {zone:"offhorse"}
execute unless data storage sanguosha:runtime cost.id if data storage sanguosha:runtime cost{zone:"offhorse"} run data modify storage sanguosha:runtime cost.id set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id
execute unless data storage sanguosha:runtime cost.id if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse.id run data modify storage sanguosha:runtime cost set value {zone:"defhorse"}
execute unless data storage sanguosha:runtime cost.id if data storage sanguosha:runtime cost{zone:"defhorse"} run data modify storage sanguosha:runtime cost.id set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse.id
execute unless data storage sanguosha:runtime cost.id run return 0
function sanguosha:skill/discard_one with storage sanguosha:runtime cost
scoreboard players remove #auto_cost sgs_ctx 1
function sanguosha:ext/discard_auto_loop
