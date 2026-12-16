# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【刚烈】"," 受到伤害后可判定；若不是红桃，令伤害来源选择弃两张手牌或受到你造成的1点普通伤害。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_ganglie.text_001","fallback":"【刚烈】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_ganglie.text_002","fallback":" 受到伤害后可判定；若不是红桃，令伤害来源选择弃两张手牌或受到你造成的1点普通伤害。","color":"gray"}]}}
