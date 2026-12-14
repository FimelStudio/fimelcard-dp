data modify storage fimel_title:io text.extra append value {text:" · ",color:"white"}
data modify storage fimel_title:io text.extra append value {text:"",color:"aqua"}
$data modify storage cardtable:i18n value set from entity @s data.sgs.equipment.$(slot).name
function sanguosha:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"fimel_title:io","path":"text.extra[-1]"}
data modify storage fimel_title:io text.extra[-1] merge from storage cardtable:i18n component
