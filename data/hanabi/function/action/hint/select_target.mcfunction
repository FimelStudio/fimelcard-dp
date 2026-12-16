# table-pause: begin (tools/build_table_pause_guards.py)
execute if score @s ct_paused matches 1 run return 0
execute if entity @s[type=minecraft:item,tag=ct.paused_return] run return 0
execute on origin if score @s ct_paused matches 1 run return 0
# table-pause: end
scoreboard players operation #target_seat hb_ctx = #action hb_ctx
scoreboard players remove #target_seat hb_ctx 300
# 原中文：["[花火] ","不能提示自己。"]
execute if score #target_seat hb_ctx = @s hb_seat run tellraw @s [{"translate":"fimel_card.game.03.hanabi.action.hint.select_target.text_003","fallback":"[花火] ",color:"light_purple"},{"translate":"fimel_card.game.03.hanabi.action.hint.select_target.text_001","fallback":"不能提示自己。",color:"red"}]
execute if score #target_seat hb_ctx = @s hb_seat run return run function hanabi:dialog/hint/target

scoreboard players operation @s hb_target = #target_seat hb_ctx
scoreboard players set #found hb_ctx 0
execute as @a[tag=hb.player] if score @s hb_id = #ctx_id hb_ctx if score @s hb_seat = #target_seat hb_ctx run scoreboard players set #found hb_ctx 1
# 原中文：["[花火] ","该座位没有本局玩家。"]
execute unless score #found hb_ctx matches 1 run tellraw @s [{"translate":"fimel_card.game.03.hanabi.action.hint.select_target.text_003","fallback":"[花火] ",color:"light_purple"},{"translate":"fimel_card.game.03.hanabi.action.hint.select_target.text_002","fallback":"该座位没有本局玩家。",color:"red"}]
execute unless score #found hb_ctx matches 1 run return run function hanabi:dialog/hint/target

function hanabi:log {text:"提示目标有效，开始构建提示内容Dialog"}
execute if score #target_seat hb_ctx matches 1 run function hanabi:dialog/hint/choice {seat:1}
execute if score #target_seat hb_ctx matches 2 run function hanabi:dialog/hint/choice {seat:2}
execute if score #target_seat hb_ctx matches 3 run function hanabi:dialog/hint/choice {seat:3}
execute if score #target_seat hb_ctx matches 4 run function hanabi:dialog/hint/choice {seat:4}
execute if score #target_seat hb_ctx matches 5 run function hanabi:dialog/hint/choice {seat:5}
execute if score #target_seat hb_ctx matches 6 run function hanabi:dialog/hint/choice {seat:6}
execute if score #target_seat hb_ctx matches 7 run function hanabi:dialog/hint/choice {seat:7}
execute if score #target_seat hb_ctx matches 8 run function hanabi:dialog/hint/choice {seat:8}
