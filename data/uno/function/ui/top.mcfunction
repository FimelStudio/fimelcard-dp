# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["红0"]
execute if score #ui_top_type un_ctx matches 0 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_001","fallback":"红0","color":"red"}
# 原中文：["红1"]
execute if score #ui_top_type un_ctx matches 1 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_002","fallback":"红1","color":"red"}
# 原中文：["红2"]
execute if score #ui_top_type un_ctx matches 2 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_003","fallback":"红2","color":"red"}
# 原中文：["红3"]
execute if score #ui_top_type un_ctx matches 3 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_004","fallback":"红3","color":"red"}
# 原中文：["红4"]
execute if score #ui_top_type un_ctx matches 4 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_005","fallback":"红4","color":"red"}
# 原中文：["红5"]
execute if score #ui_top_type un_ctx matches 5 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_006","fallback":"红5","color":"red"}
# 原中文：["红6"]
execute if score #ui_top_type un_ctx matches 6 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_007","fallback":"红6","color":"red"}
# 原中文：["红7"]
execute if score #ui_top_type un_ctx matches 7 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_008","fallback":"红7","color":"red"}
# 原中文：["红8"]
execute if score #ui_top_type un_ctx matches 8 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_009","fallback":"红8","color":"red"}
# 原中文：["红9"]
execute if score #ui_top_type un_ctx matches 9 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_010","fallback":"红9","color":"red"}
# 原中文：["红·跳过"]
execute if score #ui_top_type un_ctx matches 10 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_011","fallback":"红·跳过","color":"red"}
# 原中文：["红·反转"]
execute if score #ui_top_type un_ctx matches 11 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_012","fallback":"红·反转","color":"red"}
# 原中文：["红·+2"]
execute if score #ui_top_type un_ctx matches 12 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_013","fallback":"红·+2","color":"red"}
# 原中文：["黄0"]
execute if score #ui_top_type un_ctx matches 13 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_014","fallback":"黄0","color":"yellow"}
# 原中文：["黄1"]
execute if score #ui_top_type un_ctx matches 14 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_015","fallback":"黄1","color":"yellow"}
# 原中文：["黄2"]
execute if score #ui_top_type un_ctx matches 15 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_016","fallback":"黄2","color":"yellow"}
# 原中文：["黄3"]
execute if score #ui_top_type un_ctx matches 16 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_017","fallback":"黄3","color":"yellow"}
# 原中文：["黄4"]
execute if score #ui_top_type un_ctx matches 17 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_018","fallback":"黄4","color":"yellow"}
# 原中文：["黄5"]
execute if score #ui_top_type un_ctx matches 18 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_019","fallback":"黄5","color":"yellow"}
# 原中文：["黄6"]
execute if score #ui_top_type un_ctx matches 19 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_020","fallback":"黄6","color":"yellow"}
# 原中文：["黄7"]
execute if score #ui_top_type un_ctx matches 20 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_021","fallback":"黄7","color":"yellow"}
# 原中文：["黄8"]
execute if score #ui_top_type un_ctx matches 21 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_022","fallback":"黄8","color":"yellow"}
# 原中文：["黄9"]
execute if score #ui_top_type un_ctx matches 22 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_023","fallback":"黄9","color":"yellow"}
# 原中文：["黄·跳过"]
execute if score #ui_top_type un_ctx matches 23 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_024","fallback":"黄·跳过","color":"yellow"}
# 原中文：["黄·反转"]
execute if score #ui_top_type un_ctx matches 24 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_025","fallback":"黄·反转","color":"yellow"}
# 原中文：["黄·+2"]
execute if score #ui_top_type un_ctx matches 25 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_026","fallback":"黄·+2","color":"yellow"}
# 原中文：["绿0"]
execute if score #ui_top_type un_ctx matches 26 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_027","fallback":"绿0","color":"green"}
# 原中文：["绿1"]
execute if score #ui_top_type un_ctx matches 27 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_028","fallback":"绿1","color":"green"}
# 原中文：["绿2"]
execute if score #ui_top_type un_ctx matches 28 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_029","fallback":"绿2","color":"green"}
# 原中文：["绿3"]
execute if score #ui_top_type un_ctx matches 29 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_030","fallback":"绿3","color":"green"}
# 原中文：["绿4"]
execute if score #ui_top_type un_ctx matches 30 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_031","fallback":"绿4","color":"green"}
# 原中文：["绿5"]
execute if score #ui_top_type un_ctx matches 31 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_032","fallback":"绿5","color":"green"}
# 原中文：["绿6"]
execute if score #ui_top_type un_ctx matches 32 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_033","fallback":"绿6","color":"green"}
# 原中文：["绿7"]
execute if score #ui_top_type un_ctx matches 33 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_034","fallback":"绿7","color":"green"}
# 原中文：["绿8"]
execute if score #ui_top_type un_ctx matches 34 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_035","fallback":"绿8","color":"green"}
# 原中文：["绿9"]
execute if score #ui_top_type un_ctx matches 35 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_036","fallback":"绿9","color":"green"}
# 原中文：["绿·跳过"]
execute if score #ui_top_type un_ctx matches 36 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_037","fallback":"绿·跳过","color":"green"}
# 原中文：["绿·反转"]
execute if score #ui_top_type un_ctx matches 37 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_038","fallback":"绿·反转","color":"green"}
# 原中文：["绿·+2"]
execute if score #ui_top_type un_ctx matches 38 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_039","fallback":"绿·+2","color":"green"}
# 原中文：["蓝0"]
execute if score #ui_top_type un_ctx matches 39 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_040","fallback":"蓝0","color":"blue"}
# 原中文：["蓝1"]
execute if score #ui_top_type un_ctx matches 40 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_041","fallback":"蓝1","color":"blue"}
# 原中文：["蓝2"]
execute if score #ui_top_type un_ctx matches 41 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_042","fallback":"蓝2","color":"blue"}
# 原中文：["蓝3"]
execute if score #ui_top_type un_ctx matches 42 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_043","fallback":"蓝3","color":"blue"}
# 原中文：["蓝4"]
execute if score #ui_top_type un_ctx matches 43 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_044","fallback":"蓝4","color":"blue"}
# 原中文：["蓝5"]
execute if score #ui_top_type un_ctx matches 44 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_045","fallback":"蓝5","color":"blue"}
# 原中文：["蓝6"]
execute if score #ui_top_type un_ctx matches 45 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_046","fallback":"蓝6","color":"blue"}
# 原中文：["蓝7"]
execute if score #ui_top_type un_ctx matches 46 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_047","fallback":"蓝7","color":"blue"}
# 原中文：["蓝8"]
execute if score #ui_top_type un_ctx matches 47 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_048","fallback":"蓝8","color":"blue"}
# 原中文：["蓝9"]
execute if score #ui_top_type un_ctx matches 48 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_049","fallback":"蓝9","color":"blue"}
# 原中文：["蓝·跳过"]
execute if score #ui_top_type un_ctx matches 49 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_050","fallback":"蓝·跳过","color":"blue"}
# 原中文：["蓝·反转"]
execute if score #ui_top_type un_ctx matches 50 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_051","fallback":"蓝·反转","color":"blue"}
# 原中文：["蓝·+2"]
execute if score #ui_top_type un_ctx matches 51 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_052","fallback":"蓝·+2","color":"blue"}
# 原中文：["变色"]
execute if score #ui_top_type un_ctx matches 52 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_053","fallback":"变色","color":"light_purple"}
# 原中文：["变色+4"]
execute if score #ui_top_type un_ctx matches 53 run data modify storage uno:ui top set value {"translate":"fimel_card.game.11.uno.ui.top.text_054","fallback":"变色+4","color":"light_purple"}
