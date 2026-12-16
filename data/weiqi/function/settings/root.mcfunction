# 原中文：["棋盘大小\n"]
data modify storage weiqi:settings size_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_001","fallback":"棋盘大小\n","color":"white","extra":[]}
# 原中文：["13×13"]
function weiqi:settings/choice {"key":"size","row":"size_row","value":13,"code":113,"label":{"text":"13×13"}}
# 原中文：["15×15"]
function weiqi:settings/choice {"key":"size","row":"size_row","value":15,"code":115,"label":{"text":"15×15"}}
# 原中文：["19×19"]
function weiqi:settings/choice {"key":"size","row":"size_row","value":19,"code":119,"label":{"text":"19×19"}}
# 原中文：["棋盘配色\n"]
data modify storage weiqi:settings board_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_002","fallback":"棋盘配色\n","color":"white","extra":[]}
# 原中文：["经典"]
function weiqi:settings/choice {"key":"board","row":"board_row","value":0,"code":200,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_001","fallback":"经典"}}
# 原中文：["木色"]
function weiqi:settings/choice {"key":"board","row":"board_row","value":1,"code":201,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_002","fallback":"木色"}}
# 原中文：["棋盘方向\n"]
data modify storage weiqi:settings orient_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_003","fallback":"棋盘方向\n","color":"white","extra":[]}
# 原中文：["黑方南侧"]
function weiqi:settings/choice {"key":"orient","row":"orient_row","value":0,"code":300,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_003","fallback":"黑方南侧"}}
# 原中文：["黑方西侧"]
function weiqi:settings/choice {"key":"orient","row":"orient_row","value":1,"code":301,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_004","fallback":"黑方西侧"}}
# 原中文：["黑白方分配\n"]
data modify storage weiqi:settings first_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_004","fallback":"黑白方分配\n","color":"white","extra":[]}
# 原中文：["按座位自行选边"]
function weiqi:settings/choice {"key":"first","row":"first_row","value":1,"code":401,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_005","fallback":"按座位自行选边"}}
# 原中文：["随机分配"]
function weiqi:settings/choice {"key":"first","row":"first_row","value":0,"code":400,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_006","fallback":"随机分配"}}
# 原中文：["每人计时\n"]
data modify storage weiqi:settings time_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_005","fallback":"每人计时\n","color":"white","extra":[]}
# 原中文：["无限制"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":0,"code":500,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_007","fallback":"无限制"}}
# 原中文：["5分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":5,"code":505,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_008","fallback":"5分钟"}}
# 原中文：["10分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":10,"code":510,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_009","fallback":"10分钟"}}
# 原中文：["15分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":15,"code":515,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_010","fallback":"15分钟"}}
# 原中文：["20分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":20,"code":520,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_011","fallback":"20分钟"}}
# 原中文：["25分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":25,"code":525,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_012","fallback":"25分钟"}}
# 原中文：["30分钟"]
function weiqi:settings/choice {"key":"time","row":"time_row","value":30,"code":530,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_013","fallback":"30分钟"}}
# 原中文：["白方贴目\n"]
data modify storage weiqi:settings komi_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_006","fallback":"白方贴目\n","color":"white","extra":[]}
# 原中文：["不贴目"]
function weiqi:settings/choice {"key":"komi","row":"komi_row","value":0,"code":600,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_014","fallback":"不贴目"}}
# 原中文：["5½目"]
function weiqi:settings/choice {"key":"komi","row":"komi_row","value":11,"code":611,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_015","fallback":"5½目"}}
# 原中文：["6½目"]
function weiqi:settings/choice {"key":"komi","row":"komi_row","value":13,"code":613,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_016","fallback":"6½目"}}
# 原中文：["7½目"]
function weiqi:settings/choice {"key":"komi","row":"komi_row","value":15,"code":615,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_017","fallback":"7½目"}}
# 原中文：["8½目"]
function weiqi:settings/choice {"key":"komi","row":"komi_row","value":17,"code":617,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_018","fallback":"8½目"}}
# 原中文：["单人人机难度\n"]
data modify storage weiqi:settings level_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_007","fallback":"单人人机难度\n","color":"white","extra":[]}
# 原中文：["简单"]
function weiqi:settings/choice {"key":"level","row":"level_row","value":1,"code":701,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_019","fallback":"简单"}}
# 原中文：["普通"]
function weiqi:settings/choice {"key":"level","row":"level_row","value":2,"code":702,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_020","fallback":"普通"}}
# 原中文：["困难"]
function weiqi:settings/choice {"key":"level","row":"level_row","value":3,"code":703,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_021","fallback":"困难"}}
# 原中文：["棋盘坐标\n"]
data modify storage weiqi:settings coords_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_008","fallback":"棋盘坐标\n","color":"white","extra":[]}
# 原中文：["隐藏"]
function weiqi:settings/choice {"key":"coords","row":"coords_row","value":0,"code":800,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_022","fallback":"隐藏"}}
# 原中文：["显示"]
function weiqi:settings/choice {"key":"coords","row":"coords_row","value":1,"code":801,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_023","fallback":"显示"}}
# 原中文：["最后一手标记\n"]
data modify storage weiqi:settings mark_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_009","fallback":"最后一手标记\n","color":"white","extra":[]}
# 原中文：["关闭"]
function weiqi:settings/choice {"key":"mark","row":"mark_row","value":0,"code":900,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_024","fallback":"关闭"}}
# 原中文：["开启"]
function weiqi:settings/choice {"key":"mark","row":"mark_row","value":1,"code":901,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_025","fallback":"开启"}}
# 原中文：["右键落子确认\n"]
data modify storage weiqi:settings confirm_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_010","fallback":"%1$s落子确认\n","with":[{"keybind":"key.use"}],"color":"white","extra":[]}
# 原中文：["一次落子"]
function weiqi:settings/choice {"key":"confirm","row":"confirm_row","value":0,"code":1000,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_026","fallback":"一次落子"}}
# 原中文：["同点两次确认"]
function weiqi:settings/choice {"key":"confirm","row":"confirm_row","value":1,"code":1001,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_027","fallback":"同点两次确认"}}
# 原中文：["查看占地\n"]
data modify storage weiqi:settings estimate_row set value {"translate":"fimel_card.game.20.weiqi.settings.root.text_011","fallback":"查看占地\n","color":"white","extra":[]}
# 原中文：["关闭"]
function weiqi:settings/choice {"key":"estimate","row":"estimate_row","value":0,"code":1100,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_024","fallback":"关闭"}}
# 原中文：["允许"]
function weiqi:settings/choice {"key":"estimate","row":"estimate_row","value":1,"code":1101,"label":{"translate":"fimel_card.game.20.weiqi.settings.root.label_028","fallback":"允许"}}
function weiqi:settings/root_show with storage weiqi:settings
