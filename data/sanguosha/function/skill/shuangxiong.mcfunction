function sanguosha:feedback/skill {key:"shuangxiong"}
data modify storage sanguosha:runtime frame.reason set value "shuangxiong"
data modify storage sanguosha:runtime frame.continuation set value "sanguosha:ext/shuangxiong_result"
function sanguosha:judge/start with storage sanguosha:runtime frame
