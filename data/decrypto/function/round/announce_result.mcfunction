# 仅在解密者提交后调用；必须早于清空答案、生成新密码和胜负清理。
scoreboard players operation #ctx dc_ctx = @s dc_id
tag @a[tag=dc.round_audience] remove dc.round_audience
execute as @a[tag=dc.player] if score @s dc_id = #ctx dc_ctx run tag @s add dc.round_audience
# 原中文：["[第 "," 回合·合作队结算]"]
execute if score @s dc_mode matches 3 if score #phase dc_ctx matches 6 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_001","fallback":"[第 ","color":"aqua"},{"score":{"name":"@s","objective":"dc_round"},"color":"yellow"},{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_002","fallback":" 回合·合作队结算]","color":"aqua"}]
# 原中文：["[第 "," 回合·红队结算]"]
execute if score @s dc_mode matches 4 if score #phase dc_ctx matches 6 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_001","fallback":"[第 ","color":"aqua"},{"score":{"name":"@s","objective":"dc_round"},"color":"yellow"},{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_003","fallback":" 回合·红队结算]","color":"red"}]
# 原中文：["[第 "," 回合·蓝队结算]"]
execute if score @s dc_mode matches 4 if score #phase dc_ctx matches 8 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_001","fallback":"[第 ","color":"aqua"},{"score":{"name":"@s","objective":"dc_round"},"color":"yellow"},{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_004","fallback":" 回合·蓝队结算]","color":"blue"}]
# 原中文：["正确密码："]
execute if score #phase dc_ctx matches 6 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_005","fallback":"正确密码：","color":"gold"},{"score":{"name":"@s","objective":"dc_w1"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_w2"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_w3"},"color":"yellow"}]
# 原中文：["正确密码："]
execute if score #phase dc_ctx matches 8 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_005","fallback":"正确密码：","color":"gold"},{"score":{"name":"@s","objective":"dc_b1"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_b2"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_b3"},"color":"yellow"}]
# 原中文：["解密者输入密码："]
execute if score @s dc_guess1 matches 1.. run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_006","fallback":"解密者输入密码：","color":"aqua"},{"score":{"name":"@s","objective":"dc_guess1"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_guess2"},"color":"yellow"},{"text":"-","color":"white"},{"score":{"name":"@s","objective":"dc_guess3"},"color":"yellow"}]
# 原中文：["解密者超时未提交"]
execute if score @s dc_guess1 matches 0 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_007","fallback":"解密者超时未提交",color:"yellow"}]
# 原中文：["拦截者输入密码：","本回合不拦截"]
execute if score @s dc_round matches 1 run tellraw @a[tag=dc.round_audience] [{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_009","fallback":"拦截者输入密码：","color":"light_purple"},{"translate":"fimel_card.game.06.decrypto.round.announce_result.text_008","fallback":"本回合不拦截","color":"gray"}]
execute if score @s dc_round matches 2.. if score #phase dc_ctx matches 6 run function decrypto:round/announce_intercept {guess:"dc_bg"}
execute if score @s dc_round matches 2.. if score #phase dc_ctx matches 8 run function decrypto:round/announce_intercept {guess:"dc_wg"}
tag @a[tag=dc.round_audience] remove dc.round_audience
