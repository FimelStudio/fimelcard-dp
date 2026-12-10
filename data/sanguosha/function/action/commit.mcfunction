# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function sanguosha:rules/validate with storage sanguosha:runtime frame
execute unless score #legal sgs_ctx matches 1 run return 0
$execute if data storage sanguosha:runtime frame{zone:"hand"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.hand[{id:$(card)}] run return 0
$execute unless data storage sanguosha:runtime frame{zone:"hand"} unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(zone){id:$(card)} run return 0
$function sanguosha:queue/push {"event":{"fn":"sanguosha:card/cleanup","card":$(card)}}
data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"
function sanguosha:queue/copy
$data modify storage sanguosha:runtime cost set value {id:$(card),zone:"$(zone)"}
function sanguosha:card/commit_from with storage sanguosha:runtime cost
execute if data storage sanguosha:runtime frame{kind:11} run function sanguosha:ext/mark_savage with storage sanguosha:runtime frame
scoreboard players operation #caster_seat sgs_ctx = @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
execute as @a[tag=sgs.audience] if score @s sgs_seat = #caster_seat sgs_ctx run scoreboard players set @s sgs_cast 0
function sanguosha:feedback/card with storage sanguosha:runtime frame
function sanguosha:hooks/used with storage sanguosha:runtime frame
