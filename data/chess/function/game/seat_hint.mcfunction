# 原中文：["[国际象棋] 自行选边时，请坐白方侧 3 号位或黑方侧 1 号位；双人局须两侧各一人，也可改用随机黑白。"]
execute if score #cap ch_ctx matches 4 if score #orient ch_ctx matches 0 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.12.chess.game.seat_hint.text_001","fallback":"[国际象棋] 自行选边时，请坐白方侧 3 号位或黑方侧 1 号位；双人局须两侧各一人，也可改用随机黑白。", "color": "red"}
# 原中文：["[国际象棋] 自行选边时，请坐白方侧 4 号位或黑方侧 2 号位；双人局须两侧各一人，也可改用随机黑白。"]
execute if score #cap ch_ctx matches 4 if score #orient ch_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.12.chess.game.seat_hint.text_002","fallback":"[国际象棋] 自行选边时，请坐白方侧 4 号位或黑方侧 2 号位；双人局须两侧各一人，也可改用随机黑白。", "color": "red"}
# 原中文：["[国际象棋] 自行选边时，请坐白方侧 5／6 号位或黑方侧 1／2 号位；双人局须两侧各一人，也可改用随机黑白。"]
execute if score #cap ch_ctx matches 8 if score #orient ch_ctx matches 0 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.12.chess.game.seat_hint.text_003","fallback":"[国际象棋] 自行选边时，请坐白方侧 5／6 号位或黑方侧 1／2 号位；双人局须两侧各一人，也可改用随机黑白。", "color": "red"}
# 原中文：["[国际象棋] 自行选边时，请坐白方侧 7／8 号位或黑方侧 3／4 号位；双人局须两侧各一人，也可改用随机黑白。"]
execute if score #cap ch_ctx matches 8 if score #orient ch_ctx matches 1 run tellraw @a[tag=ct.start_actor,limit=1] {"translate":"fimel_card.game.12.chess.game.seat_hint.text_004","fallback":"[国际象棋] 自行选边时，请坐白方侧 7／8 号位或黑方侧 3／4 号位；双人局须两侧各一人，也可改用随机黑白。", "color": "red"}
