execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_teams matches 0 store result score @s sgs_team run data get storage sanguosha:shuffle output[0]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_teams matches 0 run data remove storage sanguosha:shuffle output[0]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_teams matches 1 if score @s sgs_order < #half sgs_ctx run scoreboard players set @s sgs_team 1
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_teams matches 1 if score @s sgs_order >= #half sgs_ctx run scoreboard players set @s sgs_team 2
