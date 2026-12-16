function sanguosha:skill/mark_used {skill:"huangtian"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:skill/give_selected
function sanguosha:feedback/skill {key:"huangtian"}
function sanguosha:system/bump
