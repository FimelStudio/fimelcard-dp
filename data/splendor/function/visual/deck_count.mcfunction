$data modify storage splendor:visual pose set from storage splendor:layout $(layout).deck_labels[$(slot)]
data modify storage splendor:visual kind set value 8
# 原中文：["$(count)"]
$data modify storage splendor:visual text set value {"translate":"$(count)","fallback":"$(count)",color:"gold",bold:true}
function splendor:visual/label_spawn
