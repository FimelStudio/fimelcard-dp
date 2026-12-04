# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[中国象棋] 这个窗口已过期或当前操作不可用，请按Q重新打开面板。"]
tellraw @s {"translate":"fimel_card.game.13.xiangqi.input.invalid.text_001","fallback":"[中国象棋] 这个窗口已过期或当前操作不可用，请按%1$s重新打开面板。","with":[{"keybind":"key.drop"}],color:"yellow"}
tag @a[tag=xq.actor] remove xq.actor
