data modify storage sanguosha:response scan set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
function sanguosha:response/scan_loop
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id run function sanguosha:response/scan_equipment {slot:"weapon"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor.id run function sanguosha:response/scan_equipment {slot:"armor"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id run function sanguosha:response/scan_equipment {slot:"offhorse"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse.id run function sanguosha:response/scan_equipment {slot:"defhorse"}
function sanguosha:response/spear_possible
