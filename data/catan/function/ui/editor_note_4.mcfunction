# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：[" 垄断资源：$(a_label)"]
$data modify storage catan:ui note set value {"text":"","extra":[{"text":"","font":"card:catan","color":"white"},{"translate":"fimel_card.game.21.catan.ui.editor_note_4.text_001","fallback":" 垄断资源：%1$s","with":[{"translate":"$(a_label)","fallback":"$(a_label)"}],"color":"aqua"}]}
