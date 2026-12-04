function doudizhu:duplicate/format_side
data modify storage doudizhu:ui first_side_text set from storage doudizhu:ui side_text
execute as @e[tag=dd.other_lane,limit=1] run function doudizhu:duplicate/format_side
# 原中文：["[双桌结算] 甲桌 ","　乙桌 "]
tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_score.text_001","fallback":"[双桌结算] 甲桌 ",color:"yellow"},{nbt:"first_side_text",storage:"doudizhu:ui",interpret:true},{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_score.text_002","fallback":"　乙桌 ",color:"yellow"},{nbt:"side_text",storage:"doudizhu:ui",interpret:true}]
# 原中文：["红队本副得 "," 分。"]
execute if score #pair_points dd_ctx matches 1.. run tellraw @a[tag=dd.audience] [{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_score.text_003","fallback":"红队本副得 ",color:"red"},{score:{name:"#pair_points",objective:"dd_ctx"}},{"translate":"fimel_card.game.10.doudizhu.duplicate.announce_score.text_005","fallback":" 分。"}]
execute if score #pair_points dd_ctx matches ..-1 run function doudizhu:duplicate/announce_blue
# 原中文：["本副平局。"]
execute if score #pair_points dd_ctx matches 0 run tellraw @a[tag=dd.audience] {"translate":"fimel_card.game.10.doudizhu.duplicate.announce_score.text_004","fallback":"本副平局。",color:"yellow"}
function doudizhu:duplicate/totals
