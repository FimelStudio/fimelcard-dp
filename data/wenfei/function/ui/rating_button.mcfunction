# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["$(points) 分"]
$data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.rating_button.label_001","fallback":"%1$s 分","with":[{"translate":"$(points)","fallback":"$(points)"}]}
scoreboard players operation #value wq_ctx = #base wq_ctx
$execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx $(choice)
function cardtable:i18n/call {"fn":"wenfei:ui/button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
