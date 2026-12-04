# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(seat)号位 · "]
$data modify storage love_letter:ui buttons append value {label:{"translate":"fimel_card.game.17.love_letter.ui.target_append.text_001","fallback":"%1$s号位 · ","with":[{"translate":"$(seat)","fallback":"$(seat)"}],extra:[$(label)]},width:200,action:{type:"minecraft:run_command",command:"trigger ll_action set $(code)"}}
