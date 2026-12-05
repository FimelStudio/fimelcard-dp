execute unless data storage sanguosha:runtime attack_targets[-1] run return 0
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime attack_action
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime attack_targets[-1]
data remove storage sanguosha:runtime attack_targets[-1]
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"
function sanguosha:queue/copy
function sanguosha:slash/enqueue_loop
