$data modify storage sanguosha:runtime frame.actor set value $(target)
data modify storage sanguosha:runtime frame.amount set value 1
data modify storage sanguosha:runtime frame.fn set value "sanguosha:damage/start"
function sanguosha:queue/copy
