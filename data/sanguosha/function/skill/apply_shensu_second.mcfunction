function sanguosha:feedback/skill {key:"shensu"}
data modify storage sanguosha:runtime frame.fn set value "sanguosha:turn/discard"
function sanguosha:queue/copy
function sanguosha:skill/discard_selected
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.red set value 0
data modify storage sanguosha:runtime frame.suit set value -1
data modify storage sanguosha:runtime frame.skill set value "shensu"
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.element set value "normal"
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/card with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"
function sanguosha:queue/copy
