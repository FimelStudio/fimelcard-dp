# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["红队／暖色方"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_team_start.text_001","fallback":"红队／暖色方","color":"yellow"},"code":801}
# 原中文：["蓝队／冷色方"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_team_start.text_002","fallback":"蓝队／冷色方","color":"yellow"},"code":802}
