function sanguosha:system/player_context
execute unless score #found sgs_ctx matches 1 run return 0
tag @a[tag=sgs.operator,limit=1] remove sgs.operator
tag @s add sgs.operator
scoreboard players operation #input_seat sgs_ctx = @s sgs_seat
tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat = #input_seat sgs_ctx run tag @s add sgs.actor
execute unless score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_alive matches 1 run return run clear @s *[minecraft:custom_data~{sanguosha:{mirror:1b}}]
execute if items entity @s inventory.0 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.0 with minecraft:air
execute if items entity @s inventory.1 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.1 with minecraft:air
execute if items entity @s inventory.2 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.2 with minecraft:air
execute if items entity @s inventory.3 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.3 with minecraft:air
execute if items entity @s inventory.4 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.4 with minecraft:air
execute if items entity @s inventory.5 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.5 with minecraft:air
execute if items entity @s inventory.6 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.6 with minecraft:air
execute if items entity @s inventory.7 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.7 with minecraft:air
execute if items entity @s inventory.8 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.8 with minecraft:air
execute if items entity @s inventory.9 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.9 with minecraft:air
execute if items entity @s inventory.10 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.10 with minecraft:air
execute if items entity @s inventory.11 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.11 with minecraft:air
execute if items entity @s inventory.12 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.12 with minecraft:air
execute if items entity @s inventory.13 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.13 with minecraft:air
execute if items entity @s inventory.14 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.14 with minecraft:air
execute if items entity @s inventory.15 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.15 with minecraft:air
execute if items entity @s inventory.16 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.16 with minecraft:air
execute if items entity @s inventory.17 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.17 with minecraft:air
execute if items entity @s inventory.18 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.18 with minecraft:air
execute if items entity @s inventory.19 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.19 with minecraft:air
execute if items entity @s inventory.20 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.20 with minecraft:air
execute if items entity @s inventory.21 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.21 with minecraft:air
execute if items entity @s inventory.22 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.22 with minecraft:air
execute if items entity @s inventory.23 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.23 with minecraft:air
execute if items entity @s inventory.24 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.24 with minecraft:air
execute if items entity @s inventory.25 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.25 with minecraft:air
execute if items entity @s inventory.26 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s inventory.26 with minecraft:air
execute store result storage sanguosha:input table int 1 run scoreboard players get @s sgs_table
execute store result storage sanguosha:input owner int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:input epoch int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_epoch
execute if score @s sgs_headmode matches 1 run return run function sanguosha:targeting/heads
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.id run return run function sanguosha:targeting/heads
execute store result score #hand_count sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
execute if score #hand_count sgs_ctx matches 1.. run function sanguosha:input/give_slot {slot:0,index:0}
execute if score #hand_count sgs_ctx matches 2.. run function sanguosha:input/give_slot {slot:1,index:1}
execute if score #hand_count sgs_ctx matches 3.. run function sanguosha:input/give_slot {slot:2,index:2}
execute if score #hand_count sgs_ctx matches 4.. run function sanguosha:input/give_slot {slot:3,index:3}
execute if score #hand_count sgs_ctx matches 5.. run function sanguosha:input/give_slot {slot:4,index:4}
execute if score #hand_count sgs_ctx matches 6.. run function sanguosha:input/give_slot {slot:5,index:5}
execute if score #hand_count sgs_ctx matches 7.. run function sanguosha:input/give_slot {slot:6,index:6}
execute if score #hand_count sgs_ctx matches 8.. run function sanguosha:input/give_slot {slot:7,index:7}
execute if score #hand_count sgs_ctx matches ..0 if items entity @s hotbar.0 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.0 with minecraft:air
execute if score #hand_count sgs_ctx matches ..1 if items entity @s hotbar.1 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.1 with minecraft:air
execute if score #hand_count sgs_ctx matches ..2 if items entity @s hotbar.2 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.2 with minecraft:air
execute if score #hand_count sgs_ctx matches ..3 if items entity @s hotbar.3 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.3 with minecraft:air
execute if score #hand_count sgs_ctx matches ..4 if items entity @s hotbar.4 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.4 with minecraft:air
execute if score #hand_count sgs_ctx matches ..5 if items entity @s hotbar.5 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.5 with minecraft:air
execute if score #hand_count sgs_ctx matches ..6 if items entity @s hotbar.6 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.6 with minecraft:air
execute if score #hand_count sgs_ctx matches ..7 if items entity @s hotbar.7 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.7 with minecraft:air
execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 if score #hand_count sgs_ctx matches 9 run function sanguosha:input/give_slot {slot:8,index:8}
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 run function sanguosha:input/menu_item with storage sanguosha:input
execute unless score #hand_count sgs_ctx matches 9 run function sanguosha:input/menu_item with storage sanguosha:input
