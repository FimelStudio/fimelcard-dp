execute store result score #target_count sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects
execute if score #target_count sgs_ctx <= #target_limit sgs_ctx run return 0
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.target_objects[0]
function sanguosha:targeting/trim_prompt
