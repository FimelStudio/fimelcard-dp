# 原中文：["棋盘配色\n"]
data modify storage chess:settings board_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_001","fallback":"棋盘配色\n","color":"white","extra":[]}
# 原中文：["经典黑白"]
function chess:settings/choice {"key":"board","row":"board_row","value":0,"code":100,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_001","fallback":"经典黑白"}}
# 原中文：["清新绿"]
function chess:settings/choice {"key":"board","row":"board_row","value":1,"code":101,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_002","fallback":"清新绿"}}
# 原中文：["胡桃木"]
function chess:settings/choice {"key":"board","row":"board_row","value":2,"code":102,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_003","fallback":"胡桃木"}}
# 原中文：["海洋蓝"]
function chess:settings/choice {"key":"board","row":"board_row","value":3,"code":103,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_004","fallback":"海洋蓝"}}
# 原中文：["薰衣草紫"]
function chess:settings/choice {"key":"board","row":"board_row","value":4,"code":104,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_005","fallback":"薰衣草紫"}}
# 原中文：["棋子配色\n"]
data modify storage chess:settings palette_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_002","fallback":"棋子配色\n","color":"white","extra":[]}
# 原中文：["黑白"]
function chess:settings/choice {"key":"palette","row":"palette_row","value":0,"code":200,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_006","fallback":"黑白"}}
# 原中文：["木色"]
function chess:settings/choice {"key":"palette","row":"palette_row","value":1,"code":201,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_007","fallback":"木色"}}
# 原中文：["冰蓝"]
function chess:settings/choice {"key":"palette","row":"palette_row","value":2,"code":202,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_008","fallback":"冰蓝"}}
# 原中文：["翡翠玉"]
function chess:settings/choice {"key":"palette","row":"palette_row","value":3,"code":203,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_009","fallback":"翡翠玉"}}
# 原中文：["棋盘方向\n"]
data modify storage chess:settings orient_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_003","fallback":"棋盘方向\n","color":"white","extra":[]}
# 原中文：["南北向 · 白方南侧"]
function chess:settings/choice {"key":"orient","row":"orient_row","value":0,"code":300,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_010","fallback":"南北向 · 白方南侧"}}
# 原中文：["东西向 · 白方西侧"]
function chess:settings/choice {"key":"orient","row":"orient_row","value":1,"code":301,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_011","fallback":"东西向 · 白方西侧"}}
# 原中文：["黑白方分配\n"]
data modify storage chess:settings first_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_004","fallback":"黑白方分配\n","color":"white","extra":[]}
# 原中文：["按座位自行选边"]
function chess:settings/choice {"key":"first","row":"first_row","value":1,"code":401,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_012","fallback":"按座位自行选边"}}
# 原中文：["随机分配黑白"]
function chess:settings/choice {"key":"first","row":"first_row","value":0,"code":400,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_013","fallback":"随机分配黑白"}}
# 原中文：["每人计时\n"]
data modify storage chess:settings time_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_005","fallback":"每人计时\n","color":"white","extra":[]}
# 原中文：["无限制"]
function chess:settings/choice {"key":"time","row":"time_row","value":0,"code":500,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_014","fallback":"无限制"}}
# 原中文：["5分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":5,"code":505,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_015","fallback":"5分钟"}}
# 原中文：["10分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":10,"code":510,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_016","fallback":"10分钟"}}
# 原中文：["15分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":15,"code":515,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_017","fallback":"15分钟"}}
# 原中文：["20分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":20,"code":520,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_018","fallback":"20分钟"}}
# 原中文：["25分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":25,"code":525,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_019","fallback":"25分钟"}}
# 原中文：["30分钟"]
function chess:settings/choice {"key":"time","row":"time_row","value":30,"code":530,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_020","fallback":"30分钟"}}
# 原中文：["单人人机难度\n"]
data modify storage chess:settings level_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_006","fallback":"单人人机难度\n","color":"white","extra":[]}
# 原中文：["简单"]
function chess:settings/choice {"key":"level","row":"level_row","value":1,"code":601,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_021","fallback":"简单"}}
# 原中文：["普通"]
function chess:settings/choice {"key":"level","row":"level_row","value":2,"code":602,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_022","fallback":"普通"}}
# 原中文：["困难"]
function chess:settings/choice {"key":"level","row":"level_row","value":3,"code":603,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_023","fallback":"困难"}}
# 原中文：["可走格提示\n"]
data modify storage chess:settings hints_row set value {"translate":"fimel_card.game.12.chess.settings.root.text_007","fallback":"可走格提示\n","color":"white","extra":[]}
# 原中文：["关闭"]
function chess:settings/choice {"key":"hints","row":"hints_row","value":0,"code":700,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_024","fallback":"关闭"}}
# 原中文：["开启"]
function chess:settings/choice {"key":"hints","row":"hints_row","value":1,"code":701,"label":{"translate":"fimel_card.game.12.chess.settings.root.label_025","fallback":"开启"}}
function chess:settings/root_show with storage chess:settings
