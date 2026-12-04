execute unless entity @s[tag=ch.controller] run return fail
function chess:system/context
# 原中文：["[国际象棋] 结束投票通过，本场提前结束。"]
tellraw @a[tag=ch.audience] {"translate":"fimel_card.game.12.chess.game.end_vote.text_001","fallback":"[国际象棋] 结束投票通过，本场提前结束。", "color": "yellow"}
function chess:game/cleanup
