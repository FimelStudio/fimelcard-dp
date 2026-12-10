data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"guicai","prompt_text":{"text":"鬼才：可以用一张手牌替换当前判定牌。","color":"yellow"},"accept":"sanguosha:engine/noop","reject":"sanguosha:engine/noop"}
function sanguosha:prompt/open
