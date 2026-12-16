execute unless entity @s[tag=ac.controller] run return fail
function aeroplane_chess:system/context
# 原中文：["[飞行棋] 结束投票通过。"]
tellraw @a[tag=ac.audience] {"translate":"fimel_card.game.15.aeroplane_chess.game.end_vote.text_001","fallback":"[飞行棋] 结束投票通过。", "color": "yellow"}
function aeroplane_chess:game/cleanup
