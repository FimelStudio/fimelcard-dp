tag @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] remove sgs.inspect_target
$execute as @e[type=minecraft:marker,tag=sgs.board] if score @s sgs_seat matches $(seat) run tag @s add sgs.inspect_target
data remove entity @e[tag=sgs.draw_entity,limit=1] item
execute unless entity @e[type=minecraft:marker,tag=sgs.inspect_target,limit=1] run return 0
data modify storage sanguosha:visual model set value "back"
execute if data storage sanguosha:visual unused run data remove storage sanguosha:visual unused
$data modify storage sanguosha:visual update set value {index:$(index)}
$function sanguosha:visual/slot_$(slot) with storage sanguosha:visual update
