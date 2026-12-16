# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
function catan:ui/begin
scoreboard players set @s ca_panel 3
# 原中文：["卡坦岛 · 资源操作"]
data modify storage catan:ui title set value "fimel_card.game.21.catan.ui.editor.value_001"
data modify storage catan:ui columns set value 2
execute if score @s ca_edit matches 2 run data modify storage catan:ui columns set value 4
execute if score @s ca_edit matches 2 run data modify storage catan:ui button_width set value 110
function catan:ui/editor_summary
# 原中文：["弃 木材 +"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1000,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_001","fallback":"弃 木材 +"},"color":"yellow","icon":""}
# 原中文：["弃 木材 −"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1010,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_002","fallback":"弃 木材 −"},"color":"gray","icon":""}
# 原中文：["给 木材 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1000,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_003","fallback":"给 木材 +"},"color":"yellow","icon":""}
# 原中文：["给 木材 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1010,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_004","fallback":"给 木材 −"},"color":"gray","icon":""}
# 原中文：["索 木材 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1020,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_005","fallback":"索 木材 +"},"color":"aqua","icon":""}
# 原中文：["索 木材 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1030,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_006","fallback":"索 木材 −"},"color":"gray","icon":""}
# 原中文：["支付 木材"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1100,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_007","fallback":"支付 木材"},"color":"yellow","icon":""}
# 原中文：["换取 木材"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1110,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_008","fallback":"换取 木材"},"color":"aqua","icon":""}
# 原中文：["第一张 木材"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1120,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_009","fallback":"第一张 木材"},"color":"aqua","icon":""}
# 原中文：["垄断 木材"]
execute if score @s ca_edit matches 4 run function catan:ui/icon_button {"code":1120,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_010","fallback":"垄断 木材"},"color":"aqua","icon":""}
# 原中文：["第二张 木材"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1130,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_011","fallback":"第二张 木材"},"color":"yellow","icon":""}
# 原中文：["弃 砖块 +"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1001,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_012","fallback":"弃 砖块 +"},"color":"yellow","icon":""}
# 原中文：["弃 砖块 −"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1011,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_013","fallback":"弃 砖块 −"},"color":"gray","icon":""}
# 原中文：["给 砖块 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1001,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_014","fallback":"给 砖块 +"},"color":"yellow","icon":""}
# 原中文：["给 砖块 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1011,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_015","fallback":"给 砖块 −"},"color":"gray","icon":""}
# 原中文：["索 砖块 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1021,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_016","fallback":"索 砖块 +"},"color":"aqua","icon":""}
# 原中文：["索 砖块 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1031,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_017","fallback":"索 砖块 −"},"color":"gray","icon":""}
# 原中文：["支付 砖块"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1101,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_018","fallback":"支付 砖块"},"color":"yellow","icon":""}
# 原中文：["换取 砖块"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1111,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_019","fallback":"换取 砖块"},"color":"aqua","icon":""}
# 原中文：["第一张 砖块"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1121,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_020","fallback":"第一张 砖块"},"color":"aqua","icon":""}
# 原中文：["垄断 砖块"]
execute if score @s ca_edit matches 4 run function catan:ui/icon_button {"code":1121,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_021","fallback":"垄断 砖块"},"color":"aqua","icon":""}
# 原中文：["第二张 砖块"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1131,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_022","fallback":"第二张 砖块"},"color":"yellow","icon":""}
# 原中文：["弃 羊毛 +"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1002,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_023","fallback":"弃 羊毛 +"},"color":"yellow","icon":""}
# 原中文：["弃 羊毛 −"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1012,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_024","fallback":"弃 羊毛 −"},"color":"gray","icon":""}
# 原中文：["给 羊毛 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1002,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_025","fallback":"给 羊毛 +"},"color":"yellow","icon":""}
# 原中文：["给 羊毛 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1012,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_026","fallback":"给 羊毛 −"},"color":"gray","icon":""}
# 原中文：["索 羊毛 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1022,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_027","fallback":"索 羊毛 +"},"color":"aqua","icon":""}
# 原中文：["索 羊毛 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1032,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_028","fallback":"索 羊毛 −"},"color":"gray","icon":""}
# 原中文：["支付 羊毛"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1102,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_029","fallback":"支付 羊毛"},"color":"yellow","icon":""}
# 原中文：["换取 羊毛"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1112,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_030","fallback":"换取 羊毛"},"color":"aqua","icon":""}
# 原中文：["第一张 羊毛"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1122,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_031","fallback":"第一张 羊毛"},"color":"aqua","icon":""}
# 原中文：["垄断 羊毛"]
execute if score @s ca_edit matches 4 run function catan:ui/icon_button {"code":1122,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_032","fallback":"垄断 羊毛"},"color":"aqua","icon":""}
# 原中文：["第二张 羊毛"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1132,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_033","fallback":"第二张 羊毛"},"color":"yellow","icon":""}
# 原中文：["弃 粮食 +"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1003,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_034","fallback":"弃 粮食 +"},"color":"yellow","icon":""}
# 原中文：["弃 粮食 −"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1013,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_035","fallback":"弃 粮食 −"},"color":"gray","icon":""}
# 原中文：["给 粮食 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1003,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_036","fallback":"给 粮食 +"},"color":"yellow","icon":""}
# 原中文：["给 粮食 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1013,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_037","fallback":"给 粮食 −"},"color":"gray","icon":""}
# 原中文：["索 粮食 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1023,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_038","fallback":"索 粮食 +"},"color":"aqua","icon":""}
# 原中文：["索 粮食 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1033,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_039","fallback":"索 粮食 −"},"color":"gray","icon":""}
# 原中文：["支付 粮食"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1103,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_040","fallback":"支付 粮食"},"color":"yellow","icon":""}
# 原中文：["换取 粮食"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1113,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_041","fallback":"换取 粮食"},"color":"aqua","icon":""}
# 原中文：["第一张 粮食"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1123,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_042","fallback":"第一张 粮食"},"color":"aqua","icon":""}
# 原中文：["垄断 粮食"]
execute if score @s ca_edit matches 4 run function catan:ui/icon_button {"code":1123,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_043","fallback":"垄断 粮食"},"color":"aqua","icon":""}
# 原中文：["第二张 粮食"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1133,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_044","fallback":"第二张 粮食"},"color":"yellow","icon":""}
# 原中文：["弃 矿石 +"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1004,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_045","fallback":"弃 矿石 +"},"color":"yellow","icon":""}
# 原中文：["弃 矿石 −"]
execute if score @s ca_edit matches 1 run function catan:ui/icon_button {"code":1014,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_046","fallback":"弃 矿石 −"},"color":"gray","icon":""}
# 原中文：["给 矿石 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1004,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_047","fallback":"给 矿石 +"},"color":"yellow","icon":""}
# 原中文：["给 矿石 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1014,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_048","fallback":"给 矿石 −"},"color":"gray","icon":""}
# 原中文：["索 矿石 +"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1024,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_049","fallback":"索 矿石 +"},"color":"aqua","icon":""}
# 原中文：["索 矿石 −"]
execute if score @s ca_edit matches 2 run function catan:ui/icon_button {"code":1034,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_050","fallback":"索 矿石 −"},"color":"gray","icon":""}
# 原中文：["支付 矿石"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1104,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_051","fallback":"支付 矿石"},"color":"yellow","icon":""}
# 原中文：["换取 矿石"]
execute if score @s ca_edit matches 3 run function catan:ui/icon_button {"code":1114,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_052","fallback":"换取 矿石"},"color":"aqua","icon":""}
# 原中文：["第一张 矿石"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1124,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_053","fallback":"第一张 矿石"},"color":"aqua","icon":""}
# 原中文：["垄断 矿石"]
execute if score @s ca_edit matches 4 run function catan:ui/icon_button {"code":1124,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_054","fallback":"垄断 矿石"},"color":"aqua","icon":""}
# 原中文：["第二张 矿石"]
execute if score @s ca_edit matches 5 run function catan:ui/icon_button {"code":1134,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_055","fallback":"第二张 矿石"},"color":"yellow","icon":""}
# 原中文：["兑换批数 +"]
execute if score @s ca_edit matches 3 run function catan:ui/button {"code":1140,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_056","fallback":"兑换批数 +"},"color":"yellow"}
# 原中文：["兑换批数 −"]
execute if score @s ca_edit matches 3 run function catan:ui/button {"code":1141,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_057","fallback":"兑换批数 −"},"color":"gray"}
# 原中文：["确认弃牌"]
execute if score @s ca_edit matches 1 run function catan:ui/button {"code":351,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_058","fallback":"确认弃牌"},"color":"green"}
# 原中文：["提交报价"]
execute if score @s ca_edit matches 2 run function catan:ui/button {"code":350,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_059","fallback":"提交报价"},"color":"green"}
# 原中文：["确认兑换"]
execute if score @s ca_edit matches 3 run function catan:ui/button {"code":352,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_060","fallback":"确认兑换"},"color":"green"}
# 原中文：["确认垄断"]
execute if score @s ca_edit matches 4 run function catan:ui/button {"code":353,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_061","fallback":"确认垄断"},"color":"green"}
# 原中文：["确认丰收"]
execute if score @s ca_edit matches 5 run function catan:ui/button {"code":354,"label":{"translate":"fimel_card.game.21.catan.ui.editor.label_062","fallback":"确认丰收"},"color":"green"}
function catan:ui/show with storage catan:ui
