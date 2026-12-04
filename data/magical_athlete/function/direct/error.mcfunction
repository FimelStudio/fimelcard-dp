# 原中文：["操作未完成：请检查当前阶段、行动顺序和可选目标。"]
function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_001","fallback":"操作未完成：请检查当前阶段、行动顺序和可选目标。","color":"red"}}
# 原中文：["对局状态不可用。"]
execute if score #error ma_ctx matches 1 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_002","fallback":"对局状态不可用。","color":"red"}}
# 原中文：["你不在本局名单中。"]
execute if score #error ma_ctx matches 2 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_003","fallback":"你不在本局名单中。","color":"red"}}
# 原中文：["局面已变化，请重新选择。"]
execute if score #error ma_ctx matches 3 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_004","fallback":"局面已变化，请重新选择。","color":"red"}}
# 原中文：["当前不轮到你，或目标不在可选范围。"]
execute if score #error ma_ctx matches 4 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_005","fallback":"当前不轮到你，或目标不在可选范围。","color":"red"}}
# 原中文：["本场已结束。"]
execute if score #error ma_ctx matches 5 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_006","fallback":"本场已结束。","color":"red"}}
# 原中文：["这名选手当前不能行动，或行动顺序不符。"]
execute if score #error ma_ctx matches 6 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_007","fallback":"这名选手当前不能行动，或行动顺序不符。","color":"red"}}
# 原中文：["目标不在当前技能的可选范围。"]
execute if score #error ma_ctx matches 7 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_008","fallback":"目标不在当前技能的可选范围。","color":"red"}}
# 原中文：["这名角色当前不可选。"]
execute if score #error ma_ctx matches 8 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_009","fallback":"这名角色当前不可选。","color":"red"}}
# 原中文：["当前阶段不能执行这项操作。"]
execute if score #error ma_ctx matches 9 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_010","fallback":"当前阶段不能执行这项操作。","color":"red"}}
# 原中文：["操作数据已过期，请重新选择。"]
execute if score #error ma_ctx matches 10 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_011","fallback":"操作数据已过期，请重新选择。","color":"red"}}
# 原中文：["有玩家离线，整桌已暂停。"]
execute if score #error ma_ctx matches 13 run function magical_athlete:hud/notice {"text":{"translate":"fimel_card.game.23.magical_athlete.direct.error.text_012","fallback":"有玩家离线，整桌已暂停。","color":"red"}}
