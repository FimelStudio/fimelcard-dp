# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/button {"label":{"text":"黑桃","color":"yellow"},"code":800}
function sanguosha:ui/button {"label":{"text":"红桃","color":"yellow"},"code":801}
function sanguosha:ui/button {"label":{"text":"梅花","color":"yellow"},"code":802}
function sanguosha:ui/button {"label":{"text":"方块","color":"yellow"},"code":803}
