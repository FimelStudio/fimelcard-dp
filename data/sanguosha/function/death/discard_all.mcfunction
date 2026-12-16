data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.hand[]
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.judges[]
execute if data entity @s data.sgs.equipment.weapon.id run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.equipment.weapon
execute if data entity @s data.sgs.equipment.armor.id run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.equipment.armor
execute if data entity @s data.sgs.equipment.offhorse.id run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.equipment.offhorse
execute if data entity @s data.sgs.equipment.defhorse.id run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.discard append from entity @s data.sgs.equipment.defhorse
data modify entity @s data.sgs.hand set value []
data modify entity @s data.sgs.judges set value []
data modify entity @s data.sgs.equipment set value {}
