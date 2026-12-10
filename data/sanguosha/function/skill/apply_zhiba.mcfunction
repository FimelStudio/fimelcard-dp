function sanguosha:skill/mark_used {skill:"zhiba"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"zhiba"}
function sanguosha:ext/zhiba_request
