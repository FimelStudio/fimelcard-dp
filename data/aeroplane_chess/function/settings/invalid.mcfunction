# 原中文：["[飞行棋] 设置窗口已过期，请重新打开。"]
tellraw @s {"translate":"fimel_card.game.15.aeroplane_chess.settings.invalid.text_001","fallback":"[飞行棋] 设置窗口已过期，请重新打开。",color:"yellow"}
tag @e[tag=ac.setting_table] remove ac.setting_table
