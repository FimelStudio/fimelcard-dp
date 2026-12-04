# 原中文：["[情书] 设置窗口已过期或输入无效，请重新打开设置。"]
tellraw @s {"translate":"fimel_card.game.17.love_letter.settings.invalid.text_001","fallback":"[情书] 设置窗口已过期或输入无效，请重新打开设置。",color:"yellow"}
tag @e[tag=ll.setting_table] remove ll.setting_table
