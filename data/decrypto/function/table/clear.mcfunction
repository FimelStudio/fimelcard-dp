scoreboard players operation #dc_visual_id dc_ctx = @s dc_id
execute as @e[tag=dc.telegraph] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
execute as @e[tag=dc.review_display] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
