execute if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_seat = @e[type=minecraft:marker,tag=sgs.source,limit=1] sgs_seat run scoreboard players set #selection_ok sgs_ctx 0
tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
data modify storage sanguosha:runtime liuli_previous_zone set from storage sanguosha:runtime frame.zone
data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime frame.selected[0].zone
function sanguosha:rules/distance
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime liuli_previous_zone
execute if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0
function sanguosha:queue/context with storage sanguosha:runtime frame
