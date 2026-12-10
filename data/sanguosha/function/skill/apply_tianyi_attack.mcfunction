data modify storage sanguosha:runtime frame.skill set value ""
data modify storage sanguosha:runtime frame.spec set value {}
data remove storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:action/commit with storage sanguosha:runtime frame
