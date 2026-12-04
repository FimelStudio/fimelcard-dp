# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
# 仅选择类别阶段、仅当前猜题者打开对话框并领取重开工具。
execute unless score @s wq_state matches 1 run return 0
execute unless entity @a[tag=wq.actor,scores={wq_guess=1}] run return 0
# 原中文：["问非所答·选择类别","选择本轮问题类别。关闭后可手持紫色染料按Q重新打开。","暂时关闭"]
data modify storage wenfei:ui dialog set value {type:"minecraft:multi_action",title:{"translate":"fimel_card.game.08.wenfei.ui.category.text_001","fallback":"问非所答·选择类别",color:"gold"},body:[{type:"minecraft:plain_message",width:450,contents:{"translate":"fimel_card.game.08.wenfei.ui.category.text_002","fallback":"选择本轮问题类别。关闭后可手持紫色染料按%1$s重新打开。","with":[{"keybind":"key.drop"}]}}],actions:[],columns:2,exit_action:{label:{"translate":"fimel_card.game.08.wenfei.ui.category.text_003","fallback":"暂时关闭"}},pause:false}
# 原中文：["玩家"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_001","fallback":"玩家"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 1
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["数字"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_002","fallback":"数字"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 2
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["动物"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_003","fallback":"动物"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 3
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["食物"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_004","fallback":"食物"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 4
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["物品"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_005","fallback":"物品"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 5
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}
# 原中文：["名人"]
data modify storage wenfei:ui button.label set value {"translate":"fimel_card.game.08.wenfei.ui.category.label_006","fallback":"名人"}
scoreboard players operation #value wq_ctx = #base wq_ctx
execute store result storage wenfei:ui button.value int 1 run scoreboard players add #value wq_ctx 6
function cardtable:i18n/call {"fn":"wenfei:ui/category_button","source":"storage","target":"wenfei:ui","path":"button","prefix":"button.","label":1,"line_count":0,"count_text":0,"name":0,"estimate_note":0}

execute store result storage wenfei:io menu.table int 1 run scoreboard players get @s wq_id
execute store result storage wenfei:io menu.epoch int 1 run scoreboard players get @s wq_epoch
clear @a[tag=wq.actor,limit=1] *[minecraft:custom_data~{wenfei:{tool:"menu"}}]
execute as @a[tag=wq.actor,limit=1] run function wenfei:input/give_category_menu with storage wenfei:io menu
execute as @a[tag=wq.actor,limit=1] run function wenfei:ui/show with storage wenfei:ui
