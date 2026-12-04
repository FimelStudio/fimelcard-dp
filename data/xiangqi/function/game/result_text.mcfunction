# 原中文：["红方获胜"]
execute if score @s xq_result matches 1 if entity @a[tag=xq.audience,scores={xq_side=1}] run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_004","fallback":"红方获胜",color:"red",bold:true},subtitle:{selector:"@a[tag=xq.audience,scores={xq_side=1}]"}}
# 原中文：["红方获胜","人机"]
execute if score @s xq_result matches 1 if score @s xq_bot matches 1 run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_004","fallback":"红方获胜",color:"red",bold:true},subtitle:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_001","fallback":"人机",color:"aqua"}}
# 原中文：["红方获胜"]
execute if score @s xq_result matches 1 unless entity @a[tag=xq.audience,scores={xq_side=1}] unless score @s xq_bot matches 1 run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_004","fallback":"红方获胜",color:"red",bold:true},subtitle:{text:""}}
# 原中文：["黑方获胜"]
execute if score @s xq_result matches 2 if entity @a[tag=xq.audience,scores={xq_side=-1}] run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{selector:"@a[tag=xq.audience,scores={xq_side=-1}]"}}
# 原中文：["黑方获胜","人机"]
execute if score @s xq_result matches 2 if score @s xq_bot matches -1 run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_001","fallback":"人机",color:"aqua"}}
# 原中文：["黑方获胜"]
execute if score @s xq_result matches 2 unless entity @a[tag=xq.audience,scores={xq_side=-1}] unless score @s xq_bot matches -1 run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{text:""}}
# 原中文：["和棋"]
execute if score @s xq_result matches 3 run function cardtable:game/result/title {audience:"@a[tag=xq.audience]",title:{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_006","fallback":"和棋",color:"yellow",bold:true},subtitle:{text:""}}
# 原中文：["[中国象棋] $(title)","：$(reason)。五秒后返回大厅。"]
$tellraw @a[tag=xq.audience] [{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_002","fallback":"[中国象棋] %1$s","with":[{"translate":"$(title)","fallback":"$(title)"}],color:"gold",bold:true},{"translate":"fimel_card.game.13.xiangqi.game.result_text.text_003","fallback":"：%1$s。五秒后返回大厅。","with":[{"translate":"$(reason)","fallback":"$(reason)"}],color:"yellow"}]
