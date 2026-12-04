# 原中文：["搭档分配\n"]
data modify storage guandan:settings pair_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_001","fallback":"搭档分配\n","color":"white","extra":[]}
# 原中文：["按座位自选"]
function guandan:settings/choice {"key":"pair","value":0,"code":1000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_001","fallback":"按座位自选"}}
# 原中文：["随机分队"]
function guandan:settings/choice {"key":"pair","value":1,"code":1001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_002","fallback":"随机分队"}}
# 原中文：["起始级牌\n"]
data modify storage guandan:settings startlevel_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_002","fallback":"起始级牌\n","color":"white","extra":[]}
# 原中文：["2"]
function guandan:settings/choice {"key":"startlevel","value":2,"code":2002,"label":{"text":"2"}}
# 原中文：["3"]
function guandan:settings/choice {"key":"startlevel","value":3,"code":2003,"label":{"text":"3"}}
# 原中文：["4"]
function guandan:settings/choice {"key":"startlevel","value":4,"code":2004,"label":{"text":"4"}}
# 原中文：["5"]
function guandan:settings/choice {"key":"startlevel","value":5,"code":2005,"label":{"text":"5"}}
# 原中文：["6"]
function guandan:settings/choice {"key":"startlevel","value":6,"code":2006,"label":{"text":"6"}}
# 原中文：["7"]
function guandan:settings/choice {"key":"startlevel","value":7,"code":2007,"label":{"text":"7"}}
# 原中文：["8"]
function guandan:settings/choice {"key":"startlevel","value":8,"code":2008,"label":{"text":"8"}}
# 原中文：["9"]
function guandan:settings/choice {"key":"startlevel","value":9,"code":2009,"label":{"text":"9"}}
# 原中文：["10"]
function guandan:settings/choice {"key":"startlevel","value":10,"code":2010,"label":{"text":"10"}}
# 原中文：["J"]
function guandan:settings/choice {"key":"startlevel","value":11,"code":2011,"label":{"text":"J"}}
# 原中文：["Q"]
function guandan:settings/choice {"key":"startlevel","value":12,"code":2012,"label":{"text":"Q"}}
# 原中文：["K"]
function guandan:settings/choice {"key":"startlevel","value":13,"code":2013,"label":{"text":"K"}}
# 原中文：["A"]
function guandan:settings/choice {"key":"startlevel","value":14,"code":2014,"label":{"text":"A"}}
# 原中文：["比赛模式\n"]
data modify storage guandan:settings mode_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_003","fallback":"比赛模式\n","color":"white","extra":[]}
# 原中文：["完整升级赛"]
function guandan:settings/choice {"key":"mode","value":0,"code":3000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_003","fallback":"完整升级赛"}}
# 原中文：["固定副数"]
function guandan:settings/choice {"key":"mode","value":1,"code":3001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_004","fallback":"固定副数"}}
# 原中文：["固定副数\n"]
data modify storage guandan:settings rounds_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_004","fallback":"固定副数\n","color":"white","extra":[]}
# 原中文：["1副"]
function guandan:settings/choice {"key":"rounds","value":1,"code":4001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_005","fallback":"1副"}}
# 原中文：["2副"]
function guandan:settings/choice {"key":"rounds","value":2,"code":4002,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_006","fallback":"2副"}}
# 原中文：["3副"]
function guandan:settings/choice {"key":"rounds","value":3,"code":4003,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_007","fallback":"3副"}}
# 原中文：["5副"]
function guandan:settings/choice {"key":"rounds","value":5,"code":4005,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_008","fallback":"5副"}}
# 原中文：["8副"]
function guandan:settings/choice {"key":"rounds","value":8,"code":4008,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_009","fallback":"8副"}}
# 原中文：["10副"]
function guandan:settings/choice {"key":"rounds","value":10,"code":4010,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_010","fallback":"10副"}}
# 原中文：["16副"]
function guandan:settings/choice {"key":"rounds","value":16,"code":4016,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_011","fallback":"16副"}}
# 原中文：["32副"]
function guandan:settings/choice {"key":"rounds","value":32,"code":4032,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_012","fallback":"32副"}}
# 原中文：["显示其他玩家余牌数\n"]
data modify storage guandan:settings show_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_005","fallback":"显示其他玩家余牌数\n","color":"white","extra":[]}
# 原中文：["开启"]
function guandan:settings/choice {"key":"show","value":1,"code":5001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_013","fallback":"开启"}}
# 原中文：["关闭"]
function guandan:settings/choice {"key":"show","value":0,"code":5000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_014","fallback":"关闭"}}
# 原中文：["每步操作时限\n"]
data modify storage guandan:settings limit_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_006","fallback":"每步操作时限\n","color":"white","extra":[]}
# 原中文：["无限制"]
function guandan:settings/choice {"key":"limit","value":0,"code":6000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_015","fallback":"无限制"}}
# 原中文：["30秒"]
function guandan:settings/choice {"key":"limit","value":30,"code":6030,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_016","fallback":"30秒"}}
# 原中文：["60秒"]
function guandan:settings/choice {"key":"limit","value":60,"code":6060,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_017","fallback":"60秒"}}
# 原中文：["90秒"]
function guandan:settings/choice {"key":"limit","value":90,"code":6090,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_018","fallback":"90秒"}}
# 原中文：["120秒"]
function guandan:settings/choice {"key":"limit","value":120,"code":6120,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_019","fallback":"120秒"}}
# 原中文：["游戏音乐\n"]
data modify storage guandan:settings audio_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_007","fallback":"游戏音乐\n","color":"white","extra":[]}
# 原中文：["开启"]
function guandan:settings/choice {"key":"audio","value":1,"code":7001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_013","fallback":"开启"}}
# 原中文：["关闭"]
function guandan:settings/choice {"key":"audio","value":0,"code":7000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_014","fallback":"关闭"}}
# 原中文：["要不起时5秒自动过牌\n"]
data modify storage guandan:settings fastpass_row set value {"translate":"fimel_card.game.18.guandan.settings.root.text_008","fallback":"要不起时5秒自动过牌\n","color":"white","extra":[]}
# 原中文：["开启"]
function guandan:settings/choice {"key":"fastpass","value":1,"code":8001,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_013","fallback":"开启"}}
# 原中文：["关闭"]
function guandan:settings/choice {"key":"fastpass","value":0,"code":8000,"label":{"translate":"fimel_card.game.18.guandan.settings.root.label_014","fallback":"关闭"}}
function guandan:settings/show with storage guandan:settings
