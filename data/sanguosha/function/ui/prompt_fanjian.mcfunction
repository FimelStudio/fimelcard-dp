# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["黑桃"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fanjian.text_001","fallback":"黑桃","color":"yellow"},"code":800}
# 原中文：["红桃"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fanjian.text_002","fallback":"红桃","color":"yellow"},"code":801}
# 原中文：["梅花"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fanjian.text_003","fallback":"梅花","color":"yellow"},"code":802}
# 原中文：["方块"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_fanjian.text_004","fallback":"方块","color":"yellow"},"code":803}
