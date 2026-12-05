tag @s add sgs.controller
function sanguosha:settings/defaults
execute unless score @s sgs_epoch matches 1.. run scoreboard players set @s sgs_epoch 1
execute if score @s ct_state matches 0 run scoreboard players set @s sgs_state 0
execute if score @s ct_state matches 0 at @s run function sanguosha:visual/lobby
