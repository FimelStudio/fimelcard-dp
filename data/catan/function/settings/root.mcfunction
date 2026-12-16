# 原中文：["岛屿布局\n"]
data modify storage catan:settings layout_row set value {"translate":"fimel_card.game.21.catan.settings.root.text_001","fallback":"岛屿布局\n","color":"white","extra":[]}
# 原中文：["推荐布局"]
function catan:settings/choice {"key":"layout","value":0,"code":100,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_001","fallback":"推荐布局"}}
# 原中文：["随机布局"]
function catan:settings/choice {"key":"layout","value":1,"code":101,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_002","fallback":"随机布局"}}
# 原中文：["棋盘方向\n"]
data modify storage catan:settings orient_row set value {"translate":"fimel_card.game.21.catan.settings.root.text_002","fallback":"棋盘方向\n","color":"white","extra":[]}
# 原中文：["默认方向"]
function catan:settings/choice {"key":"orient","value":0,"code":200,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_003","fallback":"默认方向"}}
# 原中文：["旋转 90°"]
function catan:settings/choice {"key":"orient","value":1,"code":201,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_004","fallback":"旋转 90°"}}
# 原中文：["首位行动\n"]
data modify storage catan:settings first_row set value {"translate":"fimel_card.game.21.catan.settings.root.text_003","fallback":"首位行动\n","color":"white","extra":[]}
# 原中文：["随机"]
function catan:settings/choice {"key":"first","value":0,"code":300,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_005","fallback":"随机"}}
# 原中文：["按座位"]
function catan:settings/choice {"key":"first","value":1,"code":301,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_006","fallback":"按座位"}}
# 原中文：["背景音乐\n"]
data modify storage catan:settings music_row set value {"translate":"fimel_card.game.21.catan.settings.root.text_004","fallback":"背景音乐\n","color":"white","extra":[]}
# 原中文：["关闭"]
function catan:settings/choice {"key":"music","value":0,"code":400,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_007","fallback":"关闭"}}
# 原中文：["开启"]
function catan:settings/choice {"key":"music","value":1,"code":401,"label":{"translate":"fimel_card.game.21.catan.settings.root.label_008","fallback":"开启"}}
function catan:settings/root_show with storage catan:settings
