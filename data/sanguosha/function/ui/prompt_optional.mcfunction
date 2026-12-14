# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["发动／同意"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_optional.text_001","fallback":"发动／同意","color":"light_purple"},"code":14}
# 原中文：["不发动"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_optional.text_002","fallback":"不发动","color":"gray"},"code":13}
