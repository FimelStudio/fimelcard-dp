# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：[" · $(count)张"]
$data modify storage guandan:ui line_count set value {"translate":"fimel_card.game.18.guandan.ui.player_count_text.line_count_001","fallback":" · %1$s张","with":[{"translate":"$(count)","fallback":"$(count)"}]}
