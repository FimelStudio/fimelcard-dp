execute unless score @s ct_state matches 1 run return fail
function splendor:system/context
# 原中文：["[璀璨宝石] 游戏已中止，返回大厅。"]
tellraw @a[tag=sp.audience] {"translate":"fimel_card.game.22.splendor.game.abort.text_001","fallback":"[璀璨宝石] 游戏已中止，返回大厅。",color:"yellow"}
function splendor:game/cleanup
