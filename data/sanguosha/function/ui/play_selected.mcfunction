# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:input dropped set value {id:0}
execute store result storage sanguosha:input dropped.id int 1 run scoreboard players get @s sgs_selected
execute if score @s sgs_pick matches 1.. run scoreboard players operation @s sgs_aim = @s sgs_pick
function sanguosha:input/play with storage sanguosha:input dropped
scoreboard players set @s sgs_pick 0
function sanguosha:input/sync
