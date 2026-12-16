function sanguosha:skill/mark_used {skill:"tiaoxin"}
function sanguosha:feedback/skill {key:"tiaoxin"}
data modify storage sanguosha:runtime frame.target set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.actor set from storage sanguosha:runtime frame.targets[0]
data modify storage sanguosha:runtime frame.source set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime frame.kind set value 1
data modify storage sanguosha:runtime frame.card set value 0
data modify storage sanguosha:runtime frame.materials set value []
data modify storage sanguosha:runtime frame.amount set value 1
function sanguosha:queue/context with storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
# 原中文：["挑衅：对姜维使用杀，否则由姜维弃置你的一张手牌或装备。"]
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"collateral_slash","prompt_text":{"translate":"fimel_card.game.24.sanguosha.skill.apply_tiaoxin.text_001","fallback":"挑衅：对姜维使用杀，否则由姜维弃置你的一张手牌或装备。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:ext/tiaoxin_declined"}
function sanguosha:prompt/open
