execute unless entity @s[tag=un.controller] run return fail
function uno:system/context
# 原中文：["[UNO] 本场游戏已中止，牌桌返回大厅。"]
tellraw @a[tag=un.audience] [{"translate":"fimel_card.game.11.uno.game.abort.text_001","fallback":"[UNO] 本场游戏已中止，牌桌返回大厅。",color:'yellow'}]
function uno:log {text:"中止对局并清理专属状态"}
function uno:game/cleanup
