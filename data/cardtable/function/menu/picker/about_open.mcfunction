# 玩家执行；新nonce废弃上一页点击，保留本人的两项筛选。
scoreboard players add #pick_nonce ct_ctx 100
execute if score #pick_nonce ct_ctx matches 2000000000.. run scoreboard players set #pick_nonce ct_ctx 10
scoreboard players operation @s ct_pick_base = #pick_nonce ct_ctx
scoreboard players operation #pick_button ct_ctx = #pick_nonce ct_ctx
scoreboard players add #pick_button ct_ctx 50
execute store result storage cardtable:picker_about back int 1 run scoreboard players get #pick_button ct_ctx
scoreboard players set @s ct_game_pick 0
scoreboard players enable @s ct_game_pick
scoreboard players set @s ct_ui_close 0
scoreboard players enable @s ct_ui_close
function cardtable:menu/picker/about_show with storage cardtable:picker_about
tag @e[tag=ct.switch_controller] remove ct.switch_controller
