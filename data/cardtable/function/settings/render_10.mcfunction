function doudizhu:game/init_table
execute unless score @s dd_max matches 1..32 run scoreboard players set @s dd_max 1
scoreboard players operation #setting_current ct_ctx = @s dd_max
# 原中文：["比赛局数："]
data modify storage cardtable:settings field1 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_001","fallback":"比赛局数：","color":"gray","extra":[]}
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
execute unless score @s dd_audio matches 0..1 run scoreboard players set @s dd_audio 1
scoreboard players operation #setting_current ct_ctx = @s dd_audio
# 原中文：["游戏音乐："]
data modify storage cardtable:settings field2 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_002","fallback":"游戏音乐：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 2000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["关闭"]
function cardtable:settings/choice {"field":2,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_019","fallback":"关闭"}}
# 原中文：["开启"]
function cardtable:settings/choice {"field":2,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_020","fallback":"开启"}}
execute unless score @s dd_classic_bid matches 0..2 run scoreboard players set @s dd_classic_bid 0
scoreboard players operation #setting_current ct_ctx = @s dd_classic_bid
execute if score @s dd_mode matches 1..2 run scoreboard players set #setting_current ct_ctx 0
# 原中文：["叫地主模式："]
data modify storage cardtable:settings field3 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_003","fallback":"叫地主模式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 3000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["叫分制"]
function cardtable:settings/choice {"field":3,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_001","fallback":"叫分制"}}
# 原中文：["叫抢制"]
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {"field":3,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_002","fallback":"叫抢制"}}
# 原中文：["手速制"]
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {"field":3,"value":2,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_003","fallback":"手速制"}}
# 原中文：[" [叫抢制] [手速制] "]
execute if score @s dd_mode matches 1..2 run data modify storage cardtable:settings field3.extra append value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_004","fallback":" [叫抢制] [手速制] ",color:"dark_gray"}
execute unless score @s dd_counts matches 0..1 run scoreboard players set @s dd_counts 1
scoreboard players operation #setting_current ct_ctx = @s dd_counts
# 原中文：["显示剩余牌数："]
data modify storage cardtable:settings field4 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_005","fallback":"显示剩余牌数：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 4000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["隐藏"]
function cardtable:settings/choice {"field":4,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_004","fallback":"隐藏"}}
# 原中文：["显示"]
function cardtable:settings/choice {"field":4,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_005","fallback":"显示"}}
execute unless score @s dd_counter matches 0..1 run scoreboard players set @s dd_counter 0
scoreboard players operation #setting_current ct_ctx = @s dd_counter
# 原中文：["记牌器："]
data modify storage cardtable:settings field5 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_006","fallback":"记牌器：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 5000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["关闭"]
function cardtable:settings/choice {"field":5,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_019","fallback":"关闭"}}
# 原中文：["开启"]
function cardtable:settings/choice {"field":5,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_020","fallback":"开启"}}
execute unless score @s dd_noshuffle matches 0..1 run scoreboard players set @s dd_noshuffle 0
scoreboard players operation #setting_current ct_ctx = @s dd_noshuffle
# 原中文：["洗牌模式："]
data modify storage cardtable:settings field6 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_007","fallback":"洗牌模式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 6000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["正常洗牌"]
function cardtable:settings/choice {"field":6,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_006","fallback":"正常洗牌"}}
# 原中文：["不洗牌（多炸弹）"]
function cardtable:settings/choice {"field":6,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_007","fallback":"不洗牌（多炸弹）"}}
execute unless score @s dd_scoring matches 0..1 run scoreboard players set @s dd_scoring 0
scoreboard players operation #setting_current ct_ctx = @s dd_scoring
# 原中文：["计分方式："]
data modify storage cardtable:settings field7 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_008","fallback":"计分方式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 7000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["分数制"]
function cardtable:settings/choice {"field":7,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_008","fallback":"分数制"}}
# 原中文：["赢副制"]
function cardtable:settings/choice {"field":7,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_009","fallback":"赢副制"}}
execute unless score @s dd_hide_score matches 0..1 run scoreboard players set @s dd_hide_score 0
scoreboard players operation #setting_current ct_ctx = @s dd_hide_score
# 原中文：["8人4v4比分："]
data modify storage cardtable:settings field8 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_009","fallback":"8人4v4比分：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 8000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["公开比分"]
execute if score @s dd_mode matches 2 if score @s ct_capacity matches 8 run function cardtable:settings/choice {"field":8,"value":0,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_010","fallback":"公开比分"}}
# 原中文：["隐藏比分并预测"]
execute if score @s dd_mode matches 2 if score @s ct_capacity matches 8 if score @s dd_scoring matches 0 run function cardtable:settings/choice {"field":8,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_011","fallback":"隐藏比分并预测"}}
# 原中文：["隐藏比分"]
execute if score @s dd_mode matches 2 if score @s ct_capacity matches 8 if score @s dd_scoring matches 1 run function cardtable:settings/choice {"field":8,"value":1,"label":{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_012","fallback":"隐藏比分"}}
# 原中文：[" 赢副制不预测"]
execute if score @s dd_mode matches 2 if score @s ct_capacity matches 8 if score @s dd_scoring matches 1 run data modify storage cardtable:settings field8.extra append value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_010","fallback":" 赢副制不预测",color:"dark_gray"}
# 原中文：[" 仅4v4可设置"]
execute unless score @s dd_mode matches 2 run data modify storage cardtable:settings field8.extra append value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_011","fallback":" 仅4v4可设置",color:"dark_gray"}
# 原中文：[" 仅八座桌可设置"]
execute if score @s dd_mode matches 2 unless score @s ct_capacity matches 8 run data modify storage cardtable:settings field8.extra append value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_012","fallback":" 仅八座桌可设置",color:"dark_gray"}
scoreboard players operation #setting_current ct_ctx = @s dd_mode
# 原中文：["游戏模式："]
data modify storage cardtable:settings field9 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_013","fallback":"游戏模式：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 9000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["经典模式"]
function cardtable:settings/choice {field:9,value:0,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_013","fallback":"经典模式"}}
# 原中文：["2v2"]
function cardtable:settings/choice {field:9,value:1,label:{"text":"2v2"}}
# 原中文：["4v4"]
execute if score @s ct_capacity matches 8 run function cardtable:settings/choice {field:9,value:2,label:{"text":"4v4"}}
# 原中文：[" [4v4 · 仅八座桌]"]
execute unless score @s ct_capacity matches 8 run data modify storage cardtable:settings field9.extra append value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_014","fallback":" [4v4 · 仅八座桌]",color:"dark_gray"}
scoreboard players operation #setting_current ct_ctx = @s dd_turn_limit
# 原中文：["每步操作时限："]
data modify storage cardtable:settings field10 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_015","fallback":"每步操作时限：","color":"gray","extra":[]}
scoreboard players set #setting_fieldbase ct_ctx 10000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["无限制"]
function cardtable:settings/choice {field:10,value:0,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_014","fallback":"无限制"}}
# 原中文：["30秒"]
function cardtable:settings/choice {field:10,value:30,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_015","fallback":"30秒"}}
# 原中文：["60秒"]
function cardtable:settings/choice {field:10,value:60,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_016","fallback":"60秒"}}
# 原中文：["90秒"]
function cardtable:settings/choice {field:10,value:90,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_017","fallback":"90秒"}}
# 原中文：["120秒"]
function cardtable:settings/choice {field:10,value:120,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_018","fallback":"120秒"}}
execute unless score @s dd_fastpass matches 0..1 run scoreboard players set @s dd_fastpass 1
scoreboard players operation #setting_current ct_ctx = @s dd_fastpass
# 原中文：["要不起时5秒自动过牌："]
data modify storage cardtable:settings field11 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_016","fallback":"要不起时5秒自动过牌：",color:"gray",extra:[]}
scoreboard players set #setting_fieldbase ct_ctx 11000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["开启"]
function cardtable:settings/choice {field:11,value:1,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_020","fallback":"开启"}}
# 原中文：["关闭"]
function cardtable:settings/choice {field:11,value:0,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.label_019","fallback":"关闭"}}
execute unless score @s dd_double matches 0..1 run scoreboard players set @s dd_double 0
scoreboard players operation #setting_current ct_ctx = @s dd_double
# 原中文：["出牌前加倍（10秒）："]
data modify storage cardtable:settings field12 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_017","fallback":"出牌前加倍（10秒）：",color:"gray",extra:[]}
scoreboard players set #setting_fieldbase ct_ctx 12000
scoreboard players operation #setting_fieldbase ct_ctx += #setting_base ct_ctx
# 原中文：["关闭"]
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {field:12,value:0,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_018","fallback":"关闭"}}
# 原中文：["开启"]
execute if score @s dd_mode matches 0 run function cardtable:settings/choice {field:12,value:1,label:{"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_019","fallback":"开启"}}
# 原中文：["出牌前加倍：仅标准3人模式可选"]
execute unless score @s dd_mode matches 0 run data modify storage cardtable:settings field12 set value {"translate":"fimel_card.game.10.doudizhu.table.settings.render_10.text_020","fallback":"出牌前加倍：仅标准3人模式可选",color:"dark_gray"}
function cardtable:settings/show_10 with storage cardtable:settings
