execute unless entity @s[tag=gm.controller] run return fail
function gomoku:system/context
# 原中文：["[五子棋] 结束投票通过，本场提前结束。"]
tellraw @a[tag=gm.audience] {"translate":"fimel_card.game.14.gomoku.game.end_vote.text_001","fallback":"[五子棋] 结束投票通过，本场提前结束。", "color": "yellow"}
function gomoku:game/cleanup
