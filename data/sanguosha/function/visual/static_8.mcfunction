function sanguosha:visual/base_8
tag @e[tag=sgs.draw_entity] remove sgs.draw_entity
execute as @e[type=minecraft:text_display,tag=sgs.visual,scores={sgs_vid=3}] if score @s ct_id = #vis_table sgs_ctx run tag @s add sgs.draw_entity
execute unless entity @e[tag=sgs.draw_entity,limit=1] positioned ~ ~1.28 ~ summon minecraft:text_display run function sanguosha:visual/init_count
