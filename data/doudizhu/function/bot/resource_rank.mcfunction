$scoreboard players operation #hold_spent dd_ctx = #r$(rank) dd_ctx
$scoreboard players operation #hold_spent dd_ctx *= #hold$(rank) dd_ctx
scoreboard players operation #bot_cost dd_ctx += #hold_spent dd_ctx
