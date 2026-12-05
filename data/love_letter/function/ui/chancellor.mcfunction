# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
data modify storage love_letter:ui cards set value {text:"",shadow_color:0,extra:[]}
data modify storage love_letter:ui card_cells set value []
data modify storage love_letter:ui info set value {text:"",extra:[]}
# 原中文：["选择保留的手牌。"]
data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.chancellor.text_001","fallback":"选择保留的手牌。",color:"green"}
# 原中文：["选择先放回牌库底的牌。"]
execute if entity @e[tag=ll.current,scores={ll_phase=5},limit=1] run data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.chancellor.text_002","fallback":"选择先放回牌库底的牌。",color:"green"}
function love_letter:ui/buffer_card {index:0}
function love_letter:ui/buffer_card {index:1}
function love_letter:ui/buffer_card {index:2}
