# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(label)"]
$data modify storage aeroplane_chess:ui buttons append value {label:{"translate":"fimel_card.game.15.aeroplane_chess.ui.append_button.text_001","fallback":"%1$s","with":[$(label)]},width:180,action:{type:"minecraft:run_command",command:"trigger ac_action set $(code)"}}
