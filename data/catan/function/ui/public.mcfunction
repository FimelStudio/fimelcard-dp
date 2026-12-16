# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["红"]
execute if data entity @s data.catan.p1.name run function catan:ui/public_player {side:1,label:{"translate":"fimel_card.game.21.catan.ui.public.label_001","fallback":"红"},color:"red"}
# 原中文：["蓝"]
execute if data entity @s data.catan.p2.name run function catan:ui/public_player {side:2,label:{"translate":"fimel_card.game.21.catan.ui.public.label_002","fallback":"蓝"},color:"blue"}
# 原中文：["白"]
execute if data entity @s data.catan.p3.name run function catan:ui/public_player {side:3,label:{"translate":"fimel_card.game.21.catan.ui.public.label_003","fallback":"白"},color:"white"}
# 原中文：["橙"]
execute if data entity @s data.catan.p4.name run function catan:ui/public_player {side:4,label:{"translate":"fimel_card.game.21.catan.ui.public.label_004","fallback":"橙"},color:"gold"}
