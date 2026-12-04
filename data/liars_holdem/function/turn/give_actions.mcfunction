# 当前执行者是本回合行动玩家，#turn_state由控制器在同步函数链中写入
function liars_holdem:util/clear_items_actions
execute store result storage liars_holdem:action table int 1 run scoreboard players get @s lh_id
execute if score #turn_state lh_ctx matches 5 run function liars_holdem:turn/give_normal with storage liars_holdem:action
execute if score #turn_state lh_ctx matches 7 run function liars_holdem:turn/give_normal with storage liars_holdem:action
execute if score #turn_state lh_ctx matches 9 run function liars_holdem:turn/give_normal with storage liars_holdem:action
execute if score #turn_state lh_ctx matches 11 run function liars_holdem:turn/give_allin with storage liars_holdem:action
execute if score #turn_state lh_ctx matches 12 run function liars_holdem:turn/give_follow with storage liars_holdem:action
function liars_holdem:turn/give_fold with storage liars_holdem:action
function liars_holdem:sound/turn_start

# 原中文：["轮到你：","Q跟注　F全押　Q弃牌　Q丢手牌换牌"]
execute if score #turn_state lh_ctx matches 5 if score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_002","fallback":"%1$s跟注　%2$s全押　%1$s弃牌　%1$s丢手牌换牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","Q跟注　F全押　Q弃牌　Q丢手牌换牌"]
execute if score #turn_state lh_ctx matches 7 if score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_002","fallback":"%1$s跟注　%2$s全押　%1$s弃牌　%1$s丢手牌换牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","Q跟注　F全押　Q弃牌　Q丢手牌换牌"]
execute if score #turn_state lh_ctx matches 9 if score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_002","fallback":"%1$s跟注　%2$s全押　%1$s弃牌　%1$s丢手牌换牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","Q跟注　F全押　Q弃牌"]
execute if score #turn_state lh_ctx matches 5 unless score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_003","fallback":"%1$s跟注　%2$s全押　%1$s弃牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","Q跟注　F全押　Q弃牌"]
execute if score #turn_state lh_ctx matches 7 unless score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_003","fallback":"%1$s跟注　%2$s全押　%1$s弃牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","Q跟注　F全押　Q弃牌"]
execute if score #turn_state lh_ctx matches 9 unless score @s lh_swap matches 1 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_003","fallback":"%1$s跟注　%2$s全押　%1$s弃牌","with":[{"keybind":"key.drop"},{"keybind":"key.swapOffhand"}],color:'yellow'}]
# 原中文：["轮到你：","F全押（也可Q丢绿色物品）　或Q弃牌"]
execute if score #turn_state lh_ctx matches 11 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_004","fallback":"%1$s全押（也可%2$s丢绿色物品）　或%2$s弃牌","with":[{"keybind":"key.swapOffhand"},{"keybind":"key.drop"}],color:'red'}]
# 原中文：["轮到你：","Q跟随ALL IN　或Q弃牌"]
execute if score #turn_state lh_ctx matches 12 run title @s actionbar [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_001","fallback":"轮到你：",color:'gold'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_005","fallback":"%1$s跟随ALL IN　或%1$s弃牌","with":[{"keybind":"key.drop"}],color:'red'}]
# 原中文：["[赌命德州扑克] ","轮到你行动。操作物品位于快捷栏最右两格。"]
tellraw @s [{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_007","fallback":"[赌命德州扑克] ",color:'red'},{"translate":"fimel_card.game.02.liars_holdem.turn.give_actions.text_006","fallback":"轮到你行动。操作物品位于快捷栏最右两格。",color:'yellow'}]
