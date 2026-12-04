execute unless score @s av_state matches 1..4 run return 0
function avalon:context
# 原中文：["阿瓦隆结束：坏人阵营获胜！"]
tellraw @a[tag=av.audience] {"translate":"fimel_card.game.16.avalon.game.evil_win.text_001","fallback":"阿瓦隆结束：坏人阵营获胜！",color:"red",bold:true}
# 原中文：["坏人阵营获胜"]
function cardtable:game/result/title {audience:"@a[tag=av.audience]",title:{"translate":"fimel_card.game.16.avalon.game.evil_win.text_002","fallback":"坏人阵营获胜",color:"red",bold:true},subtitle:{selector:"@a[tag=av.audience,scores={av_role=4..7}]",separator:{text:"、"}}}
function avalon:game/finish
