# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:ui/hand
function sanguosha:response/available
data modify storage sanguosha:ui response_equipment set from storage sanguosha:response equipment
function sanguosha:ui/response_equipment
function sanguosha:ui/button {"label":{"text":"放弃","color":"yellow"},"code":13}
