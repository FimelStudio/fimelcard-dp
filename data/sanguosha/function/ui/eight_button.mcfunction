# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{ignore_armor:0} run return 0
execute if data entity @e[type=minecraft:marker,tag=sgs.current,limit=1] data.sgs.prompt{diagram_used:1} run return 0
# 原中文：["八卦阵判定"]
execute if data entity @e[type=minecraft:marker,tag=sgs.actor,limit=1] data.sgs.equipment.armor{key:"eight_diagram"} run function sanguosha:ui/button {"label":{"translate":"fimel_card.game.24.sanguosha.ui.eight_button.text_001","fallback":"八卦阵判定","color":"aqua"},"code":15}
