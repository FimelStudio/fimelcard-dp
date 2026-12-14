# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【观星】"," 准备阶段查看牌堆顶至多五张牌，张数等于存活人数；可任意安排放回牌堆顶或牌堆底的顺序。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guanxing.text_001","fallback":"【观星】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guanxing.text_002","fallback":" 准备阶段查看牌堆顶至多五张牌，张数等于存活人数；可任意安排放回牌堆顶或牌堆底的顺序。","color":"gray"}]}}
