execute unless score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_state matches 2 run return 0
scoreboard players set #living sgs_ctx 0
scoreboard players set #lord sgs_ctx 0
scoreboard players set #rebels sgs_ctx 0
scoreboard players set #renegades sgs_ctx 0
scoreboard players set #red sgs_ctx 0
scoreboard players set #blue sgs_ctx 0
scoreboard players set #red_leader sgs_ctx 0
scoreboard players set #blue_leader sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 run function sanguosha:game/count_living
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_mode matches 0 run return run function sanguosha:game/win_identity
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_count matches 6 run return run function sanguosha:game/win_commanders
execute if score #red sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 2
execute if score #blue sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1.. run function sanguosha:game/victory
