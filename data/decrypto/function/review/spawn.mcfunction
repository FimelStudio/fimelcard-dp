scoreboard players operation #dc_visual_id dc_ctx = @s dc_id
execute as @e[tag=dc.review_display] if score @s dc_id = #dc_visual_id dc_ctx run kill @s
data modify storage decrypto:review text set from entity @s data.decrypto.review_text
function decrypto:review/spawn_text with storage decrypto:review
execute as @e[tag=dc.visual_new] run scoreboard players operation @s dc_id = #dc_visual_id dc_ctx
tag @e[tag=dc.visual_new] remove dc.visual_new
