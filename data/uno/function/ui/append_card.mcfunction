# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(name) ×$(count) · $(pick_hint)","$(glyph)"]
$data modify storage uno:ui grid.extra append value {text:"",click_event:{action:"run_command",command:"trigger un_action set $(pick)"},hover_event:{action:"show_text",value:{"translate":"fimel_card.game.11.uno.ui.append_card.text_001","fallback":"%1$s ×%2$s · %3$s","with":[{"translate":"$(name)","fallback":"$(name)"},{"translate":"$(count)","fallback":"$(count)"},{"translate":"$(pick_hint)","fallback":"$(pick_hint)"}]}},extra:[{"translate":"fimel_card.game.11.uno.ui.append_card.text_002","fallback":"%1$s","with":[{"translate":"$(glyph)","fallback":"$(glyph)"}],font:"$(card_font)",color:"white"}]}
