execute unless data storage sanguosha:runtime clean_costs[0] run return 0
data modify storage sanguosha:runtime clean_cost set from storage sanguosha:runtime clean_costs[0]
data remove storage sanguosha:runtime clean_costs[0]
function sanguosha:card/material_cleanup_one with storage sanguosha:runtime clean_cost
function sanguosha:card/material_cleanup_loop
