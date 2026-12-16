tag @s add sgs.visual
tag @s add sgs.hit
scoreboard players operation @s ct_id = #vis_table sgs_ctx
$scoreboard players set @s sgs_vid $(id)
$data merge entity @s {width:$(width)f,height:0.07f,response:1b,data:{hit:{table:0,seat:0,slot:0}}}
execute store result entity @s data.hit.table int 1 run scoreboard players get #vis_table sgs_ctx
$data modify entity @s data.hit.seat set value $(seat)
$data modify entity @s data.hit.slot set value $(slot)
