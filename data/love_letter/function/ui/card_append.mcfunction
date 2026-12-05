# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(role_name)\n$(effect)","$(glyph)"]
$data modify storage love_letter:ui card_cells append value {glyphs:$(glyphs),component:{text:"",click_event:{action:"run_command",command:"trigger ll_action set $(card_code)"},hover_event:{action:"show_text",value:{"translate":"fimel_card.game.17.love_letter.ui.card_append.text_001","fallback":"%1$s\n%2$s","with":[{"translate":"$(role_name)","fallback":"$(role_name)"},{"translate":"$(effect)","fallback":"$(effect)"}]}},extra:[{"translate":"$(glyph)","fallback":"$(glyph)",font:"$(card_font)",color:"white"},{text:"   ",font:"minecraft:default"}]}}
# 原中文：["$(role_name)：$(effect)\n"]
$data modify storage love_letter:ui info.extra append value {"translate":"fimel_card.game.17.love_letter.ui.card_append.text_002","fallback":"%1$s：%2$s\n","with":[{"translate":"$(role_name)","fallback":"$(role_name)"},{"translate":"$(effect)","fallback":"$(effect)"}],color:"gray"}
