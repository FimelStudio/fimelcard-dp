# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute store result storage catan:ui side int 1 run scoreboard players get @s ca_side
function catan:ui/color_label
data modify storage catan:ui public set value {text:"",extra:[]}
# 原中文：["等待其他玩家操作。"]
data modify storage catan:ui phase set value "fimel_card.game.21.catan.ui.summary.value_001"
data modify storage catan:ui note set value {text:"",color:"aqua"}
# 原中文：["卡坦岛 · 对局菜单"]
data modify storage catan:ui title set value "fimel_card.game.21.catan.ui.summary.value_002"
data modify storage catan:ui columns set value 3
data modify storage catan:ui button_width set value 145
function catan:ui/private with storage catan:ui
execute as @e[tag=ca.current,limit=1] run function catan:ui/public
function catan:ui/phase
execute if data storage catan:ui trade_error run data modify storage catan:ui phase set from storage catan:ui trade_error
data modify storage catan:ui turn_name set value {text:"—",color:"gray"}
function catan:ui/turn_name with storage catan:ui
