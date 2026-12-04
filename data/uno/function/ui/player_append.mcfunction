# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(line_seat)号位 "," · $(line_count)张 · $(line_score)分$(line_turn)\n"]
$data modify storage uno:ui players.extra append value {text:"",extra:[{"translate":"fimel_card.game.11.uno.ui.player_append.text_001","fallback":"%1$s号位 ","with":[{"translate":"$(line_seat)","fallback":"$(line_seat)"}],color:"gray"},$(line_name),{"translate":"fimel_card.game.11.uno.ui.player_append.text_002","fallback":" · %1$s张 · %2$s分%3$s\n","with":[$(line_count),{"translate":"$(line_score)","fallback":"$(line_score)"},{"translate":"$(line_turn)","fallback":"$(line_turn)"}],color:"gray"}]}
