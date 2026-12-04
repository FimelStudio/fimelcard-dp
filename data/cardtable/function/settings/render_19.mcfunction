execute unless score @s it_mode matches 0..1 run scoreboard players set @s it_mode 0
scoreboard players operation #setting_current ct_ctx = @s it_mode
# 原中文：["玩法模式："]
data modify storage cardtable:settings field1 set value {"translate":"fimel_card.game.19.ito.table.settings.render_19.text_001","fallback":"玩法模式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 1000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["蛛丝 · 合作闯关"]
function cardtable:settings/choice {"field":1,"value":0,"label":{"translate":"fimel_card.game.19.ito.table.settings.render_19.label_001","fallback":"蛛丝 · 合作闯关"}}
# 原中文：["红线 · 配对抢分"]
function cardtable:settings/choice {"field":1,"value":1,"label":{"translate":"fimel_card.game.19.ito.table.settings.render_19.label_002","fallback":"红线 · 配对抢分"}}
execute unless score @s it_input matches 0..1 run scoreboard players set @s it_input 0
scoreboard players operation #setting_current ct_ctx = @s it_input
# 原中文：["答案输入方式："]
data modify storage cardtable:settings field2 set value {"translate":"fimel_card.game.19.ito.table.settings.render_19.text_002","fallback":"答案输入方式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 2000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["书本"]
function cardtable:settings/choice {"field":2,"value":0,"label":{"translate":"fimel_card.game.19.ito.table.settings.render_19.label_003","fallback":"书本"}}
# 原中文：["对话框（提交需 OP）"]
function cardtable:settings/choice {"field":2,"value":1,"label":{"translate":"fimel_card.game.19.ito.table.settings.render_19.label_004","fallback":"对话框（提交需 OP）"}}
function cardtable:settings/show_19 with storage cardtable:settings
