# fimel:shared-v1
scoreboard players set #valid ca_ctx 0
$execute unless score #eo$(a) ca_ctx matches 0 run return 0
$execute if score #phase ca_ctx matches 2 unless score #setup_vertex ca_ctx matches $(b) unless score #setup_vertex ca_ctx matches $(c) run return 0
$execute if score #vo$(b) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
$execute if score #vo$(b) ca_ctx matches 0 if score #eo$(d) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
$execute if score #vo$(b) ca_ctx matches 0 if score #eo$(e) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
$execute if score #vo$(c) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
$execute if score #vo$(c) ca_ctx matches 0 if score #eo$(f) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
$execute if score #vo$(c) ca_ctx matches 0 if score #eo$(g) ca_ctx = #actor ca_ctx run return run scoreboard players set #valid ca_ctx 1
