# 没找到候选或候选重新验证失败时，跟牌不出、领出最小单张，保证回合继续。
execute if score @s gd_best matches -1000000 run return run function guandan:clock/timeout
execute as @e[tag=gd.cards] if score @s gd_owner = #actor gd_ctx run scoreboard players operation @s gd_sel = @s gd_botpick
scoreboard players operation #choice gd_ctx = @s gd_bestchoice
function guandan:game/submit
execute unless score #ok gd_ctx matches 1 run function guandan:clock/timeout
