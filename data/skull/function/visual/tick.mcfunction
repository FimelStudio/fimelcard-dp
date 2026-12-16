scoreboard players operation #visual_table sk_ctx = @s sk_id
execute as @e[type=minecraft:item_display,tag=sk.visual,scores={sk_timer=1..}] if score @s sk_id = #visual_table sk_ctx run function skull:visual/animate_tick
