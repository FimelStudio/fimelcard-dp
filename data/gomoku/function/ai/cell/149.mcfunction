execute unless score #b149 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b109 gm_ctx matches -1..1 unless score #b109 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b110 gm_ctx matches -1..1 unless score #b110 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b111 gm_ctx matches -1..1 unless score #b111 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b112 gm_ctx matches -1..1 unless score #b112 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b113 gm_ctx matches -1..1 unless score #b113 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b128 gm_ctx matches -1..1 unless score #b128 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b129 gm_ctx matches -1..1 unless score #b129 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b130 gm_ctx matches -1..1 unless score #b130 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b131 gm_ctx matches -1..1 unless score #b131 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b132 gm_ctx matches -1..1 unless score #b132 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b147 gm_ctx matches -1..1 unless score #b147 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b148 gm_ctx matches -1..1 unless score #b148 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b150 gm_ctx matches -1..1 unless score #b150 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b151 gm_ctx matches -1..1 unless score #b151 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b166 gm_ctx matches -1..1 unless score #b166 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b167 gm_ctx matches -1..1 unless score #b167 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b168 gm_ctx matches -1..1 unless score #b168 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b169 gm_ctx matches -1..1 unless score #b169 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b170 gm_ctx matches -1..1 unless score #b170 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b185 gm_ctx matches -1..1 unless score #b185 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b186 gm_ctx matches -1..1 unless score #b186 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b187 gm_ctx matches -1..1 unless score #b187 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b188 gm_ctx matches -1..1 unless score #b188 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b189 gm_ctx matches -1..1 unless score #b189 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 149
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:149}
function gomoku:ai/score {sq:149}
function gomoku:ai/consider
