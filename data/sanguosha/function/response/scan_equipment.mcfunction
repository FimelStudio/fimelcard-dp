$data modify storage sanguosha:runtime response set from entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.$(slot)
$data modify storage sanguosha:runtime response.zone set value "$(slot)"
scoreboard players set #eligible sgs_ctx 0
function sanguosha:response/eligibility
execute if score #eligible sgs_ctx matches 1 run scoreboard players set #can_respond sgs_ctx 1
execute if score #eligible sgs_ctx matches 1 if score #collect_response sgs_ctx matches 1 run data modify storage sanguosha:response equipment append from storage sanguosha:runtime response
