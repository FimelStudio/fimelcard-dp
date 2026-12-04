# 原中文：["[中国象棋] 人机同意和棋。"]
tellraw @a[tag=xq.audience] {"translate":"fimel_card.game.13.xiangqi.game.bot_draw.text_001","fallback":"[中国象棋] 人机同意和棋。", "color": "yellow"}
scoreboard players set @s xq_result 3
scoreboard players set @s xq_reason 8
function xiangqi:game/finish
