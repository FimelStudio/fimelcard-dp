tag @s add sgs.visual
tag @s add sgs.flight
data modify entity @s data.fx set from storage sanguosha:fx args
scoreboard players operation @s sgs_fxid = #flight_serial sgs_ctx
execute store result score @s ct_id run data get storage sanguosha:fx args.table
function sanguosha:fx/source with storage sanguosha:fx args
data modify storage sanguosha:fx spawn set from entity @s data.fx
data modify storage sanguosha:fx spawn.x set from entity @s data.fx.source_position.x
data modify storage sanguosha:fx spawn.z set from entity @s data.fx.source_position.z
function sanguosha:fx/spawn_display with storage sanguosha:fx spawn
function sanguosha:fx/advance
