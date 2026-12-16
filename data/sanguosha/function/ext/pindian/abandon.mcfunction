data modify storage sanguosha:runtime frame.costs set value []
data modify storage sanguosha:runtime frame.costs append from storage sanguosha:runtime frame.stake_a
data modify storage sanguosha:runtime frame.costs append from storage sanguosha:runtime frame.stake_b
function sanguosha:card/material_cleanup_schedule
