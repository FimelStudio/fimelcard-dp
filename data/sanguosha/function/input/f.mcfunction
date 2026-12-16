# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data remove storage sanguosha:input dropped
data modify storage sanguosha:input dropped set from entity @s equipment.offhand.components."minecraft:custom_data".sanguosha
execute unless data storage sanguosha:input dropped run data modify storage sanguosha:input dropped set from entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".sanguosha
item replace entity @s weapon.offhand from entity @s weapon.mainhand
item replace entity @s weapon.mainhand with minecraft:air
scoreboard players set #mirror_ok sgs_ctx 0
function sanguosha:input/validate_mirror with storage sanguosha:input dropped
execute unless score #mirror_ok sgs_ctx matches 1 run return run function sanguosha:input/sync
execute if score @s sgs_headmode matches 1 run return run function sanguosha:targeting/finish
function sanguosha:ui/end_turn
function sanguosha:input/sync
