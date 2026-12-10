tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
function sanguosha:rules/distance
execute if score #distance sgs_ctx matches 3.. run scoreboard players set #selection_ok sgs_ctx 0
execute if data entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges[{as_key:"supply_shortage"}] run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:queue/context with storage sanguosha:runtime frame
