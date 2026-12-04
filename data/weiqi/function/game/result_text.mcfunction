# 原中文：["黑方获胜"]
execute if score @s go_result matches 1 run function cardtable:game/result/title {audience:"@a[tag=go.audience]",title:{"translate":"fimel_card.game.20.weiqi.game.result_text.text_005","fallback":"黑方获胜",color:"gray",bold:true},subtitle:{nbt:"data.weiqi.black_name",entity:"@s",interpret:true}}
# 原中文：["白方获胜"]
execute if score @s go_result matches 2 run function cardtable:game/result/title {audience:"@a[tag=go.audience]",title:{"translate":"fimel_card.game.20.weiqi.game.result_text.text_006","fallback":"白方获胜",color:"white",bold:true},subtitle:{nbt:"data.weiqi.white_name",entity:"@s",interpret:true}}
# 原中文：["和棋"]
execute if score @s go_result matches 3 run function cardtable:game/result/title {audience:"@a[tag=go.audience]",title:{"translate":"fimel_card.game.20.weiqi.game.result_text.text_007","fallback":"和棋",color:"yellow",bold:true},subtitle:{text:""}}
# 原中文：["[围棋] ","。五秒后返回大厅，可通过最后一格菜单复盘。"]
# i18n:resolved
data modify storage cardtable:i18n value set value ""
data modify storage cardtable:i18n value set from entity @s data.weiqi.result
function cardtable:i18n/coerce
data modify storage cardtable:i18n nbt.v0 set from storage cardtable:i18n component
tellraw @a[tag=go.audience] [{"translate":"fimel_card.game.20.weiqi.game.result_text.text_001","fallback":"[围棋] ",color:"gold"},{nbt:"nbt.v0",storage:"cardtable:i18n",interpret:true,color:"gold",bold:true},{"translate":"fimel_card.game.20.weiqi.game.result_text.text_002","fallback":"。五秒后返回大厅，可通过最后一格菜单复盘。",color:"yellow"}]
execute if score @s go_reason matches 1 run function weiqi:game/result_score
# 原中文：["[围棋] 胜负原因：一方超时。"]
execute if score @s go_reason matches 6 run tellraw @a[tag=go.audience] {"translate":"fimel_card.game.20.weiqi.game.result_text.text_003","fallback":"[围棋] 胜负原因：一方超时。", "color": "yellow"}
# 原中文：["[围棋] 胜负原因：一方认输。"]
execute if score @s go_reason matches 7 run tellraw @a[tag=go.audience] {"translate":"fimel_card.game.20.weiqi.game.result_text.text_004","fallback":"[围棋] 胜负原因：一方认输。", "color": "yellow"}
