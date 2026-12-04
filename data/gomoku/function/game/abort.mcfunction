execute unless entity @s[tag=gm.controller] run return fail
function gomoku:system/context
# 原中文：["[五子棋] 本场已中止，牌桌返回大厅。"]
tellraw @a[tag=gm.audience] {"translate":"fimel_card.game.14.gomoku.game.abort.text_001","fallback":"[五子棋] 本场已中止，牌桌返回大厅。", "color": "yellow"}
function gomoku:game/cleanup
