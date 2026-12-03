execute unless score #b49 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b9 gm_ctx matches -1..1 unless score #b9 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b10 gm_ctx matches -1..1 unless score #b10 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b11 gm_ctx matches -1..1 unless score #b11 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b12 gm_ctx matches -1..1 unless score #b12 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b13 gm_ctx matches -1..1 unless score #b13 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b28 gm_ctx matches -1..1 unless score #b28 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b29 gm_ctx matches -1..1 unless score #b29 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b30 gm_ctx matches -1..1 unless score #b30 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b31 gm_ctx matches -1..1 unless score #b31 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b32 gm_ctx matches -1..1 unless score #b32 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b47 gm_ctx matches -1..1 unless score #b47 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b48 gm_ctx matches -1..1 unless score #b48 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b50 gm_ctx matches -1..1 unless score #b50 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b51 gm_ctx matches -1..1 unless score #b51 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b66 gm_ctx matches -1..1 unless score #b66 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b67 gm_ctx matches -1..1 unless score #b67 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b68 gm_ctx matches -1..1 unless score #b68 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b69 gm_ctx matches -1..1 unless score #b69 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b70 gm_ctx matches -1..1 unless score #b70 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b85 gm_ctx matches -1..1 unless score #b85 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b86 gm_ctx matches -1..1 unless score #b86 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b87 gm_ctx matches -1..1 unless score #b87 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b88 gm_ctx matches -1..1 unless score #b88 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b89 gm_ctx matches -1..1 unless score #b89 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 49
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:49}
function gomoku:ai/score {sq:49}
function gomoku:ai/consider
