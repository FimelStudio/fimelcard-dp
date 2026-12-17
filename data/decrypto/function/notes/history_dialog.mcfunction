tag @s add dc.ui_opened
tag @s remove dc.ui_guess
$dialog show @s {type:"minecraft:notice",title:{text:"密电记录 · 两队公开档案",color:"aqua"},body:$(body),action:{label:{text:"关闭"}},pause:false}
