# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.title set value {text:"斗地主 · 地主技能",color:"gold"}
function sanguosha:ddz/role_own
function sanguosha:ui/button {"label":{"text":"发动飞扬","color":"light_purple"},"code":1501}
function sanguosha:ui/button {"label":{"text":"不发动","color":"white"},"code":13}
