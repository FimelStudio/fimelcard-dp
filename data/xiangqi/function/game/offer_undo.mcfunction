function xiangqi:game/actor_guard
execute unless score #actor_ok xq_ctx matches 1 run return 0
execute unless score @s xq_state matches 1 run return 0
execute unless score @s xq_bot matches 0 run return run function xiangqi:game/bot_undo
# 原中文：["[中国象棋] 目前没有可撤回的走子。"]
execute unless data entity @s data.xiangqi.undo run tellraw @a[tag=xq.actor] {"translate":"fimel_card.game.13.xiangqi.game.offer_undo.text_001","fallback":"[中国象棋] 目前没有可撤回的走子。", "color": "red"}
execute unless data entity @s data.xiangqi.undo run return 0
scoreboard players operation @s xq_undo = @e[tag=xq.actor,limit=1] xq_side
scoreboard players set @s xq_draw 0
scoreboard players add @s xq_epoch 1
# 原中文：["[中国象棋] 对手申请悔棋，手持对局菜单按 Q 回应。"]
tellraw @a[tag=xq.audience] {"translate":"fimel_card.game.13.xiangqi.game.offer_undo.text_002","fallback":"[中国象棋] 对手申请悔棋，手持对局菜单按 %1$s 回应。","with":[{"keybind":"key.drop"}], "color": "yellow"}
function xiangqi:ui/refresh
