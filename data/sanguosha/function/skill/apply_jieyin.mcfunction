function sanguosha:skill/mark_used {skill:"jieyin"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:skill/schedule_heal_target with storage sanguosha:runtime frame
$function sanguosha:queue/push {"event":{"fn":"sanguosha:health/heal_target","actor":$(actor),"target":$(actor),"amount":1}}
function sanguosha:skill/discard_selected
function sanguosha:feedback/skill {key:"jieyin"}
