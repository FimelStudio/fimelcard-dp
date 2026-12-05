function sanguosha:combat/spear_color
data modify storage sanguosha:runtime frame.materials set from storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime frame.costs set from storage sanguosha:runtime frame.selected
data modify storage sanguosha:runtime spear_action set from storage sanguosha:runtime frame
function sanguosha:combat/spear_parent with storage sanguosha:runtime frame
execute if data storage sanguosha:runtime spear_parent{accept:"sanguosha:lord/helped",suspended:0} run return run function sanguosha:lord/spear_active
execute if data storage sanguosha:runtime frame{parent_kind:"collateral_slash"} run return run function sanguosha:combat/spear_used
execute if data storage sanguosha:runtime frame{parent_kind:"blade_slash"} run return run function sanguosha:combat/spear_used
execute store result storage sanguosha:runtime spear_action.cost_owner int 1 run scoreboard players get @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_seat
function sanguosha:combat/parent_answer with storage sanguosha:runtime frame
function sanguosha:combat/spear_discard with storage sanguosha:runtime spear_action
