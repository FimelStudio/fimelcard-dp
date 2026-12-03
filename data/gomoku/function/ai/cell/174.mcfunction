execute unless score #b174 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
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
execute if score #b172 gm_ctx matches -1..1 unless score #b172 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b173 gm_ctx matches -1..1 unless score #b173 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b175 gm_ctx matches -1..1 unless score #b175 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b176 gm_ctx matches -1..1 unless score #b176 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b191 gm_ctx matches -1..1 unless score #b191 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b192 gm_ctx matches -1..1 unless score #b192 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b193 gm_ctx matches -1..1 unless score #b193 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b194 gm_ctx matches -1..1 unless score #b194 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b195 gm_ctx matches -1..1 unless score #b195 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b210 gm_ctx matches -1..1 unless score #b210 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b211 gm_ctx matches -1..1 unless score #b211 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b212 gm_ctx matches -1..1 unless score #b212 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b213 gm_ctx matches -1..1 unless score #b213 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b214 gm_ctx matches -1..1 unless score #b214 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 174
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:174}
function gomoku:ai/score {sq:174}
function gomoku:ai/consider
