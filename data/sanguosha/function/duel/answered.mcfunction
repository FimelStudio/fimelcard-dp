$data modify storage sanguosha:runtime frame.source set value $(target)
$data modify storage sanguosha:runtime frame.target set value $(source)
$data modify storage sanguosha:runtime frame.actor set value $(target)
data modify storage sanguosha:runtime frame.fn set value "sanguosha:duel/next"
function sanguosha:queue/copy
