data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
function sanguosha:combat/spear_color
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/card with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:effect/kind_1"
function sanguosha:card/material_cleanup_schedule
function sanguosha:queue/copy
function sanguosha:card/commit_materials
function sanguosha:combat/weapon_voice {key:"spear"}
