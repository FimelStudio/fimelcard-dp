function avalon:name/resolve
# 原中文：["$(mark)"]
$data modify storage avalon:ui dialog.actions append value {label:{"translate":"$(mark)","fallback":"$(mark)",extra:[]},width:210,action:{type:"minecraft:run_command",command:"trigger av_action set $(button)"}}
data modify storage avalon:ui dialog.actions[-1].label.extra append from storage avalon:name resolved
