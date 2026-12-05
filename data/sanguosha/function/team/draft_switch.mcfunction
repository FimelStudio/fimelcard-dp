scoreboard players operation #draft_team sgs_ctx = @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam
execute if score #draft_team sgs_ctx matches 1 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam 2
execute if score #draft_team sgs_ctx matches 2 run scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftteam 1
scoreboard players set @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_draftleft 2
