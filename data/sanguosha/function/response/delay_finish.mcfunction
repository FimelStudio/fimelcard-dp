function sanguosha:response/available
execute if score #can_respond sgs_ctx matches 0 run return run function sanguosha:response/auto_pass
data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.auto_pass_ticks
function sanguosha:ui/open
