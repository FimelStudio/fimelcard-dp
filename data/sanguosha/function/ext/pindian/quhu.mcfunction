execute if data storage sanguosha:runtime frame{pindian_won:1} run return run function sanguosha:ext/quhu_won
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.kind set value 0
data modify storage sanguosha:runtime frame.element set value "normal"
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
