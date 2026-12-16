scoreboard players operation #half sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count
scoreboard players set #two sgs_ctx 2
scoreboard players operation #half sgs_ctx /= #two sgs_ctx
data modify storage sanguosha:shuffle pool set value []
scoreboard players set #team_build sgs_ctx 0
function sanguosha:setup/team_pool
function sanguosha:deck/shuffle
execute as @e[type=minecraft:marker,tag=sgs.board] run function sanguosha:setup/assign_team
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_order matches 0 run scoreboard players operation @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_turn = @s sgs_seat
