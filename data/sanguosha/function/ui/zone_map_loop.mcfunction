# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage sanguosha:ui zone_cards[0] run return 0
data modify storage sanguosha:ui option set value {id:0,zone:"hand"}
data modify storage sanguosha:ui option.id set from storage sanguosha:ui zone_cards[0].id
execute if data storage sanguosha:ui zone_cards[0].zone run data modify storage sanguosha:ui option.zone set from storage sanguosha:ui zone_cards[0].zone
execute if data storage sanguosha:ui zone_cards[0].public run data modify storage sanguosha:ui option.public set value 1b
execute if data storage sanguosha:ui zone_name run data modify storage sanguosha:ui option.zone set from storage sanguosha:ui zone_name
execute if data storage sanguosha:ui option{zone:"judge"} run data modify storage sanguosha:ui option.public set value 1b
execute if data storage sanguosha:ui zone_cards[0].as_kind run data modify storage sanguosha:ui option.as_kind set from storage sanguosha:ui zone_cards[0].as_kind
data remove storage sanguosha:ui zone_cards[0]
function sanguosha:ui/zone_option
function sanguosha:ui/zone_map_loop
