execute if score #red_leader sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 2
execute if score #blue_leader sgs_ctx matches 0 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_win matches 1.. run function sanguosha:game/victory
