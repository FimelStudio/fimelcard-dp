# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["没有瞄准可识别的地块、交点或道路中段，请重新瞄准。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.input.miss_note.text_001","fallback":"没有瞄准可识别的地块、交点或道路中段，请重新瞄准。","color":"red"}}
