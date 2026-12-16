# 原中文：["[飞行棋] 本方四架飞机全部抵达，获得第 $(rank) 名！"]
$tellraw @a[tag=ac.audience] {"translate":"fimel_card.game.15.aeroplane_chess.game.announce_rank.text_001","fallback":"[飞行棋] 本方四架飞机全部抵达，获得第 %1$s 名！","with":[{"translate":"$(rank)","fallback":"$(rank)"}],color:"gold"}
