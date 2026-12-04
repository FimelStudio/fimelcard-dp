# 原中文：["[UNO] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。"]
tellraw @s {"translate":"fimel_card.game.11.uno.settings.invalid.text_001","fallback":"[UNO] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。",color:"yellow"}
tag @e[tag=un.setting_table] remove un.setting_table
