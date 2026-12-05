data modify storage sanguosha:runtime prompt set from storage sanguosha:runtime frame
data modify storage sanguosha:runtime prompt.actor set from storage sanguosha:runtime frame.actor
data modify storage sanguosha:runtime prompt merge value {"prompt_kind":"optional","prompt_text":{"text":"天妒：是否获得刚刚生效的判定牌？","color":"yellow"},"accept":"sanguosha:judge/gain","reject":"sanguosha:judge/discard"}
function sanguosha:prompt/open
