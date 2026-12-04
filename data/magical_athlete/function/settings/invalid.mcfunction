function magical_athlete:settings/clear_session
# 原中文：["[胡闹运动会] 设置窗口已过期，请重新打开。"]
tellraw @s {"translate":"fimel_card.game.23.magical_athlete.settings.invalid.text_001","fallback":"[胡闹运动会] 设置窗口已过期，请重新打开。",color:"yellow"}
tag @e[tag=ma.setting_table] remove ma.setting_table
