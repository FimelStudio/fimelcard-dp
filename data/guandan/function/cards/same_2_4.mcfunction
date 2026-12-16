scoreboard players set #kind gd_ctx 2
scoreboard players set #size gd_ctx 2
scoreboard players set #point gd_ctx 4
scoreboard players set #high gd_ctx 4
scoreboard players set #power gd_ctx 0
scoreboard players set #suit gd_ctx -1
execute if score #level gd_ctx matches 4 run scoreboard players set #high gd_ctx 15
# 原中文：["对子 4"]
data modify storage guandan:cards candidate set value {"label":{"translate":"fimel_card.game.18.guandan.cards.same_2_4.label_001","fallback":"对子 4"}}
function guandan:cards/append
