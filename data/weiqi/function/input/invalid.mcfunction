# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[围棋] 窗口已过期或此时不能操作，请按Q重新打开对局菜单。"]
tellraw @s {"translate":"fimel_card.game.20.weiqi.input.invalid.text_001","fallback":"[围棋] 窗口已过期或此时不能操作，请按%1$s重新打开对局菜单。","with":[{"keybind":"key.drop"}],color:"yellow"}
tag @a[tag=go.actor] remove go.actor
