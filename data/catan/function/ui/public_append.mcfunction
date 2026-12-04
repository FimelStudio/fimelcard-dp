# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(side)号（$(color_label)）· "," · $(public_vp)分 · $(resource_count)资源 · $(dev_count)开发牌\n"]
$data modify storage catan:ui public.extra append value {text:"",extra:[{"translate":"fimel_card.game.21.catan.ui.public_append.text_001","fallback":"%1$s号（%2$s）· ","with":[{"translate":"$(side)","fallback":"$(side)"},{"translate":"$(color_label)","fallback":"$(color_label)"}],color:"$(color)"},$(name),{"translate":"fimel_card.game.21.catan.ui.public_append.text_002","fallback":" · %1$s分 · %2$s资源 · %3$s开发牌\n","with":[{"translate":"$(public_vp)","fallback":"$(public_vp)"},{"translate":"$(resource_count)","fallback":"$(resource_count)"},{"translate":"$(dev_count)","fallback":"$(dev_count)"}],color:"gray"}]}
