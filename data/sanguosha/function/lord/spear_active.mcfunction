function sanguosha:prompt/resume with storage sanguosha:runtime frame
function sanguosha:prompt/close
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime spear_action
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime spear_parent.lord
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime spear_parent.lord
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime spear_parent.target
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.skill set value "jijiang"
data modify storage sanguosha:runtime frame.targets set value []
data modify storage sanguosha:runtime frame.fn set value "sanguosha:action/resolve"
function sanguosha:card/material_cleanup_schedule
function sanguosha:queue/copy
function sanguosha:card/commit_materials
function sanguosha:queue/context with storage sanguosha:runtime frame
function sanguosha:feedback/card with storage sanguosha:runtime frame
function sanguosha:system/bump
