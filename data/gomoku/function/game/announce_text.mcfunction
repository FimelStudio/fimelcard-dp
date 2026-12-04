# 原中文：["[五子棋] ","$(side) 落子 $(coord)"]
$tellraw @a[tag=gm.audience] [{"translate":"fimel_card.game.14.gomoku.game.announce_text.text_001","fallback":"[五子棋] ",color:"gold"},{"translate":"fimel_card.game.14.gomoku.game.announce_text.text_002","fallback":"%1$s 落子 %2$s","with":[{"translate":"$(side)","fallback":"$(side)"},{"translate":"$(coord)","fallback":"$(coord)"}],color:"white"}]
