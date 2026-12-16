execute unless entity @s[tag=xq.controller] run return fail
function xiangqi:system/context
# 原中文：["[中国象棋] 本场已中止，牌桌返回大厅。"]
tellraw @a[tag=xq.audience] {"translate":"fimel_card.game.13.xiangqi.game.abort.text_001","fallback":"[中国象棋] 本场已中止，牌桌返回大厅。", "color": "yellow"}
function xiangqi:game/cleanup
