# 原中文：["[五子棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。"]
tellraw @s {"translate":"fimel_card.game.14.gomoku.settings.invalid.text_001","fallback":"[五子棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。",color:"yellow"}
tag @e[tag=gm.setting_table] remove gm.setting_table
