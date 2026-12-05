data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.source
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"horse","prompt_text":{"text":"麒麟弓：选择目标的一匹马弃置。","color":"yellow"},"accept":"sanguosha:combat/kylin_discard","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
