scoreboard players operation @s sgs_neworder = #new_order sgs_ctx
execute store result storage sanguosha:runtime frozen.index int 1 run scoreboard players get #new_order sgs_ctx
function sanguosha:team/plan_slot with storage sanguosha:runtime frozen
scoreboard players add #new_order sgs_ctx 1
