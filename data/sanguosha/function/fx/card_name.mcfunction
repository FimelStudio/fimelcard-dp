$execute if data storage sanguosha:catalog card_types[{kind:$(kind)}] run data modify storage sanguosha:fx args.subtitle.extra append value {text:""}
$data modify storage cardtable:i18n value set from storage sanguosha:catalog card_types[{kind:$(kind)}].name
function sanguosha:i18n/coerce
function cardtable:i18n/clear_content {"source":"storage","target":"sanguosha:fx","path":"args.subtitle.extra[-1]"}
data modify storage sanguosha:fx args.subtitle.extra[-1] merge from storage cardtable:i18n component
