function chess:system/context
function chess:ai/reset
execute unless score @s ch_state matches 4 run function chess:sound/end
scoreboard players set @s ch_state 4
scoreboard players set @s ch_timer 100
scoreboard players set @s ch_sel -1
scoreboard players set @s ch_draw 0
scoreboard players set @s ch_undo 0
scoreboard players add @s ch_epoch 1
function chess:visual/finish_move
function chess:visual/select
# 原中文：["和棋"]
data modify entity @s data.chess.result set value "fimel_card.game.12.chess.game.finish.value_001"
# 原中文：["白方获胜"]
execute if score @s ch_result matches 1 run data modify entity @s data.chess.result set value "fimel_card.game.12.chess.game.finish.value_002"
# 原中文：["黑方获胜"]
execute if score @s ch_result matches 2 run data modify entity @s data.chess.result set value "fimel_card.game.12.chess.game.finish.value_003"
data modify storage chess:runtime result.title set from entity @s data.chess.result
# 原中文：["对局结束"]
data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_004"
# 原中文：["将死"]
execute if score @s ch_reason matches 1 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_005"
# 原中文：["无合法走法且未被将军"]
execute if score @s ch_reason matches 2 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_006"
# 原中文：["常见子力不足"]
execute if score @s ch_reason matches 3 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_007"
# 原中文：["五次重复局面"]
execute if score @s ch_reason matches 4 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_008"
# 原中文：["七十五回合未动兵或吃子"]
execute if score @s ch_reason matches 5 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_009"
# 原中文：["超时"]
execute if score @s ch_reason matches 6 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_010"
# 原中文：["认输"]
execute if score @s ch_reason matches 7 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_011"
# 原中文：["双方同意和棋"]
execute if score @s ch_reason matches 8 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_012"
# 原中文：["认领三次重复局面"]
execute if score @s ch_reason matches 9 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_013"
# 原中文：["认领五十回合未动兵或吃子"]
execute if score @s ch_reason matches 10 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_014"
# 原中文：["棋盘数据不完整或异常"]
execute if score @s ch_reason matches 11 run data modify storage chess:runtime result.reason set value "fimel_card.game.12.chess.game.finish.value_015"
function chess:game/result_text with storage chess:runtime result
function chess:clock/update
function chess:ui/refresh
function chess:log {text:"对局结束，五秒后返回大厅"}
