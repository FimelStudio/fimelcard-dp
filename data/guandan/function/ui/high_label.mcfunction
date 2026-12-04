# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage guandan:ui option_high int 1 run scoreboard players get #ui_high gd_ctx
# 原中文：["A（低）"]
execute if score #ui_high gd_ctx matches 1 run data modify storage guandan:ui option_high set value "fimel_card.game.18.guandan.ui.high_label.value_001"
execute if score #ui_high gd_ctx matches 11 run data modify storage guandan:ui option_high set value "J"
execute if score #ui_high gd_ctx matches 12 run data modify storage guandan:ui option_high set value "Q"
execute if score #ui_high gd_ctx matches 13 run data modify storage guandan:ui option_high set value "K"
execute if score #ui_high gd_ctx matches 14 run data modify storage guandan:ui option_high set value "A"
# 原中文：["级牌"]
execute if score #ui_high gd_ctx matches 15 run data modify storage guandan:ui option_high set value "fimel_card.game.18.guandan.ui.high_label.value_002"
# 原中文：["小王"]
execute if score #ui_high gd_ctx matches 16 run data modify storage guandan:ui option_high set value "fimel_card.game.18.guandan.ui.high_label.value_003"
# 原中文：["大王"]
execute if score #ui_high gd_ctx matches 17 run data modify storage guandan:ui option_high set value "fimel_card.game.18.guandan.ui.high_label.value_004"
