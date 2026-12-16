# 原中文：[" $(current) "]
$data modify storage cardtable:settings option set value {"translate":"fimel_card.common.cardtable.settings.current.text_001","fallback":" %1$s ","with":[{"translate":"$(current)","fallback":"$(current)"}],color:"gold",bold:true}
$data modify storage cardtable:settings field$(field).extra append from storage cardtable:settings option
