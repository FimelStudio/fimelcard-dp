# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["点击牌面可选择／取消材料牌，点击玩家姓名可选择／取消目标。所有费用在确认前保留。"]
function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.selected_summary.text_001","fallback":"点击牌面可选择／取消材料牌，点击玩家姓名可选择／取消目标。所有费用在确认前保留。","color":"gray"}}
execute store result storage sanguosha:ui selected_count.cards int 1 run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.selected
execute store result storage sanguosha:ui selected_count.targets int 1 run data get entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.targets
function sanguosha:ui/selected_counts with storage sanguosha:ui selected_count
