# 原中文：["[命悬一线] 需要2–8名在线玩家，人数不能超过牌桌座位数。"]
tellraw @a[tag=ct.player] {"translate":"fimel_card.game.19.ito.game.bad_start.text_001","fallback":"[命悬一线] 需要2–8名在线玩家，人数不能超过牌桌座位数。","color":"red"}
tag @a[tag=it.joining] remove it.joining
return fail
