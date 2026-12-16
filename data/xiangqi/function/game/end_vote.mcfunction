execute unless entity @s[tag=xq.controller] run return fail
function xiangqi:system/context
# 原中文：["[中国象棋] 结束投票通过，本场提前结束。"]
tellraw @a[tag=xq.audience] {"translate":"fimel_card.game.13.xiangqi.game.end_vote.text_001","fallback":"[中国象棋] 结束投票通过，本场提前结束。", "color": "yellow"}
function xiangqi:game/cleanup
