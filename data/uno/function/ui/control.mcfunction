# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #ui_code un_ctx $(code)
scoreboard players operation #ui_code un_ctx += #ui_base un_ctx
execute store result storage uno:ui code int 1 run scoreboard players get #ui_code un_ctx
# 原中文：["$(label)"]
$data modify storage uno:ui label set value {"translate":"fimel_card.game.11.uno.ui.control.label_001","fallback":"%1$s","with":[$(label)]}
$data modify storage uno:ui control_color set value "$(color)"
function cardtable:i18n/call {"fn":"uno:ui/control_append","source":"storage","target":"uno:ui","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
