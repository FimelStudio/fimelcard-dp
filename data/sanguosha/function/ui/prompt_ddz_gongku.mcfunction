# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["回复1点体力"]
execute if score @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_hp < @e[type=minecraft:marker,tag=sgs.actor,limit=1] sgs_maxhp run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_gongku.text_001","fallback":"回复1点体力","color":"green"},"code":801}
# 原中文：["摸两张牌"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_ddz_gongku.text_002","fallback":"摸两张牌","color":"aqua"},"code":802}
