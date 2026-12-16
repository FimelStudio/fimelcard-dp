function decrypto:player/audience
scoreboard players operation #threat dc_ctx = @s dc_bi
scoreboard players operation #threat dc_ctx += @s dc_we
# 原中文：["[谍报风云] ","截密者累计获得2次有效成果，截密者获胜！"]
execute if score #threat dc_ctx matches 2.. run tellraw @a[tag=dc.audience] [{"translate":"fimel_card.game.06.decrypto.game.check_win_three.text_003","fallback":"[谍报风云] ",color:'aqua'},{"translate":"fimel_card.game.06.decrypto.game.check_win_three.text_001","fallback":"截密者累计获得2次有效成果，截密者获胜！",color:'gold'}]
# 原中文：["截密者获胜"]
execute if score #threat dc_ctx matches 2.. run function cardtable:game/result/title {audience:"@a[tag=dc.audience]",title:{"translate":"fimel_card.game.06.decrypto.game.check_win_three.text_002","fallback":"截密者获胜",color:"gold",bold:true},subtitle:{selector:"@a[tag=dc.audience,tag=dc.interceptor]"}}
execute if score #threat dc_ctx matches 2.. run function decrypto:game/finish
execute if score #threat dc_ctx matches 2.. run return 1
return 0
