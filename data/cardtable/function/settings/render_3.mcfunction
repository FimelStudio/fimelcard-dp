execute unless score @s hb_clue_max matches 1..32 run scoreboard players set @s hb_clue_max 8
scoreboard players operation #setting_current ct_ctx = @s hb_clue_max
# 原中文：["提示标记上限："]
data modify storage cardtable:settings field1 set value {"translate":"fimel_card.game.03.hanabi.table.settings.render_3.text_001","fallback":"提示标记上限：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 1000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
data modify storage cardtable:settings field set value 1
execute store result storage cardtable:settings current int 1 run scoreboard players get #setting_current ct_ctx
scoreboard players set #setting_low ct_ctx 1
scoreboard players set #setting_high ct_ctx 32
# 原中文：["−10"]
function cardtable:settings/numeric_choice {field:1,delta:-10,label:{"text":"−10"}}
# 原中文：["−1"]
function cardtable:settings/numeric_choice {field:1,delta:-1,label:{"text":"−1"}}
function cardtable:settings/current with storage cardtable:settings
# 原中文：["+1"]
function cardtable:settings/numeric_choice {field:1,delta:1,label:{"text":"+1"}}
# 原中文：["+10"]
function cardtable:settings/numeric_choice {field:1,delta:10,label:{"text":"+10"}}
execute unless score @s hb_strike_max matches 1..9 run scoreboard players set @s hb_strike_max 3
scoreboard players operation #setting_current ct_ctx = @s hb_strike_max
# 原中文：["允许失误次数："]
data modify storage cardtable:settings field2 set value {"translate":"fimel_card.game.03.hanabi.table.settings.render_3.text_002","fallback":"允许失误次数：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 2000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
data modify storage cardtable:settings field set value 2
execute store result storage cardtable:settings current int 1 run scoreboard players get #setting_current ct_ctx
scoreboard players set #setting_low ct_ctx 1
scoreboard players set #setting_high ct_ctx 9
# 原中文：["−1"]
function cardtable:settings/numeric_choice {field:2,delta:-1,label:{"text":"−1"}}
function cardtable:settings/current with storage cardtable:settings
# 原中文：["+1"]
function cardtable:settings/numeric_choice {field:2,delta:1,label:{"text":"+1"}}
execute unless score @s hb_storm matches 0..1 run scoreboard players set @s hb_storm 0
scoreboard players operation #setting_current ct_ctx = @s hb_storm
# 原中文：["彩色风暴扩展："]
data modify storage cardtable:settings field3 set value {"translate":"fimel_card.game.03.hanabi.table.settings.render_3.text_003","fallback":"彩色风暴扩展：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 3000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["关闭"]
function cardtable:settings/choice {"field":3,"value":0,"label":{"translate":"fimel_card.game.03.hanabi.table.settings.render_3.label_001","fallback":"关闭"}}
# 原中文：["开启"]
function cardtable:settings/choice {"field":3,"value":1,"label":{"translate":"fimel_card.game.03.hanabi.table.settings.render_3.label_002","fallback":"开启"}}
function cardtable:settings/show_3 with storage cardtable:settings
