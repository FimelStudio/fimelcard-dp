# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui zone_cards set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.judges
data modify storage sanguosha:ui zone_name set value "judge"
# 原中文：["判定区"]
function sanguosha:ui/zone_row {name:{"translate":"fimel_card.game.24.sanguosha.ui.zone_judges.name_001","fallback":"判定区"}}
