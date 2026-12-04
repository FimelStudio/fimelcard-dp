# 原中文：["[围棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。"]
tellraw @s {"translate":"fimel_card.game.20.weiqi.settings.invalid.text_001","fallback":"[围棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。",color:"yellow"}
tag @e[tag=go.setting_table] remove go.setting_table
