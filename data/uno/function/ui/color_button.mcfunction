# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage uno:ui code int 1 run scoreboard players get #ui_colorcode un_ctx
# 原中文：["$(name)"]
$data modify storage uno:ui label set value {"translate":"fimel_card.game.11.uno.ui.color_button.label_001","fallback":"%1$s","with":[{"translate":"$(name)","fallback":"$(name)"}]}
$data modify storage uno:ui control_color set value "$(color)"
function cardtable:i18n/call {"fn":"uno:ui/color_append","source":"storage","target":"uno:ui","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
