# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$execute unless data storage sanguosha:ui back_options[$(index)] run return 0
data remove storage sanguosha:ui back_cell.id
data remove storage sanguosha:ui back_cell.as_kind
$data modify storage sanguosha:ui back_cell.command set from storage sanguosha:ui back_options[$(index)].command
$execute if data storage sanguosha:ui back_options[$(index)].id run data modify storage sanguosha:ui back_cell.id set from storage sanguosha:ui back_options[$(index)].id
$execute if data storage sanguosha:ui back_options[$(index)].as_kind run data modify storage sanguosha:ui back_cell.as_kind set from storage sanguosha:ui back_options[$(index)].as_kind
execute if data storage sanguosha:ui back_cell.id run return run function sanguosha:ui/public_fragment with storage sanguosha:ui back_cell
function sanguosha:ui/back_fragment with storage sanguosha:ui back_cell
