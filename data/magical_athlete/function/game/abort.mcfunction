execute unless score @s ct_state matches 1 run return fail
function magical_athlete:system/context
# 原中文：["[胡闹运动会] 游戏已中止，返回大厅。"]
tellraw @a[tag=ma.audience] {"translate":"fimel_card.game.23.magical_athlete.game.abort.text_001","fallback":"[胡闹运动会] 游戏已中止，返回大厅。",color:"yellow"}
function magical_athlete:game/cleanup
