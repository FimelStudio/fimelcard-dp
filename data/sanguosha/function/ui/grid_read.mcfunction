# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data storage sanguosha:ui cards[$(index)] run return 0
$data modify storage sanguosha:ui card set from storage sanguosha:ui cards[$(index)]
function sanguosha:ui/grid_fragment with storage sanguosha:ui card
