# 原中文：["白方获胜"]
execute if score @s ch_result matches 1 if entity @a[tag=ch.audience,scores={ch_side=1}] run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_004","fallback":"白方获胜",color:"white",bold:true},subtitle:{selector:"@a[tag=ch.audience,scores={ch_side=1}]"}}
# 原中文：["白方获胜","人机"]
execute if score @s ch_result matches 1 if score @s ch_bot matches 1 run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_004","fallback":"白方获胜",color:"white",bold:true},subtitle:{"translate":"fimel_card.game.12.chess.game.result_text.text_001","fallback":"人机",color:"aqua"}}
# 原中文：["白方获胜"]
execute if score @s ch_result matches 1 unless entity @a[tag=ch.audience,scores={ch_side=1}] unless score @s ch_bot matches 1 run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_004","fallback":"白方获胜",color:"white",bold:true},subtitle:{text:""}}
# 原中文：["黑方获胜"]
execute if score @s ch_result matches 2 if entity @a[tag=ch.audience,scores={ch_side=-1}] run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{selector:"@a[tag=ch.audience,scores={ch_side=-1}]"}}
# 原中文：["黑方获胜","人机"]
execute if score @s ch_result matches 2 if score @s ch_bot matches -1 run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{"translate":"fimel_card.game.12.chess.game.result_text.text_001","fallback":"人机",color:"aqua"}}
# 原中文：["黑方获胜"]
execute if score @s ch_result matches 2 unless entity @a[tag=ch.audience,scores={ch_side=-1}] unless score @s ch_bot matches -1 run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{text:""}}
# 原中文：["和棋"]
execute if score @s ch_result matches 3 run function cardtable:game/result/title {audience:"@a[tag=ch.audience]",title:{"translate":"fimel_card.game.12.chess.game.result_text.text_006","fallback":"和棋",color:"yellow",bold:true},subtitle:{text:""}}
# 原中文：["[国际象棋] $(title)","：$(reason)。五秒后返回大厅。"]
$tellraw @a[tag=ch.audience] [{"translate":"fimel_card.game.12.chess.game.result_text.text_002","fallback":"[国际象棋] %1$s","with":[{"translate":"$(title)","fallback":"$(title)"}],color:"gold",bold:true},{"translate":"fimel_card.game.12.chess.game.result_text.text_003","fallback":"：%1$s。五秒后返回大厅。","with":[{"translate":"$(reason)","fallback":"$(reason)"}],color:"yellow"}]
