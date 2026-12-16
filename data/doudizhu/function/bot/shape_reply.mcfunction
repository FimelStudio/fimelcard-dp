# Few single/pair replies: compare real residual decompositions before
# shortlisting, so cheap low ranks cannot crowd out a useful run-edge split.
scoreboard players set #decomp_best dd_ctx 2147483647
scoreboard players set #runout_turns dd_ctx 20
function doudizhu:bot/decomp_variant1
function doudizhu:bot/decomp_variant2
function doudizhu:bot/decomp_variant3
scoreboard players operation #shape_groups dd_ctx = #decomp_best dd_ctx
scoreboard players operation #bot_cost dd_ctx += #shape_groups dd_ctx
