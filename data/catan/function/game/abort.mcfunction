execute unless score @s ct_state matches 1 run return fail
function catan:system/context
# 原中文：["[卡坦岛] 游戏已中止，返回大厅。"]
tellraw @a[tag=ca.audience] {"translate":"fimel_card.game.21.catan.game.abort.text_001","fallback":"[卡坦岛] 游戏已中止，返回大厅。", "color": "yellow"}
function catan:game/cleanup
