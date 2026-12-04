scoreboard players set @s ch_sel -1
function chess:visual/select
function chess:sound/illegal
# 原中文：["[国际象棋] 这一步不合法，请重新选择棋子。"]
tellraw @a[tag=ch.actor] {"translate":"fimel_card.game.12.chess.game.illegal.text_001","fallback":"[国际象棋] 这一步不合法，请重新选择棋子。", "color": "red"}
