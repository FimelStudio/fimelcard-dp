data modify storage sanguosha:runtime frame set from entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt
function sanguosha:queue/context with storage sanguosha:runtime frame
execute unless data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.weapon{key:"spear"} run return 0
scoreboard players set #spear_response sgs_ctx 0
execute if data storage sanguosha:runtime frame{prompt_kind:"slash"} run scoreboard players set #spear_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"duel"} run scoreboard players set #spear_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"collateral_slash"} run scoreboard players set #spear_response sgs_ctx 1
execute if data storage sanguosha:runtime frame{prompt_kind:"blade_slash"} run scoreboard players set #spear_response sgs_ctx 1
execute unless score #spear_response sgs_ctx matches 1 run return 0
function sanguosha:prompt/suspend
data modify storage sanguosha:runtime frame set from storage sanguosha:runtime prompt
data modify storage sanguosha:runtime frame.parent_kind set from storage sanguosha:runtime frame.prompt_kind
data modify storage sanguosha:runtime frame.skill set value "spear_response"
function sanguosha:skill/select with storage sanguosha:runtime frame
