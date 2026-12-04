function guandan:system/context
# 原中文：["[掼蛋] 有参与者离开牌桌，本场中止。"]
tellraw @a[tag=gd.audience] {"translate":"fimel_card.game.18.guandan.game.player_left.text_001","fallback":"[掼蛋] 有参与者离开牌桌，本场中止。",color:"yellow"}
function guandan:game/cleanup
