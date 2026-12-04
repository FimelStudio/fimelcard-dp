# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
dialog clear @s
# 原中文：["[卡坦岛] 瞄准另一块六边形地块，再用第1格按 Q；金色预选后确认移动强盗。"]
execute if score @s ca_mode matches 1 run tellraw @s {"translate":"fimel_card.game.21.catan.ui.aim_note.text_001","fallback":"[卡坦岛] 瞄准另一块六边形地块，再用第1格按 %1$s；金色预选后确认移动强盗。","with":[{"keybind":"key.drop"}],"color":"aqua"}
# 原中文：["[卡坦岛] 瞄准地块交会的交点，再用第1格按 Q；金色预选后确认村庄。"]
execute if score @s ca_mode matches 2 run tellraw @s {"translate":"fimel_card.game.21.catan.ui.aim_note.text_002","fallback":"[卡坦岛] 瞄准地块交会的交点，再用第1格按 %1$s；金色预选后确认村庄。","with":[{"keybind":"key.drop"}],"color":"aqua"}
# 原中文：["[卡坦岛] 瞄准两个交点之间的边中段，再用第1格按 Q；金色预选后确认道路。"]
execute if score @s ca_mode matches 3 run tellraw @s {"translate":"fimel_card.game.21.catan.ui.aim_note.text_003","fallback":"[卡坦岛] 瞄准两个交点之间的边中段，再用第1格按 %1$s；金色预选后确认道路。","with":[{"keybind":"key.drop"}],"color":"aqua"}
# 原中文：["[卡坦岛] 瞄准己方村庄所在交点，再用第1格按 Q；金色预选后确认升级城市。"]
execute if score @s ca_mode matches 4 run tellraw @s {"translate":"fimel_card.game.21.catan.ui.aim_note.text_004","fallback":"[卡坦岛] 瞄准己方村庄所在交点，再用第1格按 %1$s；金色预选后确认升级城市。","with":[{"keybind":"key.drop"}],"color":"aqua"}
