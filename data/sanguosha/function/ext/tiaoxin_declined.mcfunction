data modify storage sanguosha:runtime swap set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime swap
data modify storage sanguosha:runtime frame.kind set value 8
data modify storage sanguosha:runtime frame.flags set value 1
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["挑衅：弃置对方的一张手牌或装备。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"zone","prompt_text":{"translate":"fimel_card.game.24.sanguosha.ext.tiaoxin_declined.text_001","fallback":"挑衅：弃置对方的一张手牌或装备。","color":"yellow"},"accept":"sanguosha:response/zone","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
