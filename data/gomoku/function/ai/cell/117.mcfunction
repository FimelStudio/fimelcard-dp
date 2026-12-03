execute unless score #b117 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b77 gm_ctx matches -1..1 unless score #b77 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b78 gm_ctx matches -1..1 unless score #b78 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b79 gm_ctx matches -1..1 unless score #b79 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b80 gm_ctx matches -1..1 unless score #b80 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b81 gm_ctx matches -1..1 unless score #b81 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b96 gm_ctx matches -1..1 unless score #b96 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b97 gm_ctx matches -1..1 unless score #b97 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b98 gm_ctx matches -1..1 unless score #b98 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b99 gm_ctx matches -1..1 unless score #b99 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b100 gm_ctx matches -1..1 unless score #b100 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b115 gm_ctx matches -1..1 unless score #b115 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b116 gm_ctx matches -1..1 unless score #b116 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b118 gm_ctx matches -1..1 unless score #b118 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b119 gm_ctx matches -1..1 unless score #b119 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b134 gm_ctx matches -1..1 unless score #b134 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b135 gm_ctx matches -1..1 unless score #b135 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b136 gm_ctx matches -1..1 unless score #b136 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b137 gm_ctx matches -1..1 unless score #b137 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b138 gm_ctx matches -1..1 unless score #b138 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b153 gm_ctx matches -1..1 unless score #b153 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b154 gm_ctx matches -1..1 unless score #b154 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b155 gm_ctx matches -1..1 unless score #b155 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b156 gm_ctx matches -1..1 unless score #b156 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b157 gm_ctx matches -1..1 unless score #b157 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 117
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:117}
function gomoku:ai/score {sq:117}
function gomoku:ai/consider
