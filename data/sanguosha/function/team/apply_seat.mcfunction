scoreboard players operation @s sgs_order = @s sgs_neworder
scoreboard players operation @s sgs_seat = @s sgs_newseat
scoreboard players set @s sgs_leader 0
execute if score @s sgs_order matches 1 run scoreboard players set @s sgs_leader 1
execute if score @s sgs_order matches 4 run scoreboard players set @s sgs_leader 1
data modify storage sanguosha:runtime move.uuid set from entity @s data.sgs.uuid
execute store result storage sanguosha:runtime move.seat int 1 run scoreboard players get @s sgs_seat
execute store result storage sanguosha:runtime move.order int 1 run scoreboard players get @s sgs_order
function sanguosha:team/move_player with storage sanguosha:runtime move
