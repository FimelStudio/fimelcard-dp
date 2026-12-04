# 原中文：["$(label)"]
$data modify storage fimel_title:io text set value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_009","fallback":"%1$s","with":[$(label)],color:"aqua",shadow_color:0,extra:[]}
# 原中文：["[橙队] "]
execute unless score @e[tag=dd.current,limit=1] dd_lane matches 1..2 if score @s dd_team matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_001","fallback":"[橙队] ",color:"gold"}
# 原中文：["[青队] "]
execute unless score @e[tag=dd.current,limit=1] dd_lane matches 1..2 if score @s dd_team matches 2 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_002","fallback":"[青队] ",color:"aqua"}
# 原中文：["[轮空] "]
execute if score @s dd_seat = #hud_out dd_ctx run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_003","fallback":"[轮空] ",color:"gray"}
# 原中文：["[红队] "]
execute if score @e[tag=dd.current,limit=1] dd_lane matches 1..2 if score @s dd_team matches 1 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_004","fallback":"[红队] ",color:"red"}
# 原中文：["[蓝队] "]
execute if score @e[tag=dd.current,limit=1] dd_lane matches 1..2 if score @s dd_team matches 2 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_005","fallback":"[蓝队] ",color:"blue"}
# 地主和农民在叫分结束后显示。
# 原中文：["[地主] "]
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 if score @e[tag=dd.current,limit=1] dd_lord matches 1..8 if score @s dd_seat = @e[tag=dd.current,limit=1] dd_lord run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_006","fallback":"[地主] ",color:"gold"}
# 原中文：["[农民] "]
execute if score @e[tag=dd.current,limit=1] dd_state matches 3..4 if score @e[tag=dd.current,limit=1] dd_lord matches 1..8 unless score @s dd_seat = #hud_out dd_ctx unless score @s dd_seat = @e[tag=dd.current,limit=1] dd_lord run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_007","fallback":"[农民] ",color:"green"}
data modify storage fimel_title:io text.extra append from storage doudizhu:hud name
function doudizhu:hud/countdown
# 原中文：["  剩余 $(count) 张"]
$execute unless score @s dd_seat = #hud_out dd_ctx unless score @e[tag=dd.current,limit=1] dd_counts matches 0 run data modify storage fimel_title:io text.extra append value {"translate":"fimel_card.game.10.doudizhu.hud.row_text.text_008","fallback":"  剩余 %1$s 张","with":[{"translate":"$(count)","fallback":"$(count)"}],color:"yellow"}
