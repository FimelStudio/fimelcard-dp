# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function love_letter:ui/begin
# 原中文：["情书 · 本轮认输"]
data modify storage love_letter:ui title set value "fimel_card.game.17.love_letter.ui.resign.value_001"
# 原中文：["确认退出本轮？下轮仍可继续。"]
data modify storage love_letter:ui phase set value {"translate":"fimel_card.game.17.love_letter.ui.resign.text_001","fallback":"确认退出本轮？下轮仍可继续。",color:"yellow"}
# 原中文：["确认认输"]
function love_letter:ui/button {code:6,label:{"translate":"fimel_card.game.17.love_letter.ui.resign.label_001","fallback":"确认认输"},color:"red"}
# 原中文：["返回"]
function love_letter:ui/button {code:2,label:{"translate":"fimel_card.game.17.love_letter.ui.resign.label_002","fallback":"返回"},color:"gray"}
function love_letter:ui/normalize
function love_letter:ui/show with storage love_letter:ui
