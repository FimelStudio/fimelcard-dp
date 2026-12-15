# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage sanguosha:ui zone_cards set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand
data modify storage sanguosha:ui zone_name set value "hand"
# 原中文：["手牌"]
function sanguosha:ui/zone_row {name:{"translate":"fimel_card.game.24.sanguosha.ui.hidden_hand.name_001","fallback":"手牌"}}
