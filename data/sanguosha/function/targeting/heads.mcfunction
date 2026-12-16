scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 0 run function sanguosha:targeting/head {slot:0}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.0 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.0 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 1 run function sanguosha:targeting/head {slot:1}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.1 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.1 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 2 run function sanguosha:targeting/head {slot:2}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.2 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.2 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 3 run function sanguosha:targeting/head {slot:3}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.3 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.3 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 4 run function sanguosha:targeting/head {slot:4}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.4 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.4 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 5 run function sanguosha:targeting/head {slot:5}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.5 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.5 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 6 run function sanguosha:targeting/head {slot:6}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.6 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.6 with minecraft:air
scoreboard players set #head_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_order matches 7 run function sanguosha:targeting/head {slot:7}
execute if score #head_present sgs_ctx matches 0 if items entity @s hotbar.7 *[minecraft:custom_data~{sanguosha:{mirror:1b}}] run item replace entity @s hotbar.7 with minecraft:air
function sanguosha:input/menu_item with storage sanguosha:input
