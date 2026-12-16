# 原中文：["[围棋] 第 $(n) 手 · $(side) $(coord)"]
$tellraw @a[tag=go.audience] [{"translate":"fimel_card.game.20.weiqi.game.announce_text.text_001","fallback":"[围棋] 第 %1$s 手 · %2$s %3$s","with":[{"translate":"$(n)","fallback":"$(n)"},{"translate":"$(side)","fallback":"$(side)"},{"translate":"$(coord)","fallback":"$(coord)"}],color:"yellow"}]
