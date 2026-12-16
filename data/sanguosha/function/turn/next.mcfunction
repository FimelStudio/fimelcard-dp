execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 1 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 run return run function sanguosha:team/next_unit with storage sanguosha:runtime frame
scoreboard players operation #next_order sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_order
scoreboard players set #chosen sgs_ctx 0
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 0 run function sanguosha:turn/advance
execute if score #chosen sgs_ctx matches 1 run function sanguosha:turn/schedule_next
