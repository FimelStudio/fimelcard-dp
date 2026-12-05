# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_cards:0} run function sanguosha:ui/hand
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{equipment:1} run function sanguosha:ui/equipment
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 0 run function sanguosha:ui/targets
function sanguosha:ui/button {"label":{"text":"确认所选牌与目标","color":"light_purple"},"code":14}
function sanguosha:ui/button {"label":{"text":"取消／保留","color":"gray"},"code":13}
function sanguosha:ui/selected_summary

function sanguosha:ui/text {"text":{"text":"头颅模式：选好所需材料牌后切换到快捷栏选人；Q选择／再次Q取消，F确认，第9格Q取消。","color":"yellow"}}

execute if score @e[type=minecraft:marker,tag=sgs.current,limit=1] sgs_aimmode matches 1 unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt.spec{max_targets:0} run function sanguosha:ui/button {"label":{"text":"选择玩家头颅","color":"yellow"},"code":18}
