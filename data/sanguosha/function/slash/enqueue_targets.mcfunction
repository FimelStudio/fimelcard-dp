execute unless data storage sanguosha:runtime frame.targets[0] run function sanguosha:slash/single_target
data modify storage sanguosha:runtime attack_targets set from storage sanguosha:runtime frame.targets
data modify storage sanguosha:runtime attack_action set from storage sanguosha:runtime frame
function sanguosha:slash/enqueue_loop
