scoreboard players set #kind gd_ctx 8
scoreboard players set #size gd_ctx 10
scoreboard players set #point gd_ctx 13
scoreboard players set #high gd_ctx 13
scoreboard players set #power gd_ctx 11
scoreboard players set #suit gd_ctx -1
execute if score #level gd_ctx matches 13 run scoreboard players set #high gd_ctx 15
# 原中文：["10张炸弹 K"]
data modify storage guandan:cards candidate set value {"label":{"translate":"fimel_card.game.18.guandan.cards.bomb_10_13.label_001","fallback":"10张炸弹 K"}}
function guandan:cards/append
