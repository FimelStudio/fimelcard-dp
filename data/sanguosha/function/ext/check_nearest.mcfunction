tag @e[type=minecraft:marker,tag=sgs.target,limit=1] remove sgs.target
tag @e[type=minecraft:marker,tag=sgs.check_target,limit=1] add sgs.target
function sanguosha:rules/distance
scoreboard players operation #chosen_distance sgs_ctx = #distance sgs_ctx
function sanguosha:rules/range
execute if score #distance sgs_ctx > #range sgs_ctx run scoreboard players set #selection_ok sgs_ctx 0
execute if score @e[type=minecraft:marker,tag=sgs.check_target,limit=1] sgs_hero matches 11 unless data entity @e[type=minecraft:marker,tag=sgs.check_target,limit=1] data.sgs.hand[0] run scoreboard players set #selection_ok sgs_ctx 0
execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 unless score @s sgs_seat = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat run function sanguosha:ext/closer
function sanguosha:queue/context with storage sanguosha:runtime frame
