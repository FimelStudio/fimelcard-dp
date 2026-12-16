# 原中文：["角色分队："]
data modify storage magical_athlete:settings draft_row set value {"translate":"fimel_card.game.23.magical_athlete.settings.root.text_001","fallback":"角色分队：","color":"gray","extra":[]}
# 原中文：["轮流选角"]
function magical_athlete:settings/choice {"key":"draft","value":0,"code":100,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_001","fallback":"轮流选角"}}
# 原中文：["随机分队"]
function magical_athlete:settings/choice {"key":"draft","value":1,"code":101,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_002","fallback":"随机分队"}}
# 原中文：["比赛跑道："]
data modify storage magical_athlete:settings track_row set value {"translate":"fimel_card.game.23.magical_athlete.settings.root.text_002","fallback":"比赛跑道：","color":"gray","extra":[]}
# 原中文：["普通／狂野交替"]
function magical_athlete:settings/choice {"key":"track","value":0,"code":200,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_003","fallback":"普通／狂野交替"}}
# 原中文：["全部普通"]
function magical_athlete:settings/choice {"key":"track","value":1,"code":201,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_004","fallback":"全部普通"}}
# 原中文：["全部狂野"]
function magical_athlete:settings/choice {"key":"track","value":2,"code":202,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_005","fallback":"全部狂野"}}
# 原中文：["背景音乐："]
data modify storage magical_athlete:settings music_row set value {"translate":"fimel_card.game.23.magical_athlete.settings.root.text_003","fallback":"背景音乐：","color":"gray","extra":[]}
# 原中文：["关闭"]
function magical_athlete:settings/choice {"key":"music","value":0,"code":300,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_006","fallback":"关闭"}}
# 原中文：["开启"]
function magical_athlete:settings/choice {"key":"music","value":1,"code":301,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_007","fallback":"开启"}}
# 原中文：["动画速度："]
data modify storage magical_athlete:settings speed_row set value {"translate":"fimel_card.game.23.magical_athlete.settings.root.text_004","fallback":"动画速度：","color":"gray","extra":[]}
# 原中文：["标准"]
function magical_athlete:settings/choice {"key":"speed","value":0,"code":400,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_008","fallback":"标准"}}
# 原中文：["快速"]
function magical_athlete:settings/choice {"key":"speed","value":1,"code":401,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_009","fallback":"快速"}}
# 原中文：["棋盘方向："]
data modify storage magical_athlete:settings orient_row set value {"translate":"fimel_card.game.23.magical_athlete.settings.root.text_005","fallback":"棋盘方向：","color":"gray","extra":[]}
# 原中文：["纵向"]
function magical_athlete:settings/choice {"key":"orient","value":0,"code":500,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_010","fallback":"纵向"}}
# 原中文：["横向"]
function magical_athlete:settings/choice {"key":"orient","value":1,"code":501,"label":{"translate":"fimel_card.game.23.magical_athlete.settings.root.label_011","fallback":"横向"}}
function magical_athlete:settings/root_show with storage magical_athlete:settings
