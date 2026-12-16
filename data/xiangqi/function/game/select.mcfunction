scoreboard players set #chosen xq_ctx 0
scoreboard players set #chosen_covered xq_ctx 0
execute as @e[type=minecraft:marker,tag=xq.board] if score @s xq_sq = #target xq_ctx run scoreboard players operation #chosen xq_ctx = @s xq_piece
execute as @e[type=minecraft:marker,tag=xq.board] if score @s xq_sq = #target xq_ctx if score @s xq_covered matches 1 run scoreboard players set #chosen_covered xq_ctx 1
scoreboard players operation #chosen xq_ctx *= @s xq_turn
execute unless score #chosen xq_ctx matches 1..7 run return 0
scoreboard players operation @s xq_sel = #target xq_ctx
function xiangqi:visual/select
# 原中文：["已选择：兵／卒"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 1 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_001","fallback":"已选择：兵／卒",color:"gold"}
# 原中文：["已选择：马"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 2 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_002","fallback":"已选择：马",color:"gold"}
# 原中文：["已选择：相／象"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 3 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_003","fallback":"已选择：相／象",color:"gold"}
# 原中文：["已选择：车"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 4 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_004","fallback":"已选择：车",color:"gold"}
# 原中文：["已选择：炮"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 5 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_005","fallback":"已选择：炮",color:"gold"}
# 原中文：["已选择：帅／将"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 6 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_006","fallback":"已选择：帅／将",color:"gold"}
# 原中文：["已选择：仕／士"]
execute if score #chosen_covered xq_ctx matches 0 if score #chosen xq_ctx matches 7 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_007","fallback":"已选择：仕／士",color:"gold"}
# 原中文：["暗子（按兵／卒走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 1 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_008","fallback":"暗子（按兵／卒走）",color:"gold"}
# 原中文：["暗子（按马走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 2 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_009","fallback":"暗子（按马走）",color:"gold"}
# 原中文：["暗子（按相／象走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 3 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_010","fallback":"暗子（按相／象走）",color:"gold"}
# 原中文：["暗子（按车走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 4 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_011","fallback":"暗子（按车走）",color:"gold"}
# 原中文：["暗子（按炮走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 5 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_012","fallback":"暗子（按炮走）",color:"gold"}
# 原中文：["暗子（按帅／将走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 6 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_013","fallback":"暗子（按帅／将走）",color:"gold"}
# 原中文：["暗子（按仕／士走）"]
execute if score #chosen_covered xq_ctx matches 1 if score #chosen xq_ctx matches 7 run title @a[tag=xq.actor] actionbar {"translate":"fimel_card.game.13.xiangqi.game.select.text_014","fallback":"暗子（按仕／士走）",color:"gold"}
