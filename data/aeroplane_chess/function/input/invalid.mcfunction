# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[飞行棋] 窗口已过期，请按 Q 重新打开。"]
tellraw @s {"translate":"fimel_card.game.15.aeroplane_chess.input.invalid.text_001","fallback":"[飞行棋] 窗口已过期，请按 %1$s 重新打开。","with":[{"keybind":"key.drop"}],color:"yellow"}
