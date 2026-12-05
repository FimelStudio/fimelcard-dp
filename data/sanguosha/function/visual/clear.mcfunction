scoreboard players operation #vis_table sgs_ctx = @s ct_id
execute as @e[tag=sgs.visual] if score @s ct_id = #vis_table sgs_ctx run kill @s
