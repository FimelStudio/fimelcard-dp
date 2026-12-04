# 原中文：["首轮先手\n"]
data modify storage love_letter:settings first_row set value {"translate":"fimel_card.game.17.love_letter.settings.root.text_001","fallback":"首轮先手\n","color":"white","extra":[]}
# 原中文：["随机"]
function love_letter:settings/choice {"key":"first","value":0,"code":1000,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_001","fallback":"随机"}}
# 原中文：["最小座号"]
function love_letter:settings/choice {"key":"first","value":1,"code":1001,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_002","fallback":"最小座号"}}
# 原中文：["获胜好感标记\n"]
data modify storage love_letter:settings goal_row set value {"translate":"fimel_card.game.17.love_letter.settings.root.text_002","fallback":"获胜好感标记\n","color":"white","extra":[]}
# 原中文：["自动"]
function love_letter:settings/choice {"key":"goal","value":0,"code":2000,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_003","fallback":"自动"}}
# 原中文：["1"]
function love_letter:settings/choice {"key":"goal","value":1,"code":2001,"label":{"text":"1"}}
# 原中文：["2"]
function love_letter:settings/choice {"key":"goal","value":2,"code":2002,"label":{"text":"2"}}
# 原中文：["3"]
function love_letter:settings/choice {"key":"goal","value":3,"code":2003,"label":{"text":"3"}}
# 原中文：["4"]
function love_letter:settings/choice {"key":"goal","value":4,"code":2004,"label":{"text":"4"}}
# 原中文：["5"]
function love_letter:settings/choice {"key":"goal","value":5,"code":2005,"label":{"text":"5"}}
# 原中文：["6"]
function love_letter:settings/choice {"key":"goal","value":6,"code":2006,"label":{"text":"6"}}
# 原中文：["7"]
function love_letter:settings/choice {"key":"goal","value":7,"code":2007,"label":{"text":"7"}}
# 原中文：["8"]
function love_letter:settings/choice {"key":"goal","value":8,"code":2008,"label":{"text":"8"}}
# 原中文：["9"]
function love_letter:settings/choice {"key":"goal","value":9,"code":2009,"label":{"text":"9"}}
# 原中文：["10"]
function love_letter:settings/choice {"key":"goal","value":10,"code":2010,"label":{"text":"10"}}
# 原中文：["公开弃牌文字提示\n"]
data modify storage love_letter:settings discards_row set value {"translate":"fimel_card.game.17.love_letter.settings.root.text_003","fallback":"公开弃牌文字提示\n","color":"white","extra":[]}
# 原中文：["开启"]
function love_letter:settings/choice {"key":"discards","value":1,"code":3001,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_004","fallback":"开启"}}
# 原中文：["关闭"]
function love_letter:settings/choice {"key":"discards","value":0,"code":3000,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_005","fallback":"关闭"}}
# 原中文：["每步操作时限\n"]
data modify storage love_letter:settings time_row set value {"translate":"fimel_card.game.17.love_letter.settings.root.text_004","fallback":"每步操作时限\n","color":"white","extra":[]}
# 原中文：["无限制"]
function love_letter:settings/choice {"key":"time","value":0,"code":4000,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_006","fallback":"无限制"}}
# 原中文：["30秒"]
function love_letter:settings/choice {"key":"time","value":30,"code":4030,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_007","fallback":"30秒"}}
# 原中文：["60秒"]
function love_letter:settings/choice {"key":"time","value":60,"code":4060,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_008","fallback":"60秒"}}
# 原中文：["90秒"]
function love_letter:settings/choice {"key":"time","value":90,"code":4090,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_009","fallback":"90秒"}}
# 原中文：["120秒"]
function love_letter:settings/choice {"key":"time","value":120,"code":4120,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_010","fallback":"120秒"}}
# 原中文：["指定玩家方式\n"]
data modify storage love_letter:settings targeting_row set value {"translate":"fimel_card.game.17.love_letter.settings.root.text_005","fallback":"指定玩家方式\n","color":"white","extra":[]}
# 原中文：["朝向选择（保留3秒）"]
function love_letter:settings/choice {"key":"targeting","value":0,"code":5000,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_011","fallback":"朝向选择（保留3秒）"}}
# 原中文：["头颅精准选择"]
function love_letter:settings/choice {"key":"targeting","value":1,"code":5001,"label":{"translate":"fimel_card.game.17.love_letter.settings.root.label_012","fallback":"头颅精准选择"}}
function love_letter:settings/show with storage love_letter:settings
