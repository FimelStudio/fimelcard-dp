# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_cards:0} run function sanguosha:ui/hand
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{equipment:1} run function sanguosha:ui/equipment
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 0 run function sanguosha:ui/targets
# 原中文：["确认所选牌与目标"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_skill_select.text_001","fallback":"确认所选牌与目标","color":"light_purple"},"code":14}
# 原中文：["取消／保留"]
function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_skill_select.text_002","fallback":"取消／保留","color":"gray"},"code":13}
function sanguosha:ui/selected_summary
# 原中文：["头颅模式：选好所需材料牌后切换到快捷栏选人；Q选择／再次Q取消，F确认，第9格Q取消。"]
function sanguosha:ui/text {"text":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_skill_select.text_003","fallback":"头颅模式：选好所需材料牌后切换到快捷栏选人；%1$s选择／再次%1$s取消，%2$s确认，第9格%1$s取消。","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],"color":"yellow"}}
# 原中文：["选择玩家头颅"]
execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.prompt_skill_select.text_004","fallback":"选择玩家头颅","color":"yellow"},"code":18}
