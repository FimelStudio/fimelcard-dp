# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function abraca:input/give_tools
# 原中文：["[出包魔法师] ","第1～8格：按Q施法，牌会返还；第9格黑色染料：按Q结束回合。"]
tellraw @s [{"translate":"fimel_card.game.04.abraca.ui.open_cast.text_002","fallback":"[出包魔法师] ",color:'dark_purple'},{"translate":"fimel_card.game.04.abraca.ui.open_cast.text_001","fallback":"第1～8格：按%1$s施法，牌会返还；第9格黑色染料：按%1$s结束回合。","with":[{"keybind":"key.drop"}],color:'gray'}]
