execute unless score #b357 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b317 gm_ctx matches -1..1 unless score #b317 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b318 gm_ctx matches -1..1 unless score #b318 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b319 gm_ctx matches -1..1 unless score #b319 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b320 gm_ctx matches -1..1 unless score #b320 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b321 gm_ctx matches -1..1 unless score #b321 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b336 gm_ctx matches -1..1 unless score #b336 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b337 gm_ctx matches -1..1 unless score #b337 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b338 gm_ctx matches -1..1 unless score #b338 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b339 gm_ctx matches -1..1 unless score #b339 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b340 gm_ctx matches -1..1 unless score #b340 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b355 gm_ctx matches -1..1 unless score #b355 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b356 gm_ctx matches -1..1 unless score #b356 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b358 gm_ctx matches -1..1 unless score #b358 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b359 gm_ctx matches -1..1 unless score #b359 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 357
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:357}
function gomoku:ai/score {sq:357}
function gomoku:ai/consider
