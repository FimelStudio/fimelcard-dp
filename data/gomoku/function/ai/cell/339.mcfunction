execute unless score #b339 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b299 gm_ctx matches -1..1 unless score #b299 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b300 gm_ctx matches -1..1 unless score #b300 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b301 gm_ctx matches -1..1 unless score #b301 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b302 gm_ctx matches -1..1 unless score #b302 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b303 gm_ctx matches -1..1 unless score #b303 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b318 gm_ctx matches -1..1 unless score #b318 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b319 gm_ctx matches -1..1 unless score #b319 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b320 gm_ctx matches -1..1 unless score #b320 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b321 gm_ctx matches -1..1 unless score #b321 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b322 gm_ctx matches -1..1 unless score #b322 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b337 gm_ctx matches -1..1 unless score #b337 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b338 gm_ctx matches -1..1 unless score #b338 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b340 gm_ctx matches -1..1 unless score #b340 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b341 gm_ctx matches -1..1 unless score #b341 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b356 gm_ctx matches -1..1 unless score #b356 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b357 gm_ctx matches -1..1 unless score #b357 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b358 gm_ctx matches -1..1 unless score #b358 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b359 gm_ctx matches -1..1 unless score #b359 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b360 gm_ctx matches -1..1 unless score #b360 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 339
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:339}
function gomoku:ai/score {sq:339}
function gomoku:ai/consider
