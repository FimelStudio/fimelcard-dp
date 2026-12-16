execute unless data storage sanguosha:response scan[0] run return 0
data modify storage sanguosha:runtime response set from storage sanguosha:response scan[0]
data modify storage sanguosha:runtime response.zone set value "hand"
data remove storage sanguosha:response scan[0]
scoreboard players set #eligible sgs_ctx 0
function sanguosha:response/eligibility
execute if score #eligible sgs_ctx matches 1 run scoreboard players set #can_respond sgs_ctx 1
execute if score #eligible sgs_ctx matches 1 if score #collect_response sgs_ctx matches 1 run data modify storage sanguosha:response cards append from storage sanguosha:runtime response
function sanguosha:response/scan_loop
