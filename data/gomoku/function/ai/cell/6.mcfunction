execute unless score #b6 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b4 gm_ctx matches -1..1 unless score #b4 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b5 gm_ctx matches -1..1 unless score #b5 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b7 gm_ctx matches -1..1 unless score #b7 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b8 gm_ctx matches -1..1 unless score #b8 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b23 gm_ctx matches -1..1 unless score #b23 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b24 gm_ctx matches -1..1 unless score #b24 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b25 gm_ctx matches -1..1 unless score #b25 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b26 gm_ctx matches -1..1 unless score #b26 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b27 gm_ctx matches -1..1 unless score #b27 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b42 gm_ctx matches -1..1 unless score #b42 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b43 gm_ctx matches -1..1 unless score #b43 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b44 gm_ctx matches -1..1 unless score #b44 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b45 gm_ctx matches -1..1 unless score #b45 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b46 gm_ctx matches -1..1 unless score #b46 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 6
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:6}
function gomoku:ai/score {sq:6}
function gomoku:ai/consider
