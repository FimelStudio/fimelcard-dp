scoreboard players operation #instruction_table dc_ctx = @s dc_id
execute as @a[tag=dc.player,tag=dc.prompt_informed] if score @s dc_id = #instruction_table dc_ctx run tag @s remove dc.prompt_informed
