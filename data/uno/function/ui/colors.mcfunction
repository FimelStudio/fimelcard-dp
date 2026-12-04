# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 万能牌的选色按钮携带原窗口epoch；后续回合无法提交。
scoreboard players operation @s un_colorpick = @s un_pick
data modify storage uno:ui colors set value []
scoreboard players set #ui_colorcode un_ctx 200
execute if score #ui_action un_ctx matches 2 run scoreboard players set #ui_colorcode un_ctx 210
scoreboard players operation #ui_colorcode un_ctx += #ui_base un_ctx
# 原中文：["红"]
function uno:ui/color_button {name:"fimel_card.game.11.uno.ui.colors.name_001",color:"red"}
scoreboard players add #ui_colorcode un_ctx 1
# 原中文：["黄"]
function uno:ui/color_button {name:"fimel_card.game.11.uno.ui.colors.name_002",color:"yellow"}
scoreboard players add #ui_colorcode un_ctx 1
# 原中文：["绿"]
function uno:ui/color_button {name:"fimel_card.game.11.uno.ui.colors.name_003",color:"green"}
scoreboard players add #ui_colorcode un_ctx 1
# 原中文：["蓝"]
function uno:ui/color_button {name:"fimel_card.game.11.uno.ui.colors.name_004",color:"blue"}
function uno:ui/colors_show with storage uno:ui
scoreboard players enable @s un_action
tag @a[tag=un.actor] remove un.actor
