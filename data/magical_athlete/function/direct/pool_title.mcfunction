tag @s add ma.direct
$scoreboard players set @s ct_id $(table)
# 原中文：["$(name)"]
data merge entity @s {billboard:"vertical",Rotation:[0f,0f],background:0,shadow:1b,transformation:{translation:[0f,0f,0f],scale:[0.18f,0.18f,0.18f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$data modify entity @s text set value {"translate":"$(name)","fallback":"$(name)",color:"aqua"}
# scene-v2
tag @s add ma.pool_title
$scoreboard players set @s ma_did $(id)
