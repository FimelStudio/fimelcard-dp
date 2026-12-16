execute unless data storage sanguosha:runtime tuxi_targets[0] run return 0
data modify storage sanguosha:runtime destination set value {seat:0}
data modify storage sanguosha:runtime destination.seat set from storage sanguosha:runtime tuxi_targets[0]
data remove storage sanguosha:runtime tuxi_targets[0]
function sanguosha:skill/tuxi_one with storage sanguosha:runtime destination
function sanguosha:skill/tuxi_loop
