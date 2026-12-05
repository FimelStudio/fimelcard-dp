# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:input dropped set from entity @s Item.components."minecraft:custom_data".sanguosha
execute on origin if entity @s[tag=sgs.player] at @s run function sanguosha:input/dropped with storage sanguosha:input dropped
kill @s
