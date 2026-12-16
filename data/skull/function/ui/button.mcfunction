# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #value sk_ctx = #base sk_ctx
$execute store result storage skull:ui button.value int 1 run scoreboard players add #value sk_ctx $(choice)
# 原中文：["$(label)"]
$data modify storage skull:ui button.label set value {"translate":"fimel_card.game.09.skull.ui.button.label_001","fallback":"%1$s","with":[$(label)]}
function cardtable:i18n/call {"fn":"skull:ui/append_button","source":"storage","target":"skull:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
