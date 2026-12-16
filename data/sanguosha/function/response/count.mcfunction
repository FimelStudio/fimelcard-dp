$scoreboard players set #remaining sgs_ctx $(need)
scoreboard players remove #remaining sgs_ctx 1
execute if score #remaining sgs_ctx matches 1.. store result entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.need int 1 run scoreboard players get #remaining sgs_ctx
execute if score #remaining sgs_ctx matches 1.. run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.diagram_used
execute if score #remaining sgs_ctx matches 1.. run data remove entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.lord_used
execute if score #remaining sgs_ctx matches 1.. run function sanguosha:system/bump
execute if score #remaining sgs_ctx matches 1.. run return run function sanguosha:prompt/suspend
function sanguosha:prompt/accept
