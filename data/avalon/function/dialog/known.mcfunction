# 原中文：["$(label)"]
$data modify storage avalon:ui dialog.body append value {type:"minecraft:plain_message",width:440,contents:{"translate":"fimel_card.game.16.avalon.dialog.known.text_001","fallback":"%1$s","with":[$(label)],extra:[]}}
$data modify storage avalon:ui dialog.body[-1].contents.extra set from storage avalon:names $(kind)
