# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(name) · 第$(pos)格 · $(state_label)$(trip_label) · ","\n固有能力：$(ability)\n\n"]
$data modify storage magical_athlete:ui detail.extra append value {text:"",extra:[{"translate":"fimel_card.game.23.magical_athlete.ui.public_racer_show.text_001","fallback":"%1$s · 第%2$s格 · %3$s%4$s · ","with":[{"translate":"$(name)","fallback":"$(name)"},{"translate":"$(pos)","fallback":"$(pos)"},{"translate":"$(state_label)","fallback":"$(state_label)"},{"translate":"$(trip_label)","fallback":"$(trip_label)"}],color:"aqua"},$(owner_name),{"translate":"fimel_card.game.23.magical_athlete.ui.public_racer_show.text_002","fallback":"\n固有能力：%1$s\n\n","with":[{"translate":"$(ability)","fallback":"$(ability)"}],color:"gray"}]}
