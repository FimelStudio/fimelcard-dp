function sanguosha:skill/mark_used {skill:"qingnang"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:skill/schedule_heal_target with storage sanguosha:runtime frame
function sanguosha:skill/discard_selected
function sanguosha:feedback/skill {key:"qingnang"}
