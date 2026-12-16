# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["红"]
execute if score @s ca_side matches 1 run data modify storage catan:ui color_label set value "fimel_card.game.21.catan.ui.color_label.value_001"
# 原中文：["蓝"]
execute if score @s ca_side matches 2 run data modify storage catan:ui color_label set value "fimel_card.game.21.catan.ui.color_label.value_002"
# 原中文：["白"]
execute if score @s ca_side matches 3 run data modify storage catan:ui color_label set value "fimel_card.game.21.catan.ui.color_label.value_003"
# 原中文：["橙"]
execute if score @s ca_side matches 4 run data modify storage catan:ui color_label set value "fimel_card.game.21.catan.ui.color_label.value_004"
