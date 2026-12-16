data modify storage sanguosha:ui picked.object set value {seat:0}
$data modify storage sanguosha:ui picked.object.seat set value $(seat)
scoreboard players set #already sgs_ctx 0
$execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects[{seat:$(seat)}] run scoreboard players set #already sgs_ctx 1
$execute if score #already sgs_ctx matches 1 run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects[{seat:$(seat)}]
execute if score #already sgs_ctx matches 0 run data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects append from storage sanguosha:ui picked.object
scoreboard players set #target_limit sgs_ctx 1
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec.max_targets store result score #target_limit sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec.max_targets
function sanguosha:targeting/trim_prompt
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets set value []
data modify entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets append from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects[].seat
