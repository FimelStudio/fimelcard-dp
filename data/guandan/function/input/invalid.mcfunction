# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[掼蛋] 这个操作已过期或当前不可用，请按Q重新打开。"]
tellraw @s {"translate":"fimel_card.game.18.guandan.input.invalid.text_001","fallback":"[掼蛋] 这个操作已过期或当前不可用，请按%1$s重新打开。","with":[{"keybind":"key.drop"}],color:"yellow"}
