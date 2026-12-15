# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage sanguosha:ui judges[0] run return 0
data modify storage sanguosha:ui option set value {zone:"judge",id:0,label:{text:""}}
data modify storage sanguosha:ui option.id set from storage sanguosha:ui judges[0].id
data modify storage cardtable:i18n value set from storage sanguosha:ui judges[0].label
function sanguosha:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:ui","path":"option.label"}
data modify storage sanguosha:ui option.label merge from storage cardtable:i18n component
data remove storage sanguosha:ui judges[0]
function sanguosha:ui/zone_option
function sanguosha:ui/zone_judge_loop
