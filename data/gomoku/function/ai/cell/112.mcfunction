execute unless score #b112 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b72 gm_ctx matches -1..1 unless score #b72 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b73 gm_ctx matches -1..1 unless score #b73 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b74 gm_ctx matches -1..1 unless score #b74 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b75 gm_ctx matches -1..1 unless score #b75 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b91 gm_ctx matches -1..1 unless score #b91 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b92 gm_ctx matches -1..1 unless score #b92 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b93 gm_ctx matches -1..1 unless score #b93 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b94 gm_ctx matches -1..1 unless score #b94 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b110 gm_ctx matches -1..1 unless score #b110 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b111 gm_ctx matches -1..1 unless score #b111 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b113 gm_ctx matches -1..1 unless score #b113 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b129 gm_ctx matches -1..1 unless score #b129 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b130 gm_ctx matches -1..1 unless score #b130 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b131 gm_ctx matches -1..1 unless score #b131 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b132 gm_ctx matches -1..1 unless score #b132 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b148 gm_ctx matches -1..1 unless score #b148 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b149 gm_ctx matches -1..1 unless score #b149 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b150 gm_ctx matches -1..1 unless score #b150 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b151 gm_ctx matches -1..1 unless score #b151 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 112
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:112}
function gomoku:ai/score {sq:112}
function gomoku:ai/consider
