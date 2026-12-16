execute unless entity @s[tag=ll.controller] run return 0
function love_letter:system/context
# 原中文：["[情书] 本场已中止。"]
tellraw @a[tag=ll.audience] {"translate":"fimel_card.game.17.love_letter.game.abort.text_001","fallback":"[情书] 本场已中止。",color:"yellow"}
function love_letter:game/cleanup
