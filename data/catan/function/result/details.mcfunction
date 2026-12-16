# 原中文：["发展卡：骑士$(d0)／修路$(d1)／丰收$(d2)／垄断$(d3)／胜利点$(d4)"]
$data modify storage catan:result line set value {"translate":"fimel_card.game.21.catan.result.details.text_001","fallback":"发展卡：骑士%1$s／修路%2$s／丰收%3$s／垄断%4$s／胜利点%5$s","with":[{"translate":"$(d0)","fallback":"$(d0)"},{"translate":"$(d1)","fallback":"$(d1)"},{"translate":"$(d2)","fallback":"$(d2)"},{"translate":"$(d3)","fallback":"$(d3)"},{"translate":"$(d4)","fallback":"$(d4)"}],color:"aqua"}
function catan:result/emit
# 原中文：["道路$(roads) · 当前最长$(road_length)（奖分$(longest_points)） · 已用骑士$(knights)（军团奖分$(army_points)）"]
$data modify storage catan:result line set value {"translate":"fimel_card.game.21.catan.result.details.text_002","fallback":"道路%1$s · 当前最长%2$s（奖分%3$s） · 已用骑士%4$s（军团奖分%5$s）","with":[{"translate":"$(roads)","fallback":"$(roads)"},{"translate":"$(road_length)","fallback":"$(road_length)"},{"translate":"$(longest_points)","fallback":"$(longest_points)"},{"translate":"$(knights)","fallback":"$(knights)"},{"translate":"$(army_points)","fallback":"$(army_points)"}],color:"gray"}
function catan:result/emit
# 原中文：["村庄$(settlements)／城市$(cities) · 公开$(public_vp)分＋隐藏胜利点$(hidden)分 · 剩余资源$(resource_count)张"]
$data modify storage catan:result line set value {"translate":"fimel_card.game.21.catan.result.details.text_003","fallback":"村庄%1$s／城市%2$s · 公开%3$s分＋隐藏胜利点%4$s分 · 剩余资源%5$s张","with":[{"translate":"$(settlements)","fallback":"$(settlements)"},{"translate":"$(cities)","fallback":"$(cities)"},{"translate":"$(public_vp)","fallback":"$(public_vp)"},{"translate":"$(hidden)","fallback":"$(hidden)"},{"translate":"$(resource_count)","fallback":"$(resource_count)"}],color:"gray"}
function catan:result/emit
# 原中文：["$(side)号　"," · $(vp)分","$(mark)"]
$data modify storage catan:result line set value {text:"",extra:[{"translate":"fimel_card.game.21.catan.result.details.text_004","fallback":"%1$s号　","with":[{"translate":"$(side)","fallback":"$(side)"}],color:"gray"},$(name),{"translate":"fimel_card.game.21.catan.result.details.text_005","fallback":" · %1$s分","with":[{"translate":"$(vp)","fallback":"$(vp)"}],color:"yellow"},{"translate":"$(mark)","fallback":"$(mark)",color:"gold"}]}
function catan:result/emit
