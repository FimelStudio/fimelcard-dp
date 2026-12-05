# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage sanguosha:ui choices[0] run return 0
data modify storage sanguosha:ui gx set from storage sanguosha:ui choices[0]
data remove storage sanguosha:ui choices[0]
function sanguosha:ui/guanxing_buttons with storage sanguosha:ui gx
function sanguosha:ui/guanxing_loop
