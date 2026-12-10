tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
data modify storage sanguosha:runtime ext_zone set from storage sanguosha:runtime frame.zone
execute if data storage sanguosha:runtime frame.selected[0] run data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime frame.selected[0].zone
function sanguosha:rules/distance
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime ext_zone
function sanguosha:queue/context with storage sanguosha:runtime frame
