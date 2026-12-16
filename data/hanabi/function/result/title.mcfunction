$execute if score @s hb_reason matches 3 run return run function cardtable:game/result/title {audience:"@a[tag=hb.audience]",title:$(title),subtitle:{selector:"@a[tag=hb.audience]",separator:{text:"、"}}}
# 原中文：["最终得分 "]
$execute if score @s hb_storm matches 0 run function cardtable:game/result/title {audience:"@a[tag=hb.audience]",title:$(title),subtitle:[{"translate":"fimel_card.game.03.hanabi.result.title.text_001","fallback":"最终得分 "},{score:{name:"@s",objective:"hb_score"},color:"gold"},{text:" / 25"}]}
# 原中文：["最终得分 "]
$execute if score @s hb_storm matches 1 run function cardtable:game/result/title {audience:"@a[tag=hb.audience]",title:$(title),subtitle:[{"translate":"fimel_card.game.03.hanabi.result.title.text_001","fallback":"最终得分 "},{score:{name:"@s",objective:"hb_score"},color:"gold"},{text:" / 30"}]}
