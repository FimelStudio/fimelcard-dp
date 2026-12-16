# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["打出 $(number)"]
$data modify storage ito:ui label set value {"translate":"fimel_card.game.19.ito.ui.play_label.label_001","fallback":"打出 %1$s","with":[{"translate":"$(number)","fallback":"$(number)"}]}
