function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"pindian","prompt_text":{"text":"拼点：双方各选择一张手牌，全部选好后同时公开。点数较大者赢，平局算发起者没赢。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:ext/pindian/auto"}
function sanguosha:prompt/open
