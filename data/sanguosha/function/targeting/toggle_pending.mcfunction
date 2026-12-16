execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.id run return 0
scoreboard players set #already sgs_ctx 0
$execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects[{seat:$(seat)}] run scoreboard players set #already sgs_ctx 1
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects set value []
$execute if score #already sgs_ctx matches 0 run data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects append value {seat:$(seat)}
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets set value []
data modify entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.targets append from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.pending.target_objects[].seat
