execute unless entity @s[tag=un.controller] run return fail
function uno:system/context
# 原中文：["[UNO] 结束投票通过，本场提前结束。"]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.end_vote.text_001","fallback":"[UNO] 结束投票通过，本场提前结束。",color:'yellow'}]
function uno:game/cleanup
