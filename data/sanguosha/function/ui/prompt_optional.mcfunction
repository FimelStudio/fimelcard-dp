# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/button {"label":{"text":"发动／同意","color":"light_purple"},"code":14}
function sanguosha:ui/button {"label":{"text":"不发动","color":"gray"},"code":13}
