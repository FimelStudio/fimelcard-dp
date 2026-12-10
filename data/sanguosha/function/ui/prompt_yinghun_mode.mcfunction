# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/button {"label":{"text":"摸X张，弃一张","color":"yellow"},"code":800}
function sanguosha:ui/button {"label":{"text":"摸一张，弃X张","color":"yellow"},"code":801}
