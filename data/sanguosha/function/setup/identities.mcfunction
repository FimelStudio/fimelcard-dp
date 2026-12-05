execute if score @s sgs_count matches 5 run data modify storage sanguosha:shuffle pool set value [1,2,3,3,4]
execute if score @s sgs_count matches 6 run data modify storage sanguosha:shuffle pool set value [1,2,3,3,3,4]
execute if score @s sgs_count matches 7 run data modify storage sanguosha:shuffle pool set value [1,2,2,3,3,3,4]
execute if score @s sgs_count matches 8 run data modify storage sanguosha:shuffle pool set value [1,2,2,3,3,3,3,4]
function sanguosha:deck/shuffle
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:setup/assign_role
