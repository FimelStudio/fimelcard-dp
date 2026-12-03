execute unless score #b307 gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
execute if score #b267 gm_ctx matches -1..1 unless score #b267 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b268 gm_ctx matches -1..1 unless score #b268 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b269 gm_ctx matches -1..1 unless score #b269 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b270 gm_ctx matches -1..1 unless score #b270 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b271 gm_ctx matches -1..1 unless score #b271 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b286 gm_ctx matches -1..1 unless score #b286 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b287 gm_ctx matches -1..1 unless score #b287 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b288 gm_ctx matches -1..1 unless score #b288 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b289 gm_ctx matches -1..1 unless score #b289 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b290 gm_ctx matches -1..1 unless score #b290 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b305 gm_ctx matches -1..1 unless score #b305 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b306 gm_ctx matches -1..1 unless score #b306 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b308 gm_ctx matches -1..1 unless score #b308 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b309 gm_ctx matches -1..1 unless score #b309 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b324 gm_ctx matches -1..1 unless score #b324 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b325 gm_ctx matches -1..1 unless score #b325 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b326 gm_ctx matches -1..1 unless score #b326 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b327 gm_ctx matches -1..1 unless score #b327 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b328 gm_ctx matches -1..1 unless score #b328 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b343 gm_ctx matches -1..1 unless score #b343 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b344 gm_ctx matches -1..1 unless score #b344 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b345 gm_ctx matches -1..1 unless score #b345 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b346 gm_ctx matches -1..1 unless score #b346 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute if score #b347 gm_ctx matches -1..1 unless score #b347 gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
scoreboard players set #candidate gm_ctx 307
execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:307}
function gomoku:ai/score {sq:307}
function gomoku:ai/consider
