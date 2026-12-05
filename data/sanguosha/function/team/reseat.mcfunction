data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.seat_slots set value []
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 0 run function sanguosha:team/freeze_slot
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 1 run function sanguosha:team/freeze_slot
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 2 run function sanguosha:team/freeze_slot
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 3 run function sanguosha:team/freeze_slot
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 4 run function sanguosha:team/freeze_slot
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 5 run function sanguosha:team/freeze_slot
scoreboard players set #new_order sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 0 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 1 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 2 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 3 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 4 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 1 if score @s sgs_oldorder matches 5 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 0 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 1 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 2 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 3 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 4 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_team matches 2 if score @s sgs_oldorder matches 5 run function sanguosha:team/plan_seat
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:team/apply_seat
execute as @a[tag=sgs.audience] at @s run function cardtable:seat/mount
