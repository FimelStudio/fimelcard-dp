# 原中文：["[中国象棋] 你还没有可撤回的走子。"]
execute unless data entity @s data.xiangqi.ai_undo run tellraw @a[tag=xq.actor] {"translate":"fimel_card.game.13.xiangqi.game.bot_undo.text_001","fallback":"[中国象棋] 你还没有可撤回的走子。", "color": "red"}
execute unless data entity @s data.xiangqi.ai_undo run return 0
data modify entity @s data.xiangqi.undo set from entity @s data.xiangqi.ai_undo
function xiangqi:game/restore_undo
