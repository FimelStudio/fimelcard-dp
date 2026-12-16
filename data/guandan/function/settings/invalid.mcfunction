# 原中文：["[掼蛋] 设置窗口已过期或输入无效，请重新打开设置。"]
tellraw @s {"translate":"fimel_card.game.18.guandan.settings.invalid.text_001","fallback":"[掼蛋] 设置窗口已过期或输入无效，请重新打开设置。",color:"yellow"}
tag @e[tag=gd.setting_table] remove gd.setting_table
