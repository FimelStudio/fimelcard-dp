function sanguosha:feedback/skill {key:"leiji"}
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.reason set value "leiji"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:ext/leiji_result"
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:judge/start
