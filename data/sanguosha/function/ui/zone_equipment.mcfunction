# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
$data modify storage sanguosha:ui zone_card set value {zone:"$(zone)",id:0,public:1b}
$data modify storage sanguosha:ui zone_card.id set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.equipment.$(zone).id
data modify storage sanguosha:ui zone_cards append from storage sanguosha:ui zone_card
