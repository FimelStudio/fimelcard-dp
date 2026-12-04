# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["本级 $(level) · 红桃$(level)为逢人配"]
$data modify storage guandan:ui info set value {"translate":"fimel_card.game.18.guandan.ui.level_info.text_001","fallback":"本级 %1$s · 红桃%2$s为逢人配","with":[{"translate":"$(level)","fallback":"$(level)"},{"translate":"$(level)","fallback":"$(level)"}],color:"light_purple"}
