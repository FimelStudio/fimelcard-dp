execute unless score #b277 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b237 gm_ctx matches -1..1 unless score #b237 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b238 gm_ctx matches -1..1 unless score #b238 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b239 gm_ctx matches -1..1 unless score #b239 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b240 gm_ctx matches -1..1 unless score #b240 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b241 gm_ctx matches -1..1 unless score #b241 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b256 gm_ctx matches -1..1 unless score #b256 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b257 gm_ctx matches -1..1 unless score #b257 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b258 gm_ctx matches -1..1 unless score #b258 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b259 gm_ctx matches -1..1 unless score #b259 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b260 gm_ctx matches -1..1 unless score #b260 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b275 gm_ctx matches -1..1 unless score #b275 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b276 gm_ctx matches -1..1 unless score #b276 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b278 gm_ctx matches -1..1 unless score #b278 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b279 gm_ctx matches -1..1 unless score #b279 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b294 gm_ctx matches -1..1 unless score #b294 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b295 gm_ctx matches -1..1 unless score #b295 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b296 gm_ctx matches -1..1 unless score #b296 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b297 gm_ctx matches -1..1 unless score #b297 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b298 gm_ctx matches -1..1 unless score #b298 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b313 gm_ctx matches -1..1 unless score #b313 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b314 gm_ctx matches -1..1 unless score #b314 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b315 gm_ctx matches -1..1 unless score #b315 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b316 gm_ctx matches -1..1 unless score #b316 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b317 gm_ctx matches -1..1 unless score #b317 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 277
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:277}
function gomoku:ai/score {sq:277}
function gomoku:ai/consider
