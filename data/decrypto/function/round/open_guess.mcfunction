function decrypto:input/clear_guess
function decrypto:player/audience
scoreboard players set @s dc_pos 1
scoreboard players set @s dc_guess1 0
scoreboard players set @s dc_guess2 0
scoreboard players set @s dc_guess3 0
scoreboard players operation #phase dc_ctx = @s dc_state
tag @a[tag=dc.guesser] remove dc.guesser
execute as @a[tag=dc.audience] run function decrypto:player/select_guesser
# 原中文：["[谍报风云] 蓝队拦截红队密码："," 负责输入。"]
execute if score @s dc_state matches 5 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_001","fallback":"[谍报风云] 蓝队拦截红队密码：",color:'aqua'},{selector:'@a[tag=dc.guesser,limit=1]',color:'gold'},{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_002","fallback":" 负责输入。",color:'yellow'}]
# 原中文：["[谍报风云] 红队解密己方密码："," 负责输入。"]
execute if score @s dc_state matches 6 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_003","fallback":"[谍报风云] 红队解密己方密码：",color:'aqua'},{selector:'@a[tag=dc.guesser,limit=1]',color:'gold'},{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_002","fallback":" 负责输入。",color:'yellow'}]
# 原中文：["[谍报风云] 红队拦截蓝队密码："," 负责输入。"]
execute if score @s dc_state matches 7 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_004","fallback":"[谍报风云] 红队拦截蓝队密码：",color:'aqua'},{selector:'@a[tag=dc.guesser,limit=1]',color:'gold'},{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_002","fallback":" 负责输入。",color:'yellow'}]
# 原中文：["[谍报风云] 蓝队解密己方密码："," 负责输入。"]
execute if score @s dc_state matches 8 run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_005","fallback":"[谍报风云] 蓝队解密己方密码：",color:'aqua'},{selector:'@a[tag=dc.guesser,limit=1]',color:'gold'},{"translate":"fimel_card.game.06.decrypto.round.open_guess.text_002","fallback":" 负责输入。",color:'yellow'}]
execute as @a[tag=dc.guesser] run function decrypto:input/give_guess
tag @a[tag=dc.guesser] remove dc.guesser
