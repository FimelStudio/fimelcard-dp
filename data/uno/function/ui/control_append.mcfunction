# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(label)"]
$data modify storage uno:ui controls append value {label:{"translate":"fimel_card.game.11.uno.ui.control_append.text_001","fallback":"%1$s","with":[$(label)],color:"$(control_color)"},width:140,action:{type:"minecraft:run_command",command:"trigger un_action set $(code)"}}
