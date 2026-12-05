$execute unless score #cost_count sgs_ctx matches $(min_cards)..$(max_cards) run scoreboard players set #selection_ok sgs_ctx 0
$execute unless score #target_count sgs_ctx matches $(min_targets)..$(max_targets) run scoreboard players set #selection_ok sgs_ctx 0
