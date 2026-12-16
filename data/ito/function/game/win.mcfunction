# 原中文：["[命悬一线] 三关全部通过，蛛丝没有断！全员胜利！"]
tellraw @a[tag=it.audience] {"translate":"fimel_card.game.19.ito.game.win.text_001","fallback":"[命悬一线] 三关全部通过，蛛丝没有断！全员胜利！","color":"green"}
# 原中文：["合作队获胜"]
function cardtable:game/result/title {audience:"@a[tag=it.audience]",title:{"translate":"fimel_card.game.19.ito.game.win.text_002","fallback":"合作队获胜",color:"green",bold:true},subtitle:{selector:"@a[tag=it.audience]",separator:{text:"、"}}}
function ito:game/finish
