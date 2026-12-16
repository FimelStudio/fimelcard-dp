# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute if data storage sanguosha:input dropped{spectator_exit:1b} run return run function sanguosha:spectator/exit with storage sanguosha:input dropped
function sanguosha:input/context
execute unless score #input_ok sgs_ctx matches 1 run return 0
function sanguosha:input/validate_mirror with storage sanguosha:input dropped
execute unless score #mirror_ok sgs_ctx matches 1 run return run function sanguosha:input/sync
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:true}}} run return run function sanguosha:ui/open
execute if score @s sgs_headmode matches 1 if data storage sanguosha:input dropped{menu:1b} run return run function sanguosha:targeting/cancel
execute if data storage sanguosha:input dropped{menu:1b} run return run function sanguosha:ui/open
execute if data storage sanguosha:input dropped{head:1b} run return run function sanguosha:targeting/confirm with storage sanguosha:input dropped
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_wait matches 0 if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_phase matches 5 run return run function sanguosha:input/q_discard
function sanguosha:input/play with storage sanguosha:input dropped
function sanguosha:input/sync
