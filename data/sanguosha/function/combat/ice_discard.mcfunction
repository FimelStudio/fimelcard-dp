$scoreboard players set #ice_left sgs_ctx $(amount)
scoreboard players remove #ice_left sgs_ctx 1
execute store result storage sanguosha:runtime frame.amount int 1 run scoreboard players get #ice_left sgs_ctx
data modify storage sanguosha:runtime frame.fn set value "sanguosha:combat/ice_pick"
function sanguosha:queue/copy
function sanguosha:response/zone
