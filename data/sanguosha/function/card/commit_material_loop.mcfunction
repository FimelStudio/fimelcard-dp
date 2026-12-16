execute unless data storage sanguosha:runtime costs[0] run return 0
data modify storage sanguosha:runtime cost set from storage sanguosha:runtime costs[0]
data remove storage sanguosha:runtime costs[0]
function sanguosha:card/commit_material with storage sanguosha:runtime cost
function sanguosha:card/commit_material_loop
