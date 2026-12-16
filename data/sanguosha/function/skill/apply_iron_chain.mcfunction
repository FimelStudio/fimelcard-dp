data modify storage sanguosha:runtime frame.target set value 0
execute unless data storage sanguosha:runtime frame.targets[0] run data modify storage sanguosha:runtime frame.recast set value 1
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:action/commit with storage sanguosha:runtime frame
