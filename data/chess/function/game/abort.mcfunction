execute unless entity @s[tag=ch.controller] run return fail
function chess:system/context
# 原中文：["[国际象棋] 本场已中止，牌桌返回大厅。"]
tellraw @a[tag=ch.audience] {"translate":"fimel_card.game.12.chess.game.abort.text_001","fallback":"[国际象棋] 本场已中止，牌桌返回大厅。", "color": "yellow"}
function chess:game/cleanup
