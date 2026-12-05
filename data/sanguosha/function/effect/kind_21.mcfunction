$data modify storage sanguosha:runtime frame.target set value $(actor)
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.as_key set value "lightning"
function sanguosha:trick/delayed with storage sanguosha:runtime frame
