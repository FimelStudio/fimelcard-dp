# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["第$(round)／4场 · "]
$data modify storage magical_athlete:ui public set value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_001","fallback":"第%1$s／4场 · ","with":[{"translate":"$(round)","fallback":"$(round)"}],color:"gold",extra:[]}
$data modify storage magical_athlete:ui public.extra append from entity @s data.magical_athlete.p$(turn).name
# 原中文：[" 选角中"]
execute if score @s ma_state matches 1 run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_002","fallback":" 选角中",color:"yellow"}
# 原中文：[" · 各队秘密选择参赛选手"]
execute if score @s ma_state matches 2 run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_003","fallback":" · 各队秘密选择参赛选手",color:"yellow"}
# 原中文：[" 行动中"]
execute if score @s ma_state matches 3 run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_004","fallback":" 行动中",color:"yellow"}
# 原中文：[" · 本场已结束"]
execute if score @s ma_state matches 4 run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_005","fallback":" · 本场已结束",color:"green"}
# 原中文：[" · 全场已结束"]
execute if score @s ma_state matches 5 run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_006","fallback":" · 全场已结束",color:"green"}
# 原中文：[" · 普通跑道"]
execute if data entity @s data.magical_athlete{track:0} run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_007","fallback":" · 普通跑道",color:"gray"}
# 原中文：[" · 狂野跑道"]
execute if data entity @s data.magical_athlete{track:1} run data modify storage magical_athlete:ui public.extra append value {"translate":"fimel_card.game.23.magical_athlete.ui.summary.text_008","fallback":" · 狂野跑道",color:"red"}
