function sanguosha:skill/mark_used {skill:"quhu"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"quhu"}
function sanguosha:ext/pindian/start
