function splendor:settings/clear_session
# 原中文：["[璀璨宝石] 设置窗口已过期，请重新打开。"]
tellraw @s {"translate":"fimel_card.game.22.splendor.settings.invalid.text_001","fallback":"[璀璨宝石] 设置窗口已过期，请重新打开。",color:"yellow"}
tag @e[tag=sp.setting_table] remove sp.setting_table
