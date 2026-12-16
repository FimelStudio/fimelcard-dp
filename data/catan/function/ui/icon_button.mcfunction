# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #ui_code ca_ctx $(code)
scoreboard players operation #ui_code ca_ctx += #ui_base ca_ctx
execute store result storage catan:ui code int 1 run scoreboard players get #ui_code ca_ctx
# 原中文：["$(label)"]
$data modify storage catan:ui label set value {"translate":"fimel_card.game.21.catan.ui.icon_button.label_001","fallback":"%1$s","with":[$(label)]}
$data modify storage catan:ui color set value "$(color)"
$data modify storage catan:ui icon set value "$(icon)"
function cardtable:i18n/call {"fn":"catan:ui/icon_append","source":"storage","target":"catan:ui","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
