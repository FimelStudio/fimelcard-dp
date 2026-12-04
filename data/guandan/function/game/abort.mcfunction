execute unless entity @s[tag=gd.controller] run return 0
function guandan:system/context
# 原中文：["[掼蛋] 本场已中止。"]
tellraw @a[tag=gd.audience] {"translate":"fimel_card.game.18.guandan.game.abort.text_001","fallback":"[掼蛋] 本场已中止。",color:"yellow"}
function guandan:game/cleanup
