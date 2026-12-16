function sanguosha:visual/static_4
scoreboard players set #vis_seat_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches 1 run scoreboard players set #vis_seat_present sgs_ctx 1
execute if score #vis_seat_present sgs_ctx matches 0 run function sanguosha:visual/clear_seat {first:20,last:39,caption:1030}
execute if score #vis_seat_present sgs_ctx matches 1 run function sanguosha:visual/c4/seat_1
scoreboard players set #vis_seat_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches 2 run scoreboard players set #vis_seat_present sgs_ctx 1
execute if score #vis_seat_present sgs_ctx matches 0 run function sanguosha:visual/clear_seat {first:40,last:59,caption:1050}
execute if score #vis_seat_present sgs_ctx matches 1 run function sanguosha:visual/c4/seat_2
scoreboard players set #vis_seat_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches 3 run scoreboard players set #vis_seat_present sgs_ctx 1
execute if score #vis_seat_present sgs_ctx matches 0 run function sanguosha:visual/clear_seat {first:60,last:79,caption:1070}
execute if score #vis_seat_present sgs_ctx matches 1 run function sanguosha:visual/c4/seat_3
scoreboard players set #vis_seat_present sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches 4 run scoreboard players set #vis_seat_present sgs_ctx 1
execute if score #vis_seat_present sgs_ctx matches 0 run function sanguosha:visual/clear_seat {first:80,last:99,caption:1090}
execute if score #vis_seat_present sgs_ctx matches 1 run function sanguosha:visual/c4/seat_4
