# 原中文：["：$(score)分\n"]
$data modify storage wenfei:io board.text.extra append value {text:"",color:"white",extra:[{selector:"@a[tag=wq.player,scores={wq_id=$(table),wq_seat=$(seat)},limit=1]"},{"translate":"fimel_card.game.08.wenfei.hud.score.text_001","fallback":"：%1$s分\n","with":[{"translate":"$(score)","fallback":"$(score)"}]}]}
