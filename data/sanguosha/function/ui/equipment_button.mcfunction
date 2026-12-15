# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui equipped set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(slot)
function sanguosha:i18n/call {"fn":"sanguosha:ui/equipment_label","source":"storage","target":"sanguosha:ui","path":"equipped","prefix":"equipped.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0,"description":0,"public_label":0}
