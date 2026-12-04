# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(line_seat)号位 "," · 队$(line_team)$(line_count)$(line_status)\n"]
$data modify storage guandan:ui rows.extra append value {text:"",extra:[{"translate":"fimel_card.game.18.guandan.ui.player_append.text_001","fallback":"%1$s号位 ","with":[{"translate":"$(line_seat)","fallback":"$(line_seat)"}],color:"gray"},$(line_name),{"translate":"fimel_card.game.18.guandan.ui.player_append.text_002","fallback":" · 队%1$s%2$s%3$s\n","with":[{"translate":"$(line_team)","fallback":"$(line_team)"},$(line_count),{"translate":"$(line_status)","fallback":"$(line_status)"}],color:"gray"}]}
