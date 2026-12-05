$execute as @e[tag=sgs.visual,scores={sgs_vid=$(first)..$(last)}] if score @s ct_id = #vis_table sgs_ctx run kill @s
$execute as @e[tag=sgs.visual,scores={sgs_vid=$(caption)}] if score @s ct_id = #vis_table sgs_ctx run kill @s
