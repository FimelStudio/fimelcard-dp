data modify storage sanguosha:runtime frame.kind set value 20
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.card set from storage sanguosha:runtime frame.selected[0].id
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.target set value 0
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected
function sanguosha:ext/convert_face with storage sanguosha:runtime frame.selected[0]
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:rules/validate with storage sanguosha:runtime frame
execute unless score #legal sgs_ctx matches 1 run return 0
function sanguosha:card/material_cleanup_schedule
data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"
function sanguosha:queue/copy
function sanguosha:card/commit_materials
function sanguosha:feedback/skill {key:"duanliang"}
function sanguosha:feedback/card with storage sanguosha:runtime frame
function sanguosha:hooks/used with storage sanguosha:runtime frame
