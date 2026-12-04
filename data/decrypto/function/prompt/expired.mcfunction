# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["[谍报风云] 这个输入窗口已过期，请按Q重新打开紫色染料。"]
tellraw @s {"translate":"fimel_card.game.06.decrypto.prompt.expired.text_001","fallback":"[谍报风云] 这个输入窗口已过期，请按%1$s重新打开紫色染料。","with":[{"keybind":"key.drop"}],color:'red'}
tag @e[tag=dc.form_controller] remove dc.form_controller
data remove storage decrypto:form incoming
