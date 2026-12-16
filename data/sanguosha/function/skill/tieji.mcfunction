data modify storage sanguosha:runtime frame.reason set value "tieji"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:combat/tieji_result"
function sanguosha:judge/start with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"tieji"}
