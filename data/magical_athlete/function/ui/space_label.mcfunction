# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["前往第$(target)格"]
$data modify storage magical_athlete:ui option.label set value {"translate":"fimel_card.game.23.magical_athlete.ui.space_label.label_001","fallback":"前往第%1$s格","with":[{"translate":"$(target)","fallback":"$(target)"}]}
