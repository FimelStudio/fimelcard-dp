scoreboard players set @e[tag=dd.hand] dd_selected 0
$scoreboard players set @e[tag=dd.hand,scores={dd_rank=$(body)},limit=3] dd_selected 1
$scoreboard players set @e[tag=dd.hand,scores={dd_rank=$(rank)},limit=$(unit)] dd_selected 1
function doudizhu:rules/classify
function doudizhu:bot/consider
