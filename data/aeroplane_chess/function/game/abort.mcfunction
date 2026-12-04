execute unless entity @s[tag=ac.controller] run return fail
function aeroplane_chess:system/context
# 原中文：["[飞行棋] 本场已中止。"]
tellraw @a[tag=ac.audience] {"translate":"fimel_card.game.15.aeroplane_chess.game.abort.text_001","fallback":"[飞行棋] 本场已中止。", "color": "yellow"}
function aeroplane_chess:game/cleanup
