# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 原中文：["随机一张手牌（牌背）"]
data modify storage sanguosha:ui option set value {zone:"hand",id:0,label:{"translate":"fimel_card.game.24.sanguosha.ui.hidden_map.text_001","fallback":"随机一张手牌（牌背）",color:"gray"}}
$data modify storage sanguosha:ui option.id set from entity @e[type=minecraft:marker,tag=sgs.target,limit=1] data.sgs.hand[$(index)].id
function sanguosha:ui/zone_option
