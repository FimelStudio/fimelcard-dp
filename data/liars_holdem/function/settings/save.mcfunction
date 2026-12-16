# 旧设置窗口编码已停用，新界面使用公共一次性会话。
scoreboard players reset @s lh_settings
# 原中文：["[牌桌] 设置界面已更新，请重新打开游戏设置。"]
tellraw @s {"translate":"fimel_card.game.02.liars_holdem.settings.save.text_001","fallback":"[牌桌] 设置界面已更新，请重新打开游戏设置。",color:"yellow"}
return 0
