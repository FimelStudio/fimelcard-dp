$data modify storage sanguosha:runtime frame.target set value $(actor)
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.effect set value "sanguosha:trick/ex_nihilo"
function sanguosha:trick/start with storage sanguosha:runtime frame
