# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["已选择 $(cards) 张牌、$(targets) 名目标"]
$function sanguosha:ui/text {text:{"translate":"fimel_card.game.24.sanguosha.ui.selected_counts.text_001","fallback":"已选择 %1$s 张牌、%2$s 名目标","with":[{"translate":"$(cards)","fallback":"$(cards)"},{"translate":"$(targets)","fallback":"$(targets)"}],color:"yellow"}}
