data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.target
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"jink","prompt_text":{"text":"万箭齐发：打出一张闪，否则受到1点伤害。","color":"yellow"},"accept":"sanguosha:response/avoided","reject":"sanguosha:response/hit"}
function sanguosha:prompt/open
