data modify storage sanguosha:runtime frame.reason set value "luoshen"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:skill/luoshen_result"
function sanguosha:judge/start with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"luoshen"}
