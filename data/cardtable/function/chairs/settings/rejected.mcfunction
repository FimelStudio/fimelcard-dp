# 原中文：["[牌桌] 椅子不能少于游戏最低人数或当前已入座人数。"]
tellraw @a[tag=ct.chair_actor,limit=1] {"translate":"fimel_card.common.cardtable.chairs.settings.rejected.text_001","fallback":"[牌桌] 椅子不能少于游戏最低人数或当前已入座人数。",color:"yellow"}
function cardtable:chairs/settings/open
