# 原中文：["[命悬一线] 生命归零，蛛丝断了，本场全员失败。"]
tellraw @a[tag=it.audience] {"translate":"fimel_card.game.19.ito.game.lose.text_001","fallback":"[命悬一线] 生命归零，蛛丝断了，本场全员失败。","color":"red"}
# 原中文：["全员失败"]
function cardtable:game/result/title {audience:"@a[tag=it.audience]",title:{"translate":"fimel_card.game.19.ito.game.lose.text_002","fallback":"全员失败",color:"red",bold:true},subtitle:{text:""}}
function ito:game/finish
