# 原中文：["$(label)（红桃$(level)作$(point)）"]
$data modify entity @s data.guandan.action.label set value {"translate":"fimel_card.game.18.guandan.game.public_wild_label.label_001","fallback":"%1$s（红桃%2$s作%3$s）","with":[$(label),{"translate":"$(level)","fallback":"$(level)"},{"translate":"$(point)","fallback":"$(point)"}]}
data modify storage cardtable:i18n value set from entity @s data.guandan.action.label
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"entity","target":"@s","path":"data.guandan.action.text"}
data modify entity @s data.guandan.action.text merge from storage cardtable:i18n component
