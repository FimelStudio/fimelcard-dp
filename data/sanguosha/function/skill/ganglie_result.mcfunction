$execute if predicate {condition:"minecraft:value_check",value:$(jsuit),range:1} run return 0
data modify storage sanguosha:runtime frame.ganglie_source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.ganglie_source
data modify storage sanguosha:runtime frame.kind set value 0
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.element set value "normal"
data modify storage sanguosha:runtime frame.prompt_kind set value ""
data modify storage sanguosha:runtime frame.ignore_armor set value 0
data modify storage sanguosha:runtime frame.chain_damage set value 0
data modify storage sanguosha:runtime frame.skill set value "ganglie_cost"
data modify storage sanguosha:runtime frame.amount set value 1
function sanguosha:skill/select with storage sanguosha:runtime frame
