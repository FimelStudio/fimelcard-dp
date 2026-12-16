function love_letter:system/context
# 原中文：["[情书] 行动超时，自动完成当前回合。"]
execute if score @s ll_timeout matches 0 run tellraw @a[tag=ll.audience] {"translate":"fimel_card.game.17.love_letter.game.timeout.text_001","fallback":"[情书] 行动超时，自动完成当前回合。",color:"yellow"}
scoreboard players set @s ll_timeout 1
function love_letter:engine/auto
