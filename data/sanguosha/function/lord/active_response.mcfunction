function sanguosha:prompt/close
function sanguosha:feedback/response with storage sanguosha:runtime response
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.lord
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.lord
data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime response.id
data modify storage sanguosha:runtime frame.kind set from storage sanguosha:runtime response.effective_kind
data modify storage sanguosha:runtime frame.red set from storage sanguosha:runtime response.red
data modify storage sanguosha:runtime frame.suit set from storage sanguosha:runtime response.suit
data modify storage sanguosha:runtime frame.rank set from storage sanguosha:runtime response.rank
data modify storage sanguosha:runtime frame.zone set from storage sanguosha:runtime response.zone
data modify storage sanguosha:runtime frame.skill set value "jijiang"
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.targets set value []
data modify storage sanguosha:runtime frame.element set value "normal"
execute if data storage sanguosha:runtime frame{kind:5} run data modify storage sanguosha:runtime frame.element set value "fire"
execute if data storage sanguosha:runtime frame{kind:6} run data modify storage sanguosha:runtime frame.element set value "thunder"
data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"
function sanguosha:lord/schedule_cleanup with storage sanguosha:runtime frame
function sanguosha:queue/copy
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime response
function sanguosha:card/commit_from with storage sanguosha:runtime cost
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/card with storage sanguosha:runtime frame
function sanguosha:system/bump
