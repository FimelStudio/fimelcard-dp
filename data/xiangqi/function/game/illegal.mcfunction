scoreboard players set @s xq_sel -1
function xiangqi:visual/select
function xiangqi:sound/illegal
# 原中文：["[中国象棋] 这一步不合法，请重新选择棋子。"]
tellraw @a[tag=xq.actor] {"translate":"fimel_card.game.13.xiangqi.game.illegal.text_001","fallback":"[中国象棋] 这一步不合法，请重新选择棋子。", "color": "red"}
