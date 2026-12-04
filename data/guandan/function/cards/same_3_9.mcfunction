scoreboard players set #kind gd_ctx 3
scoreboard players set #size gd_ctx 3
scoreboard players set #point gd_ctx 9
scoreboard players set #high gd_ctx 9
scoreboard players set #power gd_ctx 0
scoreboard players set #suit gd_ctx -1
execute if score #level gd_ctx matches 9 run scoreboard players set #high gd_ctx 15
# 原中文：["三同张 9"]
data modify storage guandan:cards candidate set value {"label":{"translate":"fimel_card.game.18.guandan.cards.same_3_9.label_001","fallback":"三同张 9"}}
function guandan:cards/append
