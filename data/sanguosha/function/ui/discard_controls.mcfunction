# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["弃置选中的牌"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.discard_controls.text_001","fallback":"弃置选中的牌","color":"yellow"},"code":11}
# 原中文：["弃牌阶段：手持牌按Q依次弃置，或在这里点选牌后弃置；弃到上限后自动继续。"]
function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.discard_controls.text_002","fallback":"弃牌阶段：手持牌按%1$s依次弃置，或在这里点选牌后弃置；弃到上限后自动继续。","with":[{"keybind":"key.drop"}],"color":"yellow"}}
