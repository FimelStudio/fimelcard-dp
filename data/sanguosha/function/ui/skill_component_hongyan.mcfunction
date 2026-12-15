# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【红颜】"," 锁定技：你的黑桃牌视为红桃，包括手牌、装备牌和你的判定牌；判定区内尚未进行判定的延时锦囊不改变。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_hongyan.text_001","fallback":"【红颜】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_hongyan.text_002","fallback":" 锁定技：你的黑桃牌视为红桃，包括手牌、装备牌和你的判定牌；判定区内尚未进行判定的延时锦囊不改变。","color":"gray"}]}}
