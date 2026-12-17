execute if score @s dc_review matches 1.. run return 0
execute unless score @s dc_sync matches 1 run function decrypto:round/load_clues
function decrypto:player/audience
scoreboard players operation #phase dc_ctx = @s dc_state
execute if score #phase dc_ctx matches 6 run function decrypto:hud/clear_clues
execute if score #phase dc_ctx matches 8 run function decrypto:hud/clear_clues
scoreboard players set #correct dc_ctx 1
execute if score @s dc_state matches 5 unless score @s dc_guess1 = @s dc_w1 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 5 unless score @s dc_guess2 = @s dc_w2 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 5 unless score @s dc_guess3 = @s dc_w3 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 6 unless score @s dc_guess1 = @s dc_w1 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 6 unless score @s dc_guess2 = @s dc_w2 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 6 unless score @s dc_guess3 = @s dc_w3 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 7 unless score @s dc_guess1 = @s dc_b1 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 7 unless score @s dc_guess2 = @s dc_b2 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 7 unless score @s dc_guess3 = @s dc_b3 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 8 unless score @s dc_guess1 = @s dc_b1 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 8 unless score @s dc_guess2 = @s dc_b2 run scoreboard players set #correct dc_ctx 0
execute if score @s dc_state matches 8 unless score @s dc_guess3 = @s dc_b3 run scoreboard players set #correct dc_ctx 0
# 拦截答案须保留到己方解码也提交后，才一并揭示与计分。
execute if score #phase dc_ctx matches 5 run scoreboard players operation @s dc_bg1 = @s dc_guess1
execute if score #phase dc_ctx matches 5 run scoreboard players operation @s dc_bg2 = @s dc_guess2
execute if score #phase dc_ctx matches 5 run scoreboard players operation @s dc_bg3 = @s dc_guess3
execute if score #phase dc_ctx matches 5 run scoreboard players operation @s dc_binter = #correct dc_ctx
execute if score #phase dc_ctx matches 7 run scoreboard players operation @s dc_wg1 = @s dc_guess1
execute if score #phase dc_ctx matches 7 run scoreboard players operation @s dc_wg2 = @s dc_guess2
execute if score #phase dc_ctx matches 7 run scoreboard players operation @s dc_wg3 = @s dc_guess3
execute if score #phase dc_ctx matches 7 run scoreboard players operation @s dc_winter = #correct dc_ctx
execute if score #phase dc_ctx matches 6 unless score #correct dc_ctx matches 1 run scoreboard players add @s dc_we 1
execute if score #phase dc_ctx matches 6 unless score @s dc_round matches 1 if score @s dc_binter matches 1 run scoreboard players add @s dc_bi 1
execute if score #phase dc_ctx matches 8 unless score #correct dc_ctx matches 1 run scoreboard players add @s dc_be 1
execute if score #phase dc_ctx matches 8 unless score @s dc_round matches 1 if score @s dc_winter matches 1 run scoreboard players add @s dc_wi 1
execute if score #phase dc_ctx matches 6 run function decrypto:round/announce_result
execute if score #phase dc_ctx matches 8 run function decrypto:round/announce_result
# 原中文：["红队成功解码。"]
execute if score #phase dc_ctx matches 6 if score #correct dc_ctx matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_001","fallback":"红队成功解码。",color:'green'}]
# 原中文：["红队错误传讯，获得1枚红色标记。"]
execute if score #phase dc_ctx matches 6 unless score #correct dc_ctx matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_002","fallback":"红队错误传讯，获得1枚红色标记。",color:'red'}]
# 原中文：["蓝队成功拦截，获得1枚绿色标记。"]
execute if score #phase dc_ctx matches 6 unless score @s dc_round matches 1 if score @s dc_binter matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_003","fallback":"蓝队成功拦截，获得1枚绿色标记。",color:'green'}]
# 原中文：["蓝队成功解码。"]
execute if score #phase dc_ctx matches 8 if score #correct dc_ctx matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_004","fallback":"蓝队成功解码。",color:'green'}]
# 原中文：["蓝队错误传讯，获得1枚红色标记。"]
execute if score #phase dc_ctx matches 8 unless score #correct dc_ctx matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_005","fallback":"蓝队错误传讯，获得1枚红色标记。",color:'red'}]
# 原中文：["红队成功拦截，获得1枚绿色标记。"]
execute if score #phase dc_ctx matches 8 unless score @s dc_round matches 1 if score @s dc_winter matches 1 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.resolve_guess.text_006","fallback":"红队成功拦截，获得1枚绿色标记。",color:'green'}]
execute at @s run function decrypto:marker/update
execute if score #phase dc_ctx matches 6 run function decrypto:notes/add_white
execute if score #phase dc_ctx matches 8 run function decrypto:notes/add_black
execute if score #phase dc_ctx matches 6 run function decrypto:title/update_all
execute if score #phase dc_ctx matches 8 run function decrypto:title/update_all
execute if score @s dc_sync matches 1 run return 0
# 每支队伍完成解密结算后立即检查胜负；结束后不能继续进入另一队阶段。
execute if score #phase dc_ctx matches 6 run function decrypto:game/check_win
execute if score #phase dc_ctx matches 8 run function decrypto:game/check_win
execute unless score @s dc_state matches 1..8 run return 0
execute if score #phase dc_ctx matches 5 run scoreboard players set @s dc_state 6
execute if score #phase dc_ctx matches 6 if score @s dc_mode matches 4 run function decrypto:round/start_black
execute if score #phase dc_ctx matches 7 run scoreboard players set @s dc_state 8
execute if score #phase dc_ctx matches 8 run function decrypto:review/begin
execute if score #phase dc_ctx matches 6 if score @s dc_mode matches 3 run function decrypto:review/begin
execute if score #phase dc_ctx matches 5 run function decrypto:round/open_guess
execute if score #phase dc_ctx matches 7 run function decrypto:round/open_guess
