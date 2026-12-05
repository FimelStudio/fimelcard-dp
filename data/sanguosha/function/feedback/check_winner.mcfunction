execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1 if score @s sgs_team matches 1 run scoreboard players set #won sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 2 if score @s sgs_team matches 2 run scoreboard players set #won sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 3 if score @s sgs_role matches 3 run scoreboard players set #won sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 4 if score @s sgs_role matches 1..2 run scoreboard players set #won sgs_ctx 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 5 if score @s sgs_role matches 4 run scoreboard players set #won sgs_ctx 1
