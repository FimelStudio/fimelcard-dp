execute if score @s ca_htimer matches 1.. run return 0
# 原中文：["物品栏已满，请空出一格；资源和发展卡仍保存在本桌，会自动补回。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.direct.no_space.text_001","fallback":"物品栏已满，请空出一格；资源和发展卡仍保存在本桌，会自动补回。","color":"red"}}
