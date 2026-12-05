# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon.id run function sanguosha:ui/equipment_button {slot:"weapon"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor.id run function sanguosha:ui/equipment_button {slot:"armor"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.offhorse.id run function sanguosha:ui/equipment_button {slot:"offhorse"}
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.defhorse.id run function sanguosha:ui/equipment_button {slot:"defhorse"}
