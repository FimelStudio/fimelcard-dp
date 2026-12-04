function wenfei:player/mark_audience
execute store result storage wenfei:io board.round int 1 run scoreboard players get @s wq_round
execute store result storage wenfei:io board.total int 1 run scoreboard players get @s wq_total
function wenfei:hud/header with storage wenfei:io board
# 原中文：["选择类别\n"]
execute if score @s wq_state matches 1 run data modify storage wenfei:io board.text.extra append value {"translate":"fimel_card.game.08.wenfei.hud.update.text_001","fallback":"选择类别\n",color:"yellow"}
# 原中文：["秘密回答\n"]
execute if score @s wq_state matches 2 run data modify storage wenfei:io board.text.extra append value {"translate":"fimel_card.game.08.wenfei.hud.update.text_002","fallback":"秘密回答\n",color:"yellow"}
# 原中文：["逐张评分\n"]
execute if score @s wq_state matches 3 run data modify storage wenfei:io board.text.extra append value {"translate":"fimel_card.game.08.wenfei.hud.update.text_003","fallback":"逐张评分\n",color:"yellow"}
# 原中文：["本轮结算\n"]
execute if score @s wq_state matches 4 run data modify storage wenfei:io board.text.extra append value {"translate":"fimel_card.game.08.wenfei.hud.update.text_004","fallback":"本轮结算\n",color:"yellow"}
execute as @a[tag=wq.audience] run function wenfei:hud/player
execute as @e[tag=wq.board] if score @s wq_id = #ctx wq_ctx run data modify entity @s text set from storage wenfei:io board.text
