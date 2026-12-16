function ito:system/context
# 原中文：["[命悬一线] 结束投票通过，本场已中止。"]
tellraw @a[tag=it.audience] {"translate":"fimel_card.game.19.ito.game.end_vote.text_001","fallback":"[命悬一线] 结束投票通过，本场已中止。","color":"yellow"}
function ito:game/abort
