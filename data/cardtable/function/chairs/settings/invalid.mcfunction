# 原中文：["[牌桌] 椅子设置已过期，请重新打开游戏设置。"]
tellraw @s {"translate":"fimel_card.common.cardtable.chairs.settings.invalid.text_001","fallback":"[牌桌] 椅子设置已过期，请重新打开游戏设置。",color:"yellow"}
function cardtable:chairs/settings/clear_session
tag @e[tag=ct.chair_controller] remove ct.chair_controller
