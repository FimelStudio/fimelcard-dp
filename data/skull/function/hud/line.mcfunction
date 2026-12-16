# 原中文：["：$(count) 张\n"]
$data modify storage skull:hud text.extra append value {text:"",extra:[{selector:"@a[tag=sk.player,scores={sk_id=$(table),sk_seat=$(seat)}]",color:"white"},{"translate":"fimel_card.game.09.skull.hud.line.text_001","fallback":"：%1$s 张\n","with":[{"translate":"$(count)","fallback":"$(count)"}],color:"aqua"}]}
