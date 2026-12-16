# 原中文：["提示："]
data modify storage guandan:ui phase set value {"translate":"fimel_card.game.18.guandan.hint.status.text_001","fallback":"提示：",color:"green",extra:[{text:""}]}
data modify storage cardtable:i18n value set from entity @e[tag=gd.current,limit=1] data.guandan.hint_label
function cardtable:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"guandan:ui","path":"phase.extra[0]"}
data modify storage guandan:ui phase.extra[0] merge from storage cardtable:i18n component
