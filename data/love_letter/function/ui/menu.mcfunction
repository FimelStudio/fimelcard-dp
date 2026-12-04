# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function love_letter:input/context
execute unless entity @s[tag=ll.actor] run return 0
function love_letter:ui/begin
# 原中文：["情书 · 对局菜单"]
data modify storage love_letter:ui title set value "fimel_card.game.17.love_letter.ui.menu.value_001"
data modify storage love_letter:ui phase set value {text:"",color:"gray"}
function love_letter:ui/players
# 原中文：["查看手牌"]
function love_letter:ui/button {code:1,label:{"translate":"fimel_card.game.17.love_letter.ui.menu.label_001","fallback":"查看手牌"},color:"green"}
# 原中文：["公开牌与积分"]
function love_letter:ui/button {code:3,label:{"translate":"fimel_card.game.17.love_letter.ui.menu.label_002","fallback":"公开牌与积分"},color:"aqua"}
# 原中文：["查看规则"]
function love_letter:ui/button {code:4,label:{"translate":"fimel_card.game.17.love_letter.ui.menu.label_003","fallback":"查看规则"},color:"yellow"}
# 原中文：["本轮认输"]
execute if entity @e[tag=ll.me,scores={ll_alive=1},limit=1] if entity @e[tag=ll.current,scores={ll_state=2},limit=1] run function love_letter:ui/button {code:5,label:{"translate":"fimel_card.game.17.love_letter.ui.menu.label_004","fallback":"本轮认输"},color:"red"}
function love_letter:ui/normalize
function love_letter:ui/show with storage love_letter:ui
