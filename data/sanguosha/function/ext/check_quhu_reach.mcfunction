tag @e[type=minecraft:marker,tag=sgs.actor,limit=1] remove sgs.actor
tag @e[type=minecraft:marker,tag=sgs.source,limit=1] add sgs.actor
tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.target,limit=1] sgs_seat run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:rules/distance
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:queue/context with storage sanguosha:runtime frame
