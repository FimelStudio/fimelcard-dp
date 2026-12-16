tag @e[tag=sgs.check_target] remove sgs.check_target
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_alive matches 1 if score @s sgs_seat matches $(seat) run tag @s add sgs.check_target
execute unless entity @e[tag=sgs.check_target,limit=1] run scoreboard players set #selection_ok sgs_ctx 0
$execute if data storage sanguosha:runtime seen_targets[{seat:$(seat)}] run scoreboard players set #selection_ok sgs_ctx 0
$data modify storage sanguosha:runtime seen_targets append value {seat:$(seat)}
function sanguosha:skill/target_predicate with storage sanguosha:runtime frame.spec
