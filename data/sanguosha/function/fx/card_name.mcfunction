$execute if data storage sanguosha:catalog card_types[{kind:$(kind)}] run data modify storage sanguosha:fx args.subtitle.extra append value {text:""}
$data modify storage sanguosha:fx args.subtitle.extra[-1].text set from storage sanguosha:catalog card_types[{kind:$(kind)}].name
