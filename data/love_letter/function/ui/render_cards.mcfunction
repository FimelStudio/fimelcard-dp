# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
execute unless data storage love_letter:ui card_cells[0] run return 0
data modify storage love_letter:ui cards set value {text:"",shadow_color:0,extra:[]}
function love_letter:ui/render_cell {index:0,strip:0}
function love_letter:ui/render_cell {index:1,strip:0}
function love_letter:ui/render_cell {index:2,strip:0}
data modify storage love_letter:ui cards.extra append value {text:"\n"}
function love_letter:ui/render_cell {index:0,strip:1}
function love_letter:ui/render_cell {index:1,strip:1}
function love_letter:ui/render_cell {index:2,strip:1}
data modify storage love_letter:ui cards.extra append value {text:"\n"}
function love_letter:ui/render_cell {index:0,strip:2}
function love_letter:ui/render_cell {index:1,strip:2}
function love_letter:ui/render_cell {index:2,strip:2}
data modify storage love_letter:ui cards.extra append value {text:"\n"}
function love_letter:ui/render_cell {index:0,strip:3}
function love_letter:ui/render_cell {index:1,strip:3}
function love_letter:ui/render_cell {index:2,strip:3}
data modify storage love_letter:ui cards.extra append value {text:"\n"}
function love_letter:ui/render_cell {index:0,strip:4}
function love_letter:ui/render_cell {index:1,strip:4}
function love_letter:ui/render_cell {index:2,strip:4}
data modify storage love_letter:ui cards.extra append value {text:"\n"}
function love_letter:ui/render_cell {index:0,strip:5}
function love_letter:ui/render_cell {index:1,strip:5}
function love_letter:ui/render_cell {index:2,strip:5}
# last strip
