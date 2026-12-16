# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function catan:input/context
execute unless entity @s[tag=ca.actor] run return 0
function catan:direct/controls
# 原中文：["建筑右键或Q；资源和发展卡在物品栏，交易使用交易物品。"]
function catan:hud/notice {"text":{"translate":"fimel_card.game.21.catan.ui.open.text_001","fallback":"建筑%1$s或%2$s；资源和发展卡在物品栏，交易使用交易物品。","with":[{"keybind":"key.use"},{"keybind":"key.drop"}],"color":"yellow"}}
