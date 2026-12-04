# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(glyph)"," $(name) ","\n$(ability)\n\n\n"]
$data modify storage magical_athlete:ui detail.extra append value {text:"",extra:[{"translate":"$(glyph)","fallback":"$(glyph)",font:"magical_athlete:icons",click_event:{action:"run_command",command:"trigger ma_action set $(command)"}},{"translate":"fimel_card.game.23.magical_athlete.ui.character_append.text_001","fallback":" %1$s ","with":[{"translate":"$(name)","fallback":"$(name)"}],color:"aqua",bold:true,click_event:{action:"run_command",command:"trigger ma_action set $(command)"}},{"translate":"fimel_card.game.23.magical_athlete.ui.character_append.text_002","fallback":"\n%1$s\n\n\n","with":[{"translate":"$(ability)","fallback":"$(ability)"}],color:"gray"}]}
