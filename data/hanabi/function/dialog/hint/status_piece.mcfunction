# 普通提示与完全提示奖励共用同一份已知提示标记。
data modify storage hanabi:dialog status_piece set value {text:"？        ",color:"white"}
# 原中文：["色        "]
execute if score @s hb_known_c matches 1 unless score @s hb_known_n matches 1 run data modify storage hanabi:dialog status_piece set value {"translate":"fimel_card.game.03.hanabi.dialog.hint.status_piece.text_001","fallback":"色        ",color:"aqua"}
# 原中文：["数        "]
execute unless score @s hb_known_c matches 1 if score @s hb_known_n matches 1 run data modify storage hanabi:dialog status_piece set value {"translate":"fimel_card.game.03.hanabi.dialog.hint.status_piece.text_002","fallback":"数        ",color:"gold"}
execute if score @s hb_known_c matches 1 if score @s hb_known_n matches 1 run data modify storage hanabi:dialog status_piece set value {text:"★        ",color:"green"}
