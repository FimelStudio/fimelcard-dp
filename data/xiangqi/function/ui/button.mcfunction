# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$scoreboard players set #ui_code xq_ctx $(code)
scoreboard players operation #ui_code xq_ctx += #ui_base xq_ctx
execute store result storage xiangqi:ui code int 1 run scoreboard players get #ui_code xq_ctx
# 原中文：["$(label)"]
$data modify storage xiangqi:ui label set value {"translate":"fimel_card.game.13.xiangqi.ui.button.label_001","fallback":"%1$s","with":[$(label)]}
$data modify storage xiangqi:ui color set value "$(color)"
function cardtable:i18n/call {"fn":"xiangqi:ui/button_append","source":"storage","target":"xiangqi:ui","path":"","prefix":"","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
