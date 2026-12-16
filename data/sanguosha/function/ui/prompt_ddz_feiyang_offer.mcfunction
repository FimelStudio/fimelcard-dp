# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["斗地主 · 地主技能"]
data modify storage sanguosha:ui dialog.title set value {"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_feiyang_offer.text_001","fallback":"斗地主 · 地主技能",color:"gold"}
function sanguosha:ddz/role_own
# 原中文：["发动飞扬"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_feiyang_offer.text_002","fallback":"发动飞扬","color":"light_purple"},"code":1501}
# 原中文：["不发动"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_feiyang_offer.text_003","fallback":"不发动","color":"white"},"code":13}
