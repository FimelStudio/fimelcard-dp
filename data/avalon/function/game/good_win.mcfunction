execute unless score @s av_state matches 1..4 run return 0
function avalon:context
# 原中文：["阿瓦隆结束：好人阵营获胜！"]
tellraw @a[tag=av.audience] {"translate":"fimel_card.game.16.avalon.game.good_win.text_001","fallback":"阿瓦隆结束：好人阵营获胜！",color:"green",bold:true}
# 原中文：["好人阵营获胜"]
function cardtable:game/result/title {audience:"@a[tag=av.audience]",title:{"translate":"fimel_card.game.16.avalon.game.good_win.text_002","fallback":"好人阵营获胜",color:"green",bold:true},subtitle:{selector:"@a[tag=av.audience,scores={av_role=1..3}]",separator:{text:"、"}}}
function avalon:game/finish
