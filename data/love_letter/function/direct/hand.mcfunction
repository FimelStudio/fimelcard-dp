execute unless score #hand_card ll_ctx matches 0..9 run return run function love_letter:direct/clear_hand_slot with storage love_letter:input
execute if score #hand_card ll_ctx matches 0 run data modify storage love_letter:input model set value "spy"
# 原中文：["0 · 间谍｜出过间谍的唯一存活者加1分（Q 打出）"]
execute if score #hand_card ll_ctx matches 0 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_001","fallback":"0 · 间谍｜出过间谍的唯一存活者加1分（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 1 run data modify storage love_letter:input model set value "guard"
# 原中文：["1 · 侍卫｜猜手牌，猜中则他出局（Q 打出）"]
execute if score #hand_card ll_ctx matches 1 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_002","fallback":"1 · 侍卫｜猜手牌，猜中则他出局（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 2 run data modify storage love_letter:input model set value "priest"
# 原中文：["2 · 牧师｜偷看一名玩家的手牌（Q 打出）"]
execute if score #hand_card ll_ctx matches 2 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_003","fallback":"2 · 牧师｜偷看一名玩家的手牌（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 3 run data modify storage love_letter:input model set value "baron"
# 原中文：["3 · 男爵｜比手牌，手牌小者出局（Q 打出）"]
execute if score #hand_card ll_ctx matches 3 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_004","fallback":"3 · 男爵｜比手牌，手牌小者出局（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 4 run data modify storage love_letter:input model set value "handmaid"
# 原中文：["4 · 侍女｜保护自己，直到下回合开始（Q 打出）"]
execute if score #hand_card ll_ctx matches 4 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_005","fallback":"4 · 侍女｜保护自己，直到下回合开始（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 5 run data modify storage love_letter:input model set value "prince"
# 原中文：["5 · 王子｜令一名玩家弃牌并重摸（Q 打出）"]
execute if score #hand_card ll_ctx matches 5 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_006","fallback":"5 · 王子｜令一名玩家弃牌并重摸（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 6 run data modify storage love_letter:input model set value "chancellor"
# 原中文：["6 · 大臣｜摸两张，三选一，其它放牌堆底（Q 打出）"]
execute if score #hand_card ll_ctx matches 6 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_007","fallback":"6 · 大臣｜摸两张，三选一，其它放牌堆底（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 7 run data modify storage love_letter:input model set value "king"
# 原中文：["7 · 国王｜与一名玩家交换手牌（Q 打出）"]
execute if score #hand_card ll_ctx matches 7 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_008","fallback":"7 · 国王｜与一名玩家交换手牌（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 8 run data modify storage love_letter:input model set value "countess"
# 原中文：["8 · 女爵｜持王子或国王时必须打出（Q 打出）"]
execute if score #hand_card ll_ctx matches 8 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_009","fallback":"8 · 女爵｜持王子或国王时必须打出（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute if score #hand_card ll_ctx matches 9 run data modify storage love_letter:input model set value "princess"
# 原中文：["9 · 公主｜打出或弃置即出局（Q 打出）"]
execute if score #hand_card ll_ctx matches 9 run data modify storage love_letter:input name set value {"translate":"fimel_card.game.17.love_letter.direct.hand.value_010","fallback":"9 · 公主｜打出或弃置即出局（%1$s 打出）","with":[{"keybind":"key.drop"}]}
execute store result storage love_letter:input card int 1 run scoreboard players get #hand_card ll_ctx
function cardtable:i18n/call {"fn":"love_letter:direct/hand_item","source":"storage","target":"love_letter:input","path":"","prefix":"","label":0,"line_count":0,"count_text":0,"name":1,"estimate_note":0}
