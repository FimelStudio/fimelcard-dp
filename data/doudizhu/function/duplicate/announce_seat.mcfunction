# 原中文：["[斗地主] 你在甲桌。"]
execute if score @s dd_id matches 1.. run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_001","fallback":"[斗地主] 你在甲桌。",color:"yellow"}
# 原中文：["[斗地主] 你在乙桌。"]
execute if score @s dd_id matches ..-1 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_002","fallback":"[斗地主] 你在乙桌。",color:"yellow"}
# 原中文：["你的座位是 红1。"]
execute if score @s dd_seat matches 1 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_003","fallback":"你的座位是 红1。",color:"red"}
# 原中文：["你的座位是 红3。"]
execute if score @s dd_seat matches 2 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_004","fallback":"你的座位是 红3。",color:"red"}
# 原中文：["你的座位是 蓝2。"]
execute if score @s dd_seat matches 3 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_005","fallback":"你的座位是 蓝2。",color:"blue"}
# 原中文：["你的座位是 蓝4。"]
execute if score @s dd_seat matches 4 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_006","fallback":"你的座位是 蓝4。",color:"blue"}
# 原中文：["你的座位是 红2。"]
execute if score @s dd_seat matches 5 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_007","fallback":"你的座位是 红2。",color:"red"}
# 原中文：["你的座位是 红4。"]
execute if score @s dd_seat matches 6 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_008","fallback":"你的座位是 红4。",color:"red"}
# 原中文：["你的座位是 蓝1。"]
execute if score @s dd_seat matches 7 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_009","fallback":"你的座位是 蓝1。",color:"blue"}
# 原中文：["你的座位是 蓝3。"]
execute if score @s dd_seat matches 8 run tellraw @s {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_seat.text_010","fallback":"你的座位是 蓝3。",color:"blue"}
