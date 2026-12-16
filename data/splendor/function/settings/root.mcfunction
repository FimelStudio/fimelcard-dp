# 原中文：["行动顺序："]
data modify storage splendor:settings first_row set value {"translate":"fimel_card.game.22.splendor.settings.root.text_001","fallback":"行动顺序：","color":"gray","extra":[]}
# 原中文：["按座位"]
function splendor:settings/choice {"key":"first","value":0,"code":100,"label":{"translate":"fimel_card.game.22.splendor.settings.root.label_001","fallback":"按座位"}}
# 原中文：["随机"]
function splendor:settings/choice {"key":"first","value":1,"code":101,"label":{"translate":"fimel_card.game.22.splendor.settings.root.label_002","fallback":"随机"}}
# 原中文：["背景音乐："]
data modify storage splendor:settings music_row set value {"translate":"fimel_card.game.22.splendor.settings.root.text_002","fallback":"背景音乐：","color":"gray","extra":[]}
# 原中文：["关闭"]
function splendor:settings/choice {"key":"music","value":0,"code":200,"label":{"translate":"fimel_card.game.22.splendor.settings.root.label_003","fallback":"关闭"}}
# 原中文：["开启"]
function splendor:settings/choice {"key":"music","value":1,"code":201,"label":{"translate":"fimel_card.game.22.splendor.settings.root.label_004","fallback":"开启"}}
function splendor:settings/root_show with storage splendor:settings
