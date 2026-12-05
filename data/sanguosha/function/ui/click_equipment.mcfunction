# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #id sgs_ctx = #code sgs_ctx
scoreboard players remove #id sgs_ctx 1300
data modify storage sanguosha:input dropped set value {id:0,zone:"hand"}
execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get #id sgs_ctx
function sanguosha:ui/equipment_find with storage sanguosha:input dropped
