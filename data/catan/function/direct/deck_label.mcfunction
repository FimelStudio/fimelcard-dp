tag @s add ca.deck_direct
scoreboard players operation @s ct_id = #table ca_ctx
# 原中文：["发展卡 $(remaining)"]
data merge entity @s {billboard:"vertical",Rotation:[0f,0f],background:0,shadow:1b,transformation:{translation:[0f,0f,0f],scale:[0.2f,0.2f,0.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$data modify entity @s text set value {"translate":"fimel_card.game.21.catan.direct.deck_label.text_001","fallback":"发展卡 %1$s","with":[{"translate":"$(remaining)","fallback":"$(remaining)"}],color:"gold"}
