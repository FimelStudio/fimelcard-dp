execute unless data storage sanguosha:runtime yiji_costs[0] run return 0
data modify storage sanguosha:runtime yiji_cost set from storage sanguosha:runtime yiji_costs[0]
data remove storage sanguosha:runtime yiji_costs[0]
function sanguosha:skill/yiji_trim_one with storage sanguosha:runtime yiji_cost
function sanguosha:skill/yiji_trim
