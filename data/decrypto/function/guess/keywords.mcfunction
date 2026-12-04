# 原中文：["解密己方密码"]
data modify storage decrypto:guess dialog.title set value {"translate":"fimel_card.game.06.decrypto.guess.keywords.text_001","fallback":"解密己方密码",color:"aqua",bold:true}
# 原中文：["己方词条"]
data modify storage decrypto:guess keywords set value {type:"minecraft:plain_message",width:320,contents:{"translate":"fimel_card.game.06.decrypto.guess.keywords.text_002","fallback":"己方词条",color:"gold"}}
$data modify storage decrypto:guess keywords.contents set from entity @e[type=minecraft:marker,tag=dc.guess_table,limit=1] data.decrypto.keywords.$(side)
data modify storage decrypto:guess dialog.body append from storage decrypto:guess keywords
