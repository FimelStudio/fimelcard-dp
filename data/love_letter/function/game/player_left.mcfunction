function love_letter:system/context
# 原中文：["[情书] 有参与者离开牌桌，本场中止。"]
tellraw @a[tag=ll.audience] {"translate":"fimel_card.game.17.love_letter.game.player_left.text_001","fallback":"[情书] 有参与者离开牌桌，本场中止。",color:"yellow"}
function love_letter:game/cleanup
