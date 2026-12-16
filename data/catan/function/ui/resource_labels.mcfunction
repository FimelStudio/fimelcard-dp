# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["木材"]
execute if score @s ca_pay matches 0 run data modify storage catan:ui pay_label set value "fimel_card.game.21.catan.ui.resource_labels.value_001"
# 原中文：["砖块"]
execute if score @s ca_pay matches 1 run data modify storage catan:ui pay_label set value "fimel_card.game.21.catan.ui.resource_labels.value_002"
# 原中文：["羊毛"]
execute if score @s ca_pay matches 2 run data modify storage catan:ui pay_label set value "fimel_card.game.21.catan.ui.resource_labels.value_003"
# 原中文：["粮食"]
execute if score @s ca_pay matches 3 run data modify storage catan:ui pay_label set value "fimel_card.game.21.catan.ui.resource_labels.value_004"
# 原中文：["矿石"]
execute if score @s ca_pay matches 4 run data modify storage catan:ui pay_label set value "fimel_card.game.21.catan.ui.resource_labels.value_005"
# 原中文：["木材"]
execute if score @s ca_receive matches 0 run data modify storage catan:ui receive_label set value "fimel_card.game.21.catan.ui.resource_labels.value_001"
# 原中文：["砖块"]
execute if score @s ca_receive matches 1 run data modify storage catan:ui receive_label set value "fimel_card.game.21.catan.ui.resource_labels.value_002"
# 原中文：["羊毛"]
execute if score @s ca_receive matches 2 run data modify storage catan:ui receive_label set value "fimel_card.game.21.catan.ui.resource_labels.value_003"
# 原中文：["粮食"]
execute if score @s ca_receive matches 3 run data modify storage catan:ui receive_label set value "fimel_card.game.21.catan.ui.resource_labels.value_004"
# 原中文：["矿石"]
execute if score @s ca_receive matches 4 run data modify storage catan:ui receive_label set value "fimel_card.game.21.catan.ui.resource_labels.value_005"
# 原中文：["木材"]
execute if score @s ca_a matches 0 run data modify storage catan:ui a_label set value "fimel_card.game.21.catan.ui.resource_labels.value_001"
# 原中文：["砖块"]
execute if score @s ca_a matches 1 run data modify storage catan:ui a_label set value "fimel_card.game.21.catan.ui.resource_labels.value_002"
# 原中文：["羊毛"]
execute if score @s ca_a matches 2 run data modify storage catan:ui a_label set value "fimel_card.game.21.catan.ui.resource_labels.value_003"
# 原中文：["粮食"]
execute if score @s ca_a matches 3 run data modify storage catan:ui a_label set value "fimel_card.game.21.catan.ui.resource_labels.value_004"
# 原中文：["矿石"]
execute if score @s ca_a matches 4 run data modify storage catan:ui a_label set value "fimel_card.game.21.catan.ui.resource_labels.value_005"
# 原中文：["木材"]
execute if score @s ca_b matches 0 run data modify storage catan:ui b_label set value "fimel_card.game.21.catan.ui.resource_labels.value_001"
# 原中文：["砖块"]
execute if score @s ca_b matches 1 run data modify storage catan:ui b_label set value "fimel_card.game.21.catan.ui.resource_labels.value_002"
# 原中文：["羊毛"]
execute if score @s ca_b matches 2 run data modify storage catan:ui b_label set value "fimel_card.game.21.catan.ui.resource_labels.value_003"
# 原中文：["粮食"]
execute if score @s ca_b matches 3 run data modify storage catan:ui b_label set value "fimel_card.game.21.catan.ui.resource_labels.value_004"
# 原中文：["矿石"]
execute if score @s ca_b matches 4 run data modify storage catan:ui b_label set value "fimel_card.game.21.catan.ui.resource_labels.value_005"
