scoreboard players set #pick_allowed ct_ctx 1
execute if score #filter_kind ct_ctx matches 1 unless data storage cardtable:picker candidate{coop:1} run scoreboard players set #pick_allowed ct_ctx 0
execute if score #filter_kind ct_ctx matches 2 unless data storage cardtable:picker candidate{versus:1} run scoreboard players set #pick_allowed ct_ctx 0
$execute unless data storage cardtable:picker candidate.players.p$(filter_count) run scoreboard players set #pick_allowed ct_ctx 0
