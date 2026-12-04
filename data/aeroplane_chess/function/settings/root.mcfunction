# 原中文：["起飞点数\n"]
data modify storage aeroplane_chess:settings takeoff_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_001","fallback":"起飞点数\n","color":"white","extra":[]}
# 原中文：["6点"]
function aeroplane_chess:settings/choice {"key":"takeoff","value":0,"code":100,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_001","fallback":"6点"}}
# 原中文：["5～6点"]
function aeroplane_chess:settings/choice {"key":"takeoff","value":1,"code":101,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_002","fallback":"5～6点"}}
# 原中文：["任意点数"]
function aeroplane_chess:settings/choice {"key":"takeoff","value":2,"code":102,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_003","fallback":"任意点数"}}
# 原中文：["六点追加投骰\n"]
data modify storage aeroplane_chess:settings extra_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_002","fallback":"六点追加投骰\n","color":"white","extra":[]}
# 原中文：["关闭"]
function aeroplane_chess:settings/choice {"key":"extra","value":0,"code":200,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_004","fallback":"关闭"}}
# 原中文：["开启"]
function aeroplane_chess:settings/choice {"key":"extra","value":1,"code":201,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_005","fallback":"开启"}}
# 原中文：["连续三个六\n"]
data modify storage aeroplane_chess:settings triple_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_003","fallback":"连续三个六\n","color":"white","extra":[]}
# 原中文：["无处罚"]
function aeroplane_chess:settings/choice {"key":"triple","value":0,"code":300,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_006","fallback":"无处罚"}}
# 原中文：["第三次失效并结束回合"]
function aeroplane_chess:settings/choice {"key":"triple","value":1,"code":301,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_007","fallback":"第三次失效并结束回合"}}
# 原中文：["同色跳格\n"]
data modify storage aeroplane_chess:settings jump_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_004","fallback":"同色跳格\n","color":"white","extra":[]}
# 原中文：["关闭"]
function aeroplane_chess:settings/choice {"key":"jump","value":0,"code":400,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_004","fallback":"关闭"}}
# 原中文：["开启"]
function aeroplane_chess:settings/choice {"key":"jump","value":1,"code":401,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_005","fallback":"开启"}}
# 原中文：["航线飞跃\n"]
data modify storage aeroplane_chess:settings fly_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_005","fallback":"航线飞跃\n","color":"white","extra":[]}
# 原中文：["关闭"]
function aeroplane_chess:settings/choice {"key":"fly","value":0,"code":500,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_004","fallback":"关闭"}}
# 原中文：["开启"]
function aeroplane_chess:settings/choice {"key":"fly","value":1,"code":501,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_005","fallback":"开启"}}
# 原中文：["终点超出\n"]
data modify storage aeroplane_chess:settings finish_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_006","fallback":"终点超出\n","color":"white","extra":[]}
# 原中文：["反弹"]
function aeroplane_chess:settings/choice {"key":"finish","value":0,"code":600,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_008","fallback":"反弹"}}
# 原中文：["无法移动"]
function aeroplane_chess:settings/choice {"key":"finish","value":1,"code":601,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_009","fallback":"无法移动"}}
# 原中文：["棋盘方向\n"]
data modify storage aeroplane_chess:settings orient_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_007","fallback":"棋盘方向\n","color":"white","extra":[]}
# 原中文：["红方南侧"]
function aeroplane_chess:settings/choice {"key":"orient","value":0,"code":800,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_010","fallback":"红方南侧"}}
# 原中文：["红方西侧"]
function aeroplane_chess:settings/choice {"key":"orient","value":1,"code":801,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_011","fallback":"红方西侧"}}
# 原中文：["首位行动\n"]
data modify storage aeroplane_chess:settings first_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_008","fallback":"首位行动\n","color":"white","extra":[]}
# 原中文：["随机"]
function aeroplane_chess:settings/choice {"key":"first","value":0,"code":900,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_012","fallback":"随机"}}
# 原中文：["红"]
function aeroplane_chess:settings/choice {"key":"first","value":1,"code":901,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_013","fallback":"红"}}
# 原中文：["蓝"]
function aeroplane_chess:settings/choice {"key":"first","value":2,"code":902,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_014","fallback":"蓝"}}
# 原中文：["绿"]
function aeroplane_chess:settings/choice {"key":"first","value":3,"code":903,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_015","fallback":"绿"}}
# 原中文：["黄"]
function aeroplane_chess:settings/choice {"key":"first","value":4,"code":904,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_016","fallback":"黄"}}
# 原中文：["动画速度\n"]
data modify storage aeroplane_chess:settings speed_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_009","fallback":"动画速度\n","color":"white","extra":[]}
# 原中文：["标准"]
function aeroplane_chess:settings/choice {"key":"speed","value":0,"code":1000,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_017","fallback":"标准"}}
# 原中文：["快速"]
function aeroplane_chess:settings/choice {"key":"speed","value":1,"code":1001,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_018","fallback":"快速"}}
# 原中文：["可移动飞机提示\n"]
data modify storage aeroplane_chess:settings hints_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_010","fallback":"可移动飞机提示\n","color":"white","extra":[]}
# 原中文：["关闭"]
function aeroplane_chess:settings/choice {"key":"hints","value":0,"code":1100,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_004","fallback":"关闭"}}
# 原中文：["开启"]
function aeroplane_chess:settings/choice {"key":"hints","value":1,"code":1101,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_005","fallback":"开启"}}
# 原中文：["电脑补位\n"]
data modify storage aeroplane_chess:settings fill_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_011","fallback":"电脑补位\n","color":"white","extra":[]}
# 原中文：["关闭"]
function aeroplane_chess:settings/choice {"key":"fill","value":2,"code":1202,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_004","fallback":"关闭"}}
# 原中文：["单人补一位"]
function aeroplane_chess:settings/choice {"key":"fill","value":0,"code":1200,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_019","fallback":"单人补一位"}}
# 原中文：["补满四方"]
function aeroplane_chess:settings/choice {"key":"fill","value":1,"code":1201,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_020","fallback":"补满四方"}}
# 原中文：["结束方式\n"]
data modify storage aeroplane_chess:settings ranking_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_012","fallback":"结束方式\n","color":"white","extra":[]}
# 原中文：["首名产生即结束"]
function aeroplane_chess:settings/choice {"key":"ranking","value":0,"code":1300,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_021","fallback":"首名产生即结束"}}
# 原中文：["继续排名"]
function aeroplane_chess:settings/choice {"key":"ranking","value":1,"code":1301,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_022","fallback":"继续排名"}}
# 原中文：["玩家颜色\n"]
data modify storage aeroplane_chess:settings assign_row set value {"translate":"fimel_card.game.15.aeroplane_chess.settings.root.text_013","fallback":"玩家颜色\n","color":"white","extra":[]}
# 原中文：["按座位选色"]
function aeroplane_chess:settings/choice {"key":"assign","value":0,"code":1400,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_023","fallback":"按座位选色"}}
# 原中文：["随机分配"]
function aeroplane_chess:settings/choice {"key":"assign","value":1,"code":1401,"label":{"translate":"fimel_card.game.15.aeroplane_chess.settings.root.label_024","fallback":"随机分配"}}
function aeroplane_chess:settings/root_show with storage aeroplane_chess:settings
