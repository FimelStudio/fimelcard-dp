scoreboard players set #kind gd_ctx 4
scoreboard players set #size gd_ctx 5
scoreboard players set #point gd_ctx 12
scoreboard players set #high gd_ctx 12
scoreboard players set #power gd_ctx 0
scoreboard players set #suit gd_ctx -1
execute if score #level gd_ctx matches 12 run scoreboard players set #high gd_ctx 15
# 原中文：["三带二 Q"]
data modify storage guandan:cards candidate set value {"label":{"translate":"fimel_card.game.18.guandan.cards.full_append_12.label_001","fallback":"三带二 %1$s","with":[{"keybind":"key.drop"}]}}
function guandan:cards/append
