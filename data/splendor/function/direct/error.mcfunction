# 原中文：["当前没有可用的璀璨宝石对局。"]
execute if score #error sp_ctx matches 1 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_001","fallback":"当前没有可用的璀璨宝石对局。","color":"yellow"}}
# 原中文：["你不是这局的有效参与者。"]
execute if score #error sp_ctx matches 2 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_002","fallback":"你不是这局的有效参与者。","color":"yellow"}}
# 原中文：["局面已更新，请重新选择。"]
execute if score #error sp_ctx matches 3 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_003","fallback":"局面已更新，请重新选择。","color":"yellow"}}
# 原中文：["尚未轮到你行动。"]
execute if score #error sp_ctx matches 4 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_015","fallback":"尚未轮到你行动。","color":"yellow"}}
# 原中文：["请先完成退珠或贵族选择；每回合只进行一次主行动。"]
execute if score #error sp_ctx matches 5 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_004","fallback":"请先完成退珠或贵族选择；每回合只进行一次主行动。","color":"yellow"}}
# 原中文：["拿珠须选三色，或在该色库存至少四颗时拿两颗；不能直接拿黄金。"]
execute if score #error sp_ctx matches 6 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_005","fallback":"拿珠须选三色，或在该色库存至少四颗时拿两颗；不能直接拿黄金。","color":"yellow"}}
# 原中文：["退珠数量不正确，请恰好退到十颗。"]
execute if score #error sp_ctx matches 7 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_006","fallback":"退珠数量不正确，请恰好退到十颗。","color":"yellow"}}
# 原中文：["卡牌或牌堆已经用完，请重新选择。"]
execute if score #error sp_ctx matches 8 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_007","fallback":"卡牌或牌堆已经用完，请重新选择。","color":"yellow"}}
# 原中文：["这个操作当前不可用。"]
execute if score #error sp_ctx matches 9 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_008","fallback":"这个操作当前不可用。","color":"yellow"}}
# 原中文：["操作数据无效，请重新选择。"]
execute if score #error sp_ctx matches 10 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_009","fallback":"操作数据无效，请重新选择。","color":"yellow"}}
# 原中文：["最多同时预定三张发展卡，请先购买已有预定牌。"]
execute if score #error sp_ctx matches 11 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_010","fallback":"最多同时预定三张发展卡，请先购买已有预定牌。","color":"yellow"}}
# 原中文：["宝石不足，无法支付这张发展卡的费用。"]
execute if score #error sp_ctx matches 12 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_011","fallback":"宝石不足，无法支付这张发展卡的费用。","color":"yellow"}}
# 原中文：["有玩家离线，游戏暂停中。"]
execute if score #error sp_ctx matches 13 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_012","fallback":"有玩家离线，游戏暂停中。","color":"yellow"}}
# 原中文：["这位贵族的发展卡要求尚未满足。"]
execute if score #error sp_ctx matches 14 run return run function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_013","fallback":"这位贵族的发展卡要求尚未满足。","color":"yellow"}}
# 原中文：["操作未完成，请重新选择。"]
function splendor:hud/notice {"text":{"translate":"fimel_card.game.22.splendor.direct.error.text_014","fallback":"操作未完成，请重新选择。","color":"yellow"}}
