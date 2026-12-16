tag @e[tag=sgs.draw_entity] remove sgs.draw_entity
$execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=$(id)}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity
$execute unless entity @e[tag=sgs.draw_entity,limit=1] positioned ~$(x) ~1.065 ~$(z) summon minecraft:item_display run function sanguosha:visual/init_card {id:$(id),yaw:$(yaw),seat:$(seat),slot:$(slot),scale:$(scale)}
$execute as @e[tag=sgs.draw_entity,limit=1] at @s run function sanguosha:visual/card_pose {yaw:$(yaw),scale:$(scale)}
scoreboard players set #interaction_found sgs_ctx 0
$execute as @e[type=minecraft:interaction,tag=sgs.visual,scores={sgs_vid=$(id)}] if score @s ct_id = #vis_table sgs_ctx run scoreboard players set #interaction_found sgs_ctx 1
$execute if score #interaction_found sgs_ctx matches 0 positioned ~$(x) ~1.035 ~$(z) summon minecraft:interaction run function sanguosha:visual/init_hit {id:$(id),seat:$(seat),slot:$(slot),width:$(width)}
$execute if predicate {condition:"minecraft:value_check",value:$(slot),range:10} run function sanguosha:visual/ensure_last_caption {id:$(id),x:$(x),z:$(z)}
