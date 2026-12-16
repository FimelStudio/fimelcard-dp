# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["【鬼道】"," 判定牌生效前，可用一张黑色手牌或装备牌替换之，并获得被替换的判定牌。"]
data modify storage sanguosha:ui dialog.body append value {"type":"minecraft:plain_message","width":470,"contents":{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guidao.text_001","fallback":"【鬼道】","color":"light_purple","extra":[{"translate":"fimel_card.game.24.sanguosha.ui.skill_component_guidao.text_002","fallback":" 判定牌生效前，可用一张黑色手牌或装备牌替换之，并获得被替换的判定牌。","color":"gray"}]}}
