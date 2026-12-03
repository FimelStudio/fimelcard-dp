execute unless score #b64 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b24 gm_ctx matches -1..1 unless score #b24 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b25 gm_ctx matches -1..1 unless score #b25 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b26 gm_ctx matches -1..1 unless score #b26 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b27 gm_ctx matches -1..1 unless score #b27 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b28 gm_ctx matches -1..1 unless score #b28 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b43 gm_ctx matches -1..1 unless score #b43 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b44 gm_ctx matches -1..1 unless score #b44 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b45 gm_ctx matches -1..1 unless score #b45 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b46 gm_ctx matches -1..1 unless score #b46 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b47 gm_ctx matches -1..1 unless score #b47 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b62 gm_ctx matches -1..1 unless score #b62 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b63 gm_ctx matches -1..1 unless score #b63 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b65 gm_ctx matches -1..1 unless score #b65 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b66 gm_ctx matches -1..1 unless score #b66 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b81 gm_ctx matches -1..1 unless score #b81 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b82 gm_ctx matches -1..1 unless score #b82 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b83 gm_ctx matches -1..1 unless score #b83 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b84 gm_ctx matches -1..1 unless score #b84 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b85 gm_ctx matches -1..1 unless score #b85 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b100 gm_ctx matches -1..1 unless score #b100 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b101 gm_ctx matches -1..1 unless score #b101 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b102 gm_ctx matches -1..1 unless score #b102 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b103 gm_ctx matches -1..1 unless score #b103 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b104 gm_ctx matches -1..1 unless score #b104 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 64
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:64}
function gomoku:ai/score {sq:64}
function gomoku:ai/consider
