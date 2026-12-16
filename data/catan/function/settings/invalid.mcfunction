function catan:settings/clear_session
# 原中文：["[卡坦岛] 设置窗口已过期，请重新打开。"]
tellraw @s {"translate":"fimel_card.game.21.catan.settings.invalid.text_001","fallback":"[卡坦岛] 设置窗口已过期，请重新打开。",color:"yellow"}
tag @e[tag=ca.setting_table] remove ca.setting_table
