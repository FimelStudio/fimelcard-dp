scoreboard players operation #unit_old sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team
execute if score #unit_old sgs_ctx matches 1 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team 2
execute if score #unit_old sgs_ctx matches 2 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_unit_team 1
scoreboard players set #unacted sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_acted matches 0 run scoreboard players add #unacted sgs_ctx 1
execute if score #unacted sgs_ctx matches 0 run function sanguosha:team/new_round
function sanguosha:team/offer_unit
