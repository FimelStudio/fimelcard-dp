execute unless entity @s[tag=un.controller] run return fail
function uno:system/context
# 原中文：["[UNO] 有玩家离线或离桌，本场中止。"]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.player_left.text_001","fallback":"[UNO] 有玩家离线或离桌，本场中止。",color:'yellow'}]
function uno:game/abort
