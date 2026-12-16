execute if score #lord sgs_ctx matches 1 if score #rebels sgs_ctx matches 0 if score #renegades sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 4
execute if score #lord sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 3
execute if score #lord sgs_ctx matches 0 if score #living sgs_ctx matches 1 if score #renegades sgs_ctx matches 1 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 5
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1.. run function sanguosha:game/victory
