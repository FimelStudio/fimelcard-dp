$execute as @e[type=minecraft:marker,tag=sgs.actor,limit=1] run function sanguosha:card/commit {id:$(id)}
$function sanguosha:queue/push {"event":{"fn":"sanguosha:card/cleanup","card":$(id)}}
data modify storage sanguosha:runtime offered set from storage sanguosha:runtime response
function sanguosha:prompt/close
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime offered.id
data modify storage sanguosha:runtime frame.red set from storage sanguosha:runtime offered.red
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime offered.kind
execute if data storage sanguosha:runtime offered.effective_kind run data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime offered.effective_kind
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:fx/card
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.element set value "normal"
execute if data storage sanguosha:runtime offered{key:"fire_slash"} run data modify storage sanguosha:runtime frame.element set value "fire"
execute if data storage sanguosha:runtime offered{key:"thunder_slash"} run data modify storage sanguosha:runtime frame.element set value "thunder"
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"
function sanguosha:queue/copy
