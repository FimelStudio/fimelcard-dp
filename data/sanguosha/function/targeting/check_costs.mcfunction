execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} run return 0
execute store result score #selected_costs sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected
execute store result score #minimum_costs sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec.min_cards
execute store result score #maximum_costs sgs_ctx run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec.max_cards
execute if score #maximum_costs sgs_ctx > #minimum_costs sgs_ctx unless score @s sgs_headmode matches 2 run return 0
execute if score #selected_costs sgs_ctx >= #minimum_costs sgs_ctx run scoreboard players set #heads_handled sgs_ctx 1
