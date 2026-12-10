# 先锁定结算阶段，防止同一局重复计分。
execute unless score @s dd_state matches 3 run return 0
function doudizhu:game/ensure_match
scoreboard players set @s dd_state 4
scoreboard players set @s dd_timer 100
function doudizhu:player/audience
# 原中文：["════ 第 "," 局结算 ════"]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.game.finish.text_001","fallback":"════ 第 ",color:"gold"},{score:{name:"@s",objective:"dd_round"}},{text:" / "},{score:{name:"@s",objective:"dd_limit"}},{"translate":"fimel_card.game.10.doudizhu.game.finish.text_002","fallback":" 局结算 ════"}]
scoreboard players operation #lord dd_ctx = @s dd_lord
scoreboard players set #spring dd_ctx 0
scoreboard players set #farmerplays dd_ctx 0
execute as @e[tag=dd.actors] unless score @s dd_seat = #lord dd_ctx run scoreboard players operation #farmerplays dd_ctx += @s dd_plays
execute if score #winner dd_ctx = #lord dd_ctx if score #farmerplays dd_ctx matches 0 run scoreboard players set #spring dd_ctx 1
execute unless score #winner dd_ctx = #lord dd_ctx as @e[tag=dd.actors] if score @s dd_seat = #lord dd_ctx if score @s dd_plays matches 1 run scoreboard players set #spring dd_ctx 1
execute if score #spring dd_ctx matches 1 run scoreboard players operation @s dd_mult += @s dd_mult
scoreboard players operation #unit dd_ctx = @s dd_bid
scoreboard players operation #unit dd_ctx *= @s dd_mult
# 原中文：["地主获胜！"]
execute if score #winner dd_ctx = #lord dd_ctx run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.finish.text_003","fallback":"地主获胜！",color:"gold",bold:true}
# 原中文：["农民共同获胜！"]
execute unless score #winner dd_ctx = #lord dd_ctx run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.finish.text_004","fallback":"农民共同获胜！",color:"green",bold:true}
# 原中文：["春天／反春天，倍数翻倍。"]
execute unless score @s dd_lane matches 1..2 unless score @s dd_scoring matches 1 if score #spring dd_ctx matches 1 run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.finish.text_005","fallback":"春天／反春天，倍数翻倍。",color:"yellow"}
execute if score @s dd_lane matches 1..2 run return run function doudizhu:duplicate/finish_side
scoreboard players operation #scoring dd_ctx = @s dd_scoring
execute if score @s dd_humans matches 4 run function doudizhu:team/score_win
execute if score @s dd_humans matches 4 run function doudizhu:team/totals
execute unless score @s dd_humans matches 4 unless score #scoring dd_ctx matches 1 run function doudizhu:double/score
execute unless score @s dd_humans matches 4 as @e[tag=dd.actors] run function doudizhu:game/score
execute unless score @s dd_humans matches 4 unless score @s dd_audio matches 0 as @a[tag=dd.audience,scores={dd_points=1..}] run function doudizhu:music/start_win
execute unless score @s dd_humans matches 4 unless score @s dd_audio matches 0 as @a[tag=dd.audience,scores={dd_points=..-1}] run function doudizhu:music/start_lose
execute unless score @s dd_audio matches 0 unless score @s dd_humans matches 4 if score @s dd_scoring matches 1 as @a[tag=dd.audience,scores={dd_points=0}] run function doudizhu:music/start_lose
function doudizhu:log {text:"本局结算完成，累计分数已保存"}
execute as @a[tag=dd.audience] run dialog clear @s
function doudizhu:input/sync
# 原中文：["5秒后自动开始下一局。"]
execute if score @s dd_round < @s dd_limit run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.finish.text_007","fallback":"5秒后自动开始下一局。",color:"yellow"}
# 原中文：["全部局数已完成，5秒后公布总分并返回大厅。"]
execute unless score @s dd_round < @s dd_limit run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.game.finish.text_008","fallback":"全部局数已完成，5秒后公布总分并返回大厅。",color:"yellow"}
tag @a[tag=dd.audience] remove dd.audience
tag @e[tag=dd.actors] remove dd.actors
