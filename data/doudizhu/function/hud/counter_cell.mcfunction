# 原中文：["$(label)"]
$data modify storage fimel_title:io text set value {"translate":"fimel_card.game.10.doudizhu.hud.counter_cell.text_001","fallback":"%1$s","with":[$(label)],color:"gold",shadow_color:0}
$data modify storage fimel_title:io x set value $(x)
data modify storage fimel_title:io y set value -12.0d
function fimel_title:new_text
# 原中文：["$(count)"]
$data modify storage fimel_title:io text set value {"translate":"$(count)","fallback":"$(count)",color:"white",shadow_color:0}
$data modify storage fimel_title:io x set value $(x)
data modify storage fimel_title:io y set value -26.0d
function fimel_title:new_text
