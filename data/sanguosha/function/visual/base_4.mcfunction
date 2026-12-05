tag @e[tag=sgs.draw_entity] remove sgs.draw_entity
execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=1}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity
execute unless entity @e[tag=sgs.draw_entity,limit=1] positioned ~ ~1.025 ~ summon minecraft:item_display run function sanguosha:visual/init_static {id:1,model:"board_4",scale:3}
data modify entity @e[tag=sgs.draw_entity,limit=1] transformation.scale set value [3f,3f,3f]
tag @e[tag=sgs.draw_entity] remove sgs.draw_entity
execute as @e[type=minecraft:item_display,tag=sgs.visual,scores={sgs_vid=2}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity
execute unless entity @e[tag=sgs.draw_entity,limit=1] positioned ~ ~1.06 ~ summon minecraft:item_display run function sanguosha:visual/init_static {id:2,model:"box",scale:0.40}
