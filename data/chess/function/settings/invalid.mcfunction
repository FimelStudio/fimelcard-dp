# 原中文：["[国际象棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。"]
tellraw @s {"translate":"fimel_card.game.12.chess.settings.invalid.text_001","fallback":"[国际象棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。",color:"yellow"}
tag @e[tag=ch.setting_table] remove ch.setting_table
