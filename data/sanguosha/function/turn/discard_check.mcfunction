execute store result score #hand_count sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
execute if score #hand_count sgs_ctx <= @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp run return run function sanguosha:turn/finish with storage sanguosha:runtime frame
function sanguosha:system/bump
