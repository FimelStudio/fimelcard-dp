data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.lord set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.help_cursor set value 0
data modify storage sanguosha:runtime frame.help_kind set value "slash"
data modify storage sanguosha:runtime frame.help_kingdom set value "shu"
data modify storage sanguosha:runtime frame.suspended set value 0
function sanguosha:lord/seek with storage sanguosha:runtime frame
function sanguosha:feedback/skill {key:"jijiang"}
