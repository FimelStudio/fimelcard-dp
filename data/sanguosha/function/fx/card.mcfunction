execute if data storage sanguosha:runtime frame{kind:15} run return 0
function sanguosha:fx/prepare
data modify storage sanguosha:fx args.targets set from storage sanguosha:runtime frame.targets
execute unless data storage sanguosha:fx args.targets[0] if data storage sanguosha:runtime frame.target run function sanguosha:fx/single_target with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime frame{kind:11} run data modify storage sanguosha:fx args.targets set value [0]
execute if data storage sanguosha:runtime frame{kind:12} run data modify storage sanguosha:fx args.targets set value [0]
execute if data storage sanguosha:runtime frame{kind:13} run data modify storage sanguosha:fx args.targets set value [0]
execute if data storage sanguosha:runtime frame{kind:14} run data modify storage sanguosha:fx args.targets set value [0]
function sanguosha:fx/start
