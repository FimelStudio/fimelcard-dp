$function sanguosha:queue/push {"event":{"fn":"sanguosha:card/cleanup","card":$(card)}}
data modify storage sanguosha:runtime frame.effect set value "sanguosha:judge/delayed"
data modify storage sanguosha:runtime frame.on_cancel set value "sanguosha:judge/cancelled"
function sanguosha:trick/start with storage sanguosha:runtime frame
