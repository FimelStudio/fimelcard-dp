scoreboard players set #kind gd_ctx 3
scoreboard players set #size gd_ctx 3
scoreboard players set #point gd_ctx 10
scoreboard players set #high gd_ctx 10
scoreboard players set #power gd_ctx 0
scoreboard players set #suit gd_ctx -1
execute if score #level gd_ctx matches 10 run scoreboard players set #high gd_ctx 15
# 原中文：["三同张 10"]
data modify storage guandan:cards candidate set value {"label":{"translate":"fimel_card.game.18.guandan.cards.same_3_10.label_001","fallback":"三同张 10"}}
function guandan:cards/append
