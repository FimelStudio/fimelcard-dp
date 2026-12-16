tag @s add sgs.visual
tag @s add sgs.draw_entity
scoreboard players operation @s ct_id = #vis_table sgs_ctx
$scoreboard players set @s sgs_vid $(id)
$scoreboard players set @s sgs_vseat $(seat)
$scoreboard players set @s sgs_vslot $(slot)
$function sanguosha:visual/card_pose {yaw:$(yaw),scale:$(scale)}
