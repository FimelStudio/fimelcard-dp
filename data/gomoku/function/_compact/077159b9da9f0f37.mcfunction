# fimel:shared-v1
$execute unless score #b$(a) gm_ctx matches 0 run return 0
scoreboard players set #neighbor gm_ctx 0
$execute if score #b$(b) gm_ctx matches -1..1 unless score #b$(b) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(c) gm_ctx matches -1..1 unless score #b$(c) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(d) gm_ctx matches -1..1 unless score #b$(d) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(e) gm_ctx matches -1..1 unless score #b$(e) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(f) gm_ctx matches -1..1 unless score #b$(f) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(g) gm_ctx matches -1..1 unless score #b$(g) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(h) gm_ctx matches -1..1 unless score #b$(h) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(i) gm_ctx matches -1..1 unless score #b$(i) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(j) gm_ctx matches -1..1 unless score #b$(j) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(k) gm_ctx matches -1..1 unless score #b$(k) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(l) gm_ctx matches -1..1 unless score #b$(l) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(m) gm_ctx matches -1..1 unless score #b$(m) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(n) gm_ctx matches -1..1 unless score #b$(n) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(o) gm_ctx matches -1..1 unless score #b$(o) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(p) gm_ctx matches -1..1 unless score #b$(p) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(q) gm_ctx matches -1..1 unless score #b$(q) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(r) gm_ctx matches -1..1 unless score #b$(r) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(s) gm_ctx matches -1..1 unless score #b$(s) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(t) gm_ctx matches -1..1 unless score #b$(t) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(u) gm_ctx matches -1..1 unless score #b$(u) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(v) gm_ctx matches -1..1 unless score #b$(v) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(w) gm_ctx matches -1..1 unless score #b$(w) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(x) gm_ctx matches -1..1 unless score #b$(x) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
$execute if score #b$(y) gm_ctx matches -1..1 unless score #b$(y) gm_ctx matches 0 run scoreboard players set #neighbor gm_ctx 1
execute unless score #neighbor gm_ctx matches 1 run return 0
$scoreboard players set #candidate gm_ctx $(a)
$execute if score #stage gm_ctx matches 2 run return run function gomoku:ai/reply {sq:$(a)}
$function gomoku:ai/score {sq:$(a)}
function gomoku:ai/consider
