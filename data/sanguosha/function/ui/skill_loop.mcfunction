# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage sanguosha:ui skills[0] run return 0
data modify storage sanguosha:ui skill set from storage sanguosha:ui skills[0]
data remove storage sanguosha:ui skills[0]
function sanguosha:ui/skill_text with storage sanguosha:ui skill
function sanguosha:ui/skill_loop
