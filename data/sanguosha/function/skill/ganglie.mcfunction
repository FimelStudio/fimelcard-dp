data modify storage sanguosha:runtime frame.reason set value "ganglie"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:skill/ganglie_result"
function sanguosha:judge/start with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"ganglie"}
