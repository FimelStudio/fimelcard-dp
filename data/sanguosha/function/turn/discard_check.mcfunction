execute store result score #hand_count sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand
function sanguosha:ext/hand_limit
execute if score #hand_count sgs_ctx <= #hand_limit sgs_ctx run return run function sanguosha:turn/finish with storage sanguosha:runtime frame
function sanguosha:system/bump
