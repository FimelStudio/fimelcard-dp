# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"text":"【观星】","color":"light_purple","extra":[{"text":" 准备阶段查看牌堆顶至多五张牌，张数等于存活人数；可任意安排放回牌堆顶或牌堆底的顺序。","color":"gray"}]}}
