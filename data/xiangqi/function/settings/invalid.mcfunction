# 原中文：["[中国象棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。"]
tellraw @s {"translate":"fimel_card.game.13.xiangqi.settings.invalid.text_001","fallback":"[中国象棋] 设置窗口已过期或输入无效，请重新打开本桌的游戏设置。",color:"yellow"}
tag @e[tag=xq.setting_table] remove xq.setting_table
