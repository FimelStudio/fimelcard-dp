function decrypto:player/audience
# 原中文：["[谍报风云] ","红队获得第2枚拦截指示物，红队获胜！"]
execute if score @s dc_wi matches 2.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_001","fallback":"红队获得第2枚拦截指示物，红队获胜！",color:'gold'}]
# 原中文：["红队获胜"]
execute if score @s dc_wi matches 2.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_002","fallback":"红队获胜",color:"red",bold:true},subtitle:{selector:"@a[tag=dc.audience,scores={dc_team=1}]",separator:{text:"、"}}}
execute if score @s dc_wi matches 2.. run function decrypto:game/finish
execute if score @s dc_wi matches 2.. run return 1
# 原中文：["[谍报风云] ","蓝队获得第2枚拦截指示物，蓝队获胜！"]
execute if score @s dc_bi matches 2.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_003","fallback":"蓝队获得第2枚拦截指示物，蓝队获胜！",color:'gold'}]
# 原中文：["蓝队获胜"]
execute if score @s dc_bi matches 2.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_004","fallback":"蓝队获胜",color:"blue",bold:true},subtitle:{selector:"@a[tag=dc.audience,scores={dc_team=2}]",separator:{text:"、"}}}
execute if score @s dc_bi matches 2.. run function decrypto:game/finish
execute if score @s dc_bi matches 2.. run return 1
# 原中文：["[谍报风云] ","红队累计2次错误传讯，蓝队获胜！"]
execute if score @s dc_we matches 2.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_005","fallback":"红队累计2次错误传讯，蓝队获胜！",color:'gold'}]
# 原中文：["蓝队获胜"]
execute if score @s dc_we matches 2.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_004","fallback":"蓝队获胜",color:"blue",bold:true},subtitle:{selector:"@a[tag=dc.audience,scores={dc_team=2}]",separator:{text:"、"}}}
execute if score @s dc_we matches 2.. run function decrypto:game/finish
execute if score @s dc_we matches 2.. run return 1
# 原中文：["[谍报风云] ","蓝队累计2次错误传讯，红队获胜！"]
execute if score @s dc_be matches 2.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_007","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_006","fallback":"蓝队累计2次错误传讯，红队获胜！",color:'gold'}]
# 原中文：["红队获胜"]
execute if score @s dc_be matches 2.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.game.check_win_four.text_002","fallback":"红队获胜",color:"red",bold:true},subtitle:{selector:"@a[tag=dc.audience,scores={dc_team=1}]",separator:{text:"、"}}}
execute if score @s dc_be matches 2.. run function decrypto:game/finish
execute if score @s dc_be matches 2.. run return 1
return 0
