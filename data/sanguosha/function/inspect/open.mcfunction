function sanguosha:inspect/context
execute unless score #input_ok sgs_ctx matches 1 run return 0
$execute unless score @s sgs_table matches $(table) run return 0
tag @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] remove sgs.inspect_target
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(seat) run tag @s add sgs.inspect_target
execute unless entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] run return 0
function sanguosha:ui/nonce
data remove storage sanguosha:visual inspection
$scoreboard players set #inspect_slot sgs_ctx $(slot)
execute if score #inspect_slot sgs_ctx matches 0 run return run function sanguosha:inspect/hero
execute if score #inspect_slot sgs_ctx matches 1 run return run function sanguosha:inspect/role
execute if score #inspect_slot sgs_ctx matches 2 run return run function sanguosha:inspect/health
execute if score #inspect_slot sgs_ctx matches 10..11 run return run function sanguosha:inspect/last
execute if score #inspect_slot sgs_ctx matches 3 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.equipment.weapon
execute if score #inspect_slot sgs_ctx matches 4 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.equipment.armor
execute if score #inspect_slot sgs_ctx matches 5 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.equipment.offhorse
execute if score #inspect_slot sgs_ctx matches 6 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.equipment.defhorse
execute if score #inspect_slot sgs_ctx matches 7 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.judges[0]
execute if score #inspect_slot sgs_ctx matches 8 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.judges[1]
execute if score #inspect_slot sgs_ctx matches 9 run data modify storage sanguosha:visual inspection set from entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] data.sgs.judges[2]
function sanguosha:inspect/card with storage sanguosha:visual inspection
