function sanguosha:prompt/resume with storage sanguosha:runtime frame
function sanguosha:prompt/close
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime spear_action
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.prompt_kind set value "jink"
data modify storage sanguosha:runtime frame.targets set value []
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.amount set value 1
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk matches 1 run data modify storage sanguosha:runtime frame.amount set value 2
scoreboard players set @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_drunk 0
function sanguosha:feedback/card with storage sanguosha:runtime frame
data modify storage sanguosha:runtime frame.fn set value "sanguosha:slash/start"
function sanguosha:card/material_cleanup_schedule
function sanguosha:queue/copy
function sanguosha:card/commit_materials
