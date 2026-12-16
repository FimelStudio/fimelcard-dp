tag @e[tag=sgs.fx_display] remove sgs.fx_display
scoreboard players operation #fx_table sgs_ctx = @s ct_id
scoreboard players operation #fx_id sgs_ctx = @s sgs_fxid
execute as @e[type=minecraft:item_display,tag=sgs.flight] if score @s ct_id = #fx_table sgs_ctx if score @s sgs_fxid = #fx_id sgs_ctx run tag @s add sgs.fx_display
