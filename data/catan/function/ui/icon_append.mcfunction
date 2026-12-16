# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(icon)"," $(label)"]
$data modify storage catan:ui buttons append value {label:{text:"",extra:[{"translate":"$(icon)","fallback":"$(icon)",font:"card:catan",color:"white"},{"translate":"fimel_card.game.21.catan.ui.icon_append.text_001","fallback":" %1$s","with":[$(label)],color:"$(color)"}]},width:$(button_width),action:{type:"run_command",command:"trigger ca_action set $(code)"}}
