execute unless data storage sanguosha:runtime check_targets[0] run return 0
data modify storage sanguosha:runtime target_check set value {seat:0}
data modify storage sanguosha:runtime target_check.seat set from storage sanguosha:runtime check_targets[0]
data remove storage sanguosha:runtime check_targets[0]
function sanguosha:skill/check_target with storage sanguosha:runtime target_check
function sanguosha:skill/check_target_loop
