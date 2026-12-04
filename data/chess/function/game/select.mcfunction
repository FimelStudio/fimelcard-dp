scoreboard players set #chosen ch_ctx 0
execute as @e[type=minecraft:marker,tag=ch.board] if score @s ch_sq = #target ch_ctx run scoreboard players operation #chosen ch_ctx = @s ch_piece
scoreboard players operation #chosen ch_ctx *= @s ch_turn
execute unless score #chosen ch_ctx matches 1..6 run return 0
scoreboard players operation @s ch_sel = #target ch_ctx
function chess:visual/select
# 原中文：["已选择：兵"]
execute if score #chosen ch_ctx matches 1 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_001","fallback":"已选择：兵",color:"gold"}
# 原中文：["已选择：马"]
execute if score #chosen ch_ctx matches 2 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_002","fallback":"已选择：马",color:"gold"}
# 原中文：["已选择：象"]
execute if score #chosen ch_ctx matches 3 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_003","fallback":"已选择：象",color:"gold"}
# 原中文：["已选择：车"]
execute if score #chosen ch_ctx matches 4 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_004","fallback":"已选择：车",color:"gold"}
# 原中文：["已选择：后"]
execute if score #chosen ch_ctx matches 5 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_005","fallback":"已选择：后",color:"gold"}
# 原中文：["已选择：王"]
execute if score #chosen ch_ctx matches 6 run title @a[tag=ch.actor] actionbar {"translate":"fimel_card.game.12.chess.game.select.text_006","fallback":"已选择：王",color:"gold"}
