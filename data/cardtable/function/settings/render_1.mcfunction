execute unless score @s fc_max matches 1..999 run scoreboard players set @s fc_max 5
scoreboard players operation #setting_current ct_ctx = @s fc_max
# 原中文：["比赛小局数："]
data modify storage cardtable:settings field1 set value {"translate":"fimel_card.game.01.fast_card.table.settings.render_1.text_001","fallback":"比赛小局数：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 1000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
data modify storage cardtable:settings field set value 1
execute store result storage cardtable:settings current int 1 run scoreboard players get #setting_current ct_ctx
scoreboard players set #setting_low ct_ctx 1
scoreboard players set #setting_high ct_ctx 999
# 原中文：["−10"]
function cardtable:settings/numeric_choice {field:1,delta:-10,label:{"text":"−10"}}
# 原中文：["−1"]
function cardtable:settings/numeric_choice {field:1,delta:-1,label:{"text":"−1"}}
function cardtable:settings/current with storage cardtable:settings
# 原中文：["+1"]
function cardtable:settings/numeric_choice {field:1,delta:1,label:{"text":"+1"}}
# 原中文：["+10"]
function cardtable:settings/numeric_choice {field:1,delta:10,label:{"text":"+10"}}
execute unless score @s fc_rule matches 0..1 run scoreboard players set @s fc_rule 0
scoreboard players operation #setting_current ct_ctx = @s fc_rule
# 原中文：["无效抢按立即判负："]
data modify storage cardtable:settings field2 set value {"translate":"fimel_card.game.01.fast_card.table.settings.render_1.text_002","fallback":"无效抢按立即判负：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 2000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["关闭"]
function cardtable:settings/choice {"field":2,"value":0,"label":{"translate":"fimel_card.game.01.fast_card.table.settings.render_1.label_002","fallback":"关闭"}}
# 原中文：["开启"]
function cardtable:settings/choice {"field":2,"value":1,"label":{"translate":"fimel_card.game.01.fast_card.table.settings.render_1.label_001","fallback":"开启"}}
function cardtable:settings/show_1 with storage cardtable:settings
